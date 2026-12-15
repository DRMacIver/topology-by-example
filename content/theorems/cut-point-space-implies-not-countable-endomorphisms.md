---
name: Cut-point spaces have uncountably many continuous self-maps
kind: implication
hypotheses: [cut-point-space]
conclusion: ~countable-endomorphisms
status: lean
lean: TopologyByExample.CutPointSpace.not_countable_endomorphisms
---
## Statement

No [cut-point space](../properties/cut-point-space.md) has
[countably many continuous self-maps](../properties/countable-endomorphisms.md).

## Proof

Suppose $X$ were such a space. Then $X$ is
[countable](countable-endomorphisms-implies-countable.md) by considering
the constant maps. Failure of $T_1$ would make it
[Noetherian](countable-endomorphisms-not-t1-implies-noetherian.md)
and therefore [compact](noetherian-implies-compact.md), whereas
[no cut-point space is compact](cut-point-space-implies-not-compact.md).

Thus $X$ is $T_1$ and has a [locally finite sequence of disjoint
closed sides](locally-finite-cut-sides.md). Collapsing them
[independently](independent-collapses.md) gives at least
$2^{\aleph_0}$ distinct continuous self-maps, a contradiction.
$\blacksquare$
