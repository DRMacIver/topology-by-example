---
name: 'Eventual selections for $k$-covers in radial $\alpha_4$ spaces under PFA'
kind: general
concerns:
  properties: [radial, alpha-4, k-menger]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.eventual
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
In a [radial](../properties/radial.md)
[$\alpha_4$](../properties/alpha-4.md)
[$k$-Menger](../properties/k-menger.md) space one can select
finitely many members of each $k$-cover in a sequence so that every
compact set lies in a selected member at each sufficiently late round.

## Proof

Enumerate a [common $k$-cover refinement](pfa-radial-common-refinement.md)
as $(W_i)_{i\in\mathbb N}$. At round $n$ select, for every $i\le n$,
one member of the current cover containing $W_i$.
Each compact set is contained in some $W_i$, so these selections
work from round $i$ onwards. $\blacksquare$
