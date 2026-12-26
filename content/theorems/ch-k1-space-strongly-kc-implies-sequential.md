---
name: Under CH compactly coherent strongly KC spaces are sequential
kind: implication
hypotheses: [k1-space, strongly-kc]
conclusion: sequential
axioms: [ch]
status: lean
lean: TopologyByExample.StronglyKCSpace.sequential_of_ch
references:
  - {source: dow-2017-c-closed, locator: 'abstract', note: 'reports the theorem of Ismail and Nyikos that compact Hausdorff strongly KC spaces are sequential if $2^{\mathfrak t}>2^\omega$'}
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Every [strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

The strongly KC property passes to subspaces, since a countably compact
subset of a subspace is countably compact in the ambient space and
therefore closed there. Each compact subspace is thus
[sequentially compact](ch-compact-strongly-kc-implies-sequentially-compact.md)
and hence [sequential](sequentially-compact-strongly-kc-implies-sequential.md).
A sequentially closed set therefore has closed intersection with each compact
subspace. The $k_1$ property makes it closed in the whole space. $\blacksquare$
