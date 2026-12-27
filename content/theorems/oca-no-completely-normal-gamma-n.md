---
name: 'Under $\mathsf{OCA}$, no $\gamma\mathbb N$-space is completely normal'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.CompactHausdorff.oca_not_completelyNormal_of_gammaNSpace
concerns:
  properties: [locally-compact, t2, separable, completely-normal]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Theorem 1.1, p. 13
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md). A
[locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space with a countable open dense discrete
subspace whose complement is homeomorphic to $\omega_1$ with the order
topology cannot be [completely normal](../properties/completely-normal.md).

## Proof

By the [tower representation](gamma-n-tower-representation.md) the space
is homeomorphic to $\gamma(A)$ for an increasing $\omega_1$-tower $A$.
Under the axiom, [no such tower space is completely normal](oca-no-completely-normal-tower-space.md).
A homeomorphism takes separated sets to separated sets and open neighbourhoods
to open neighbourhoods, so the same conclusion holds in the given space.
$\blacksquare$
