# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Thawinrak’s Conjecture 6.1 on magic positivity of bipartite Minkowski sums

## Original statement

    For every finite bipartite graph $G$ with $m$ left and $n$ right vertices such that $\mathbf{1}_n=(1,\ldots,1)\in P_G(1,\ldots,1)$, and for every integer weight vector $\mathbf{y}=(y_1,\ldots,y_m)$ with $y_i\geq 1$ for each $i$, the polytope $P_G(\mathbf{y})$ is magic positive. By Lemma 2.1 of the paper this would imply that $h^*(P_G(\mathbf{y}),z)$ has only real roots.

## Source or original work

    Warut Thawinrak, “Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond,” arXiv:2612.13314v1 (8 December 2026), DOI 10.48550/arXiv.2612.13314. §6, Conjecture 6.1, p. 24 (printed and PDF page), “Magic positivity for P_G containing 1.” See also p. 2, Eq. (1), §2.1, p. 4, Eq. (7) and Lemma 2.1, and §2.2, p. 5, Eqs. (9)–(10).

## Definitions and assumptions

    Write $I_i\subseteq[n]$ for the right neighbors of the $i$-th left vertex and $e_j$ for the $j$-th standard coordinate vector of $\mathbb{R}^n$. Set $\Delta^0_{I_i}=\operatorname{conv}(\{0\}\cup\{e_j:j\in I_i\})$ and $P_G(\mathbf{y})=\sum_{i=1}^m y_i\Delta^0_{I_i}$, a Minkowski sum. The all-ones membership hypothesis is on the sum with every weight equal to $1$.
    
    For a lattice polytope $P$ of affine dimension $d$, write its Ehrhart polynomial $\operatorname{Ehr}(P,t)=|tP\cap\mathbb{Z}^n|$ in the basis $t^i(1+t)^{d-i}$ for $0\leq i\leq d$. Magic positivity means that all its coefficients in this basis are nonnegative.
