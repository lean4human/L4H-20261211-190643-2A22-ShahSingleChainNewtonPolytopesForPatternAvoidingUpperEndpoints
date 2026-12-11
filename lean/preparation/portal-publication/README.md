# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Single-chain Newton polytopes under pattern avoidance at the upper endpoint

## Original statement

    For every permutation size $n$ and every $u,w\in S_n$ with $u\leq w$ in strong Bruhat order, suppose that $w$ avoids both $4231$ and $3142$. Does the Postnikov–Stanley polynomial $D_u^w$ have a single-chain Newton polytope? Equivalently, must there be a saturated chain $C$ from $u$ to $w$ such that $\operatorname{supp}(m_C)=\operatorname{supp}(D_u^w)$?

## Source or original work

    Kian C. Shah, A counterexample to the conjecture on single-chain Newton polytopes of Postnikov–Stanley polynomials, arXiv first version, November 2026. Conclusion, Section Five, Open Problems and Perspectives, the fallback question of Open Problem Two, page twelve. See also Remark Three dot Four and Table Three, page seven.

## Definitions and assumptions

    Write $S_n$ for the permutations of $\{1,\ldots,n\}$. In one-line notation, an upward cover swaps positions $a<b$ of a permutation $v$ when $v(a)<v(b)$ and there is no $a<c<b$ with $v(a)<v(c)<v(b)$. In strong Bruhat order, $u\leq w$ means there is a sequence of such covers from $u$ to $w$. Such a sequence is a saturated chain, with the empty sequence allowed for equal endpoints.
    
    The cover swapping $a$ and $b$ has label $x_a+\cdots+x_{b-1}$. Let $m_C$ be the product of these labels along the chain $C$, and let $\ell(v)$ be the inversion count of $v$. The polynomial is
    $$
    D_u^w=\frac{1}{(\ell(w)-\ell(u))!}\sum_C m_C,
    $$
    where the sum runs over all saturated chains from $u$ to $w$. Here $\operatorname{supp}$ is the set of exponent vectors of monomials with nonzero coefficient. The positivity of the chain weights' nonzero coefficients gives $\operatorname{supp}(D_u^w)=\bigcup_C\operatorname{supp}(m_C)$.
    
    A permutation contains a pattern if some subsequence has the same relative order as that pattern. It avoids the pattern if no such subsequence exists. The avoidance assumption is on $w$ alone, and the question includes every lower endpoint $u\leq w$.
