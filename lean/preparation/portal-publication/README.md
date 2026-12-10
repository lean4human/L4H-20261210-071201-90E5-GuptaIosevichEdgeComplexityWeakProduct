# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Weak-product closure for graphs attaining the edge-complexity bound

## Original statement

    If two finite simple graphs $G$ and $H$ with at least one edge each attain the energy lower bound for edge complexity, must their weak product $G\times H$ also attain it?
    
    Equivalently, is the following implication true for every such pair $G,H$?
    $$
    \operatorname{FR}_{\min}(G)=\frac{E(G)}{\sqrt{2s(G)}}
    \quad\text{and}\quad
    \operatorname{FR}_{\min}(H)=\frac{E(H)}{\sqrt{2s(H)}}
    \quad\Longrightarrow\quad
    \operatorname{FR}_{\min}(G\times H)=\frac{E(G\times H)}{\sqrt{2s(G\times H)}}.
    $$

## Source or original work

    V. Gupta, A. Iosevich, J. Iosevich, B. Song, and H. Tian, Edge complexity of graphs, arXiv:2607.15598v1 (2026), DOI 10.48550/arXiv.2607.15598. §3.2, Remark immediately after Corollary 3.10, p. 18. The first clause of the second question in §7, p. 32, restates the same question.

## Definitions and assumptions

    For a finite simple graph $X$ with $N$ vertices and $s(X)>0$ edges, let $E(X)=\sum_{j=1}^{N}|\lambda_j(X)|$, where $\lambda_j(X)$ are the adjacency eigenvalues counted with multiplicity. For a bijection $\sigma\colon V(X)\to\mathbb Z_N$, let $f_\sigma(x,y)$ be the indicator of adjacency of $\sigma^{-1}(x)$ and $\sigma^{-1}(y)$. Define
    $$
    \widehat{f_\sigma}(m,n)=\frac1N\sum_{x,y\in\mathbb Z_N} f_\sigma(x,y)\exp\!\left(-\frac{2\pi i(mx+ny)}{N}\right),
    \qquad
    \operatorname{FR}_{\min}(X)=\min_\sigma\frac{\|\widehat{f_\sigma}\|_1}{\|\widehat{f_\sigma}\|_2}.
    $$
    Here $\|\cdot\|_1$ is the sum of the absolute values of the entries and $\|\cdot\|_2$ is the Frobenius norm. The minimum is over all bijections.
    
    The weak product has vertex set $V(G)\times V(H)$, and $(g,h)$ is adjacent to $(g',h')$ exactly when $g$ is adjacent to $g'$ in $G$ and $h$ is adjacent to $h'$ in $H$. Its labelings use $\mathbb Z_{|V(G)|\,|V(H)|}$. The two vertex counts may have any common divisor.
