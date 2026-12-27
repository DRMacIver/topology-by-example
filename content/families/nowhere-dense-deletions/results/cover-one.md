---
name: 'Three covering properties at the first uncountable bound'
order: 32
status: lean
lean: TopologyByExample.ThinDeletion.cover_one
when: [polish, uncountable, aleph-one-bound]
---
## Statement

For uncountable Polish $X$, each of countable metacompactness,
submetacompactness and subparacompactness of $X_{\aleph_1}$
is equivalent to the [continuum hypothesis](../../../axioms/ch.md).

## Proof

*Under the continuum hypothesis.* Apply
[subparacompactness](subparacompactness.md) and its consequences.

*When the continuum hypothesis fails.* Even
[countable metacompactness](countable-metacompactness.md) fails. $\blacksquare$
