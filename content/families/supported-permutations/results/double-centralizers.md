---
name: 'Finite double centralizers'
order: 6
status: lean
lean: TopologyByExample.PointwisePerm.Data.finite_double
references:
  - source: banakh-guran-protasov-permutation-topologies
    locator: 'Proposition 5.6, arXiv p. 7'
    note: The cited result takes the double centralizer inside the finitary group.
---
## Statement

For a finite family of finitary permutations the centralizer of
its centralizer is finite.

## Proof

Let $D$ be the union of the supports of the given permutations.
Every permutation fixing $D$ pointwise commutes with every member
of the family. Thus each member of the double centralizer commutes
with every transposition outside $D$. The [fresh transposition
argument](centralizers.md) shows that it fixes $I\setminus D$
pointwise. There are only finitely many permutations of $D$. $\blacksquare$
