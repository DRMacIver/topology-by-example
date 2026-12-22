---
name: Trivial first homology and fundamental groups of Artinian spaces of dimension at most one
kind: implication
hypotheses: [artinian, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.ArtinianSpace.finite_fundamentalGroup
---
## Statement

Every [Artinian](../properties/artinian.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
with [trivial first homology](../properties/trivial-first-homology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

In fact all the fundamental groups are trivial. The singular chain
complex splits as a direct sum over path components, since each
simplex and all its faces lie in one component. Thus each component
has trivial first homology. By the degree-one Hurewicz theorem its
fundamental group has trivial abelianisation.

The group is [free](artinian-dimension-one-free-fundamental-groups.md).
If it had a generator in a free basis we could send that generator to
$1$ and all others to $0$ to obtain a surjection onto $\mathbb Z$.
Hence the basis is empty. $\blacksquare$
