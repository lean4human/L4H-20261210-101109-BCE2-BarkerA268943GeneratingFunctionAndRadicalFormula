# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function and radical-formula conjectures for OEIS A268943

## Original statement

    For each integer $n\ge 1$, take words $w=(w_1,\ldots,w_n)$ over $\{0,1,\ldots,7\}$. In increasing order of $i$, record one label $w_i$ for every $1\le i<n$ with $w_i=w_{i+1}$. Write $a(n)$ for the number of words in which each label after the first is the previous label plus one modulo $8$.
    
    Barker conjectured the following two identities.
    
    1. The ordinary generating series satisfies
       $$
       F(X)=\sum_{n\ge 1}a(n)X^n=\frac{8X(1-5X-7X^2)}{(1-7X)(1-6X-8X^2)}.
       $$
    2. For every $n\ge 1$,
       $$
       a(n)=\frac{-272\cdot 7^n+(153-37\sqrt{17})(3-\sqrt{17})^n+(3+\sqrt{17})^n(153+37\sqrt{17})}{34}.
       $$

## Source or original work

    R. H. Hardin, OEIS A268943 (entry dated 16 February 2016), revision 8. Colin Barker’s generating function and radical formula are recorded as conjectures dated 17 January 2019 in FORMULA. See also NAME and OFFSET (1,1).

## Definitions and assumptions

    Overlapping adjacent pairs are recorded separately. An empty or single-label list satisfies the rule. The positions form a line, so the last position and the first do not form an extra pair. Distinct words are counted separately, with no identification under rotations or relabelings. Work in the formal power series ring $\mathbb{Q}[[X]]$ with the degree-zero coefficient of $F$ set to $0$. In the radical formula, $\sqrt{17}$ is the nonnegative real square root.
