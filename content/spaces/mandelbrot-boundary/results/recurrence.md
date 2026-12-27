---
name: 'Recurrence without repetition'
status: lean
lean: TopologyByExample.MandelbrotBoundary.residual_recurrent_injective
order: 37
---
## Statement

For a residual set of $c\in B$ the points $f_c^n(0)$ are pairwise
distinct and the orbit returns to every neighbourhood of $0$ at
arbitrarily large times.

## Proof

Every equality $f_c^m(0)=f_c^n(0)$ with $m<n$ has finitely many
solutions, since the two sides are distinct polynomials. The positive
iterates have degrees $2^{n-1}$ and the initial value is constant.
Discard these countably many parameters, a meagre set in the
[perfect boundary](perfect.md). Intersect with the residual set on
which [the omega limit is $K_c$](omega-limit.md), and use $0\in K_c$. $\blacksquare$
