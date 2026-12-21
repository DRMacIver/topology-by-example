---
name: Punctured product of a Fort space and the space of ultrafilters
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FortBeta.Space
  module: TopologyByExample.Spaces.FortBeta
forms:
  subject: the punctured product of a Fort space and the space of ultrafilters
---
## Definition

Let $F=A\cup\{\infty\}$ be the [Fort space](../fort-uncountable/index.md)
on the discrete real line $A$. Fix a free ultrafilter $p$ in the
[space of ultrafilters](../stone-cech-naturals/index.md) $K=\beta\mathbb N$. Give
$$
X=(F\times K)\setminus\{(\infty,p)\}
$$
the subspace topology. Write $D=A\times\{p\}$ for its punctured edge.

## Description

The edge is [closed and discrete](closed-discrete-continuum.md), with
one point in each open column $\{a\}\times K$. Its complement is
[countably compact](results/off-edge.md) and
[dense](density-at-most-c.md). Thus $X$ is
[pseudocompact](pseudocompact.md) despite having a closed discrete set
of cardinality continuum. The columns give
[collectionwise Hausdorffness](collectionwise-hausdorff.md) and
[countable metacompactness](countably-metacompact.md).
