import Mathlib

open scoped BigOperators

variable {V W : Type} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]

noncomputable def edgeComplexityIndicator (G : SimpleGraph V) [DecidableRel G.Adj]
    (σ : V ≃ Fin (Fintype.card V)) : Fin (Fintype.card V) → Fin (Fintype.card V) → ℝ :=
  fun x y => if G.Adj (σ.symm x) (σ.symm y) then 1 else 0

noncomputable def edgeComplexityFourier {N : ℕ} (a : Fin N → Fin N → ℝ) (m n : Fin N) : ℂ :=
  (1 / N : ℂ) * ∑ x, ∑ y, (a x y : ℂ) *
    Complex.exp (-2 * Real.pi * Complex.I *
      ((m.val * x.val + n.val * y.val : ℕ) : ℂ) / N)

noncomputable def edgeComplexityFourierRatio {N : ℕ} (a : Fin N → Fin N → ℝ) : ℝ :=
  (∑ m, ∑ n, ‖edgeComplexityFourier a m n‖) /
    Real.sqrt (∑ m, ∑ n, ‖edgeComplexityFourier a m n‖ ^ 2)

noncomputable def edgeComplexityFRmin (G : SimpleGraph V) [DecidableRel G.Adj] : ℝ :=
  Finset.univ.inf' ⟨Fintype.equivFin V, Finset.mem_univ _⟩
    (fun σ : V ≃ Fin (Fintype.card V) => edgeComplexityFourierRatio (edgeComplexityIndicator G σ))

noncomputable def edgeComplexityEnergy (G : SimpleGraph V) [DecidableRel G.Adj] : ℝ :=
  ∑ j, |(G.isHermitian_adjMatrix ℝ).eigenvalues j|

noncomputable def edgeComplexitySize (G : SimpleGraph V) [DecidableRel G.Adj] : ℕ :=
  G.edgeFinset.card

def edgeComplexityAttainsEquality (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  0 < edgeComplexitySize G ∧
    edgeComplexityFRmin G = edgeComplexityEnergy G / Real.sqrt (2 * edgeComplexitySize G)

def edgeComplexityWeakProduct (G : SimpleGraph V) (H : SimpleGraph W) : SimpleGraph (V × W) where
  Adj x y := G.Adj x.1 y.1 ∧ H.Adj x.2 y.2
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => G.irrefl h.1⟩

instance (G : SimpleGraph V) (H : SimpleGraph W) [DecidableRel G.Adj] [DecidableRel H.Adj] :
    DecidableRel (edgeComplexityWeakProduct G H).Adj :=
  fun x y => inferInstanceAs (Decidable (G.Adj x.1 y.1 ∧ H.Adj x.2 y.2))

def wishpool_target_prop : Prop :=
  ∀ (V W : Type) [Fintype V] [DecidableEq V]
    [Fintype W] [DecidableEq W] (G : SimpleGraph V) (H : SimpleGraph W)
    [DecidableRel G.Adj] [DecidableRel H.Adj],
    edgeComplexityAttainsEquality G → edgeComplexityAttainsEquality H →
      edgeComplexityAttainsEquality (edgeComplexityWeakProduct G H)
