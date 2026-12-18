---
name: Vanishing first homology detects simple connectivity for abelian fundamental groups
kind: implication
hypotheses: [path-connected, abelian-fundamental-group, trivial-first-homology]
conditions: [nonempty]
conclusion: simply-connected
status: lean
lean: TopologyByExample.simple_of_path_abelian_h1
---
## Statement

A nonempty [path-connected](../properties/path-connected.md) space with
[abelian fundamental group](../properties/abelian-fundamental-group.md)
and [trivial first homology](../properties/trivial-first-homology.md) is
[simply connected](../properties/simply-connected.md).

## Proof

At any basepoint the degree-one Hurewicz isomorphism identifies the
first integral homology group with the abelianisation of the fundamental
group. Since the fundamental group is already abelian, it is trivial. $\blacksquare$
