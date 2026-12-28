---
name: Countably supported Katětov extension
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CountableTraces.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.CountableTraces.nontrivial}
lean:
  type: TopologyByExample.CountableTraces.Space
  module: TopologyByExample.Spaces.CountableTracesStars
forms:
  subject: the countably supported Katětov extension
---
## Definition

Let $D=\mathbb R\times\mathbb N$ have the discrete topology.
In its [Katětov extension](../../operators/katetov-extension.md) keep
all the points of $D$ and all free ultrafilters $p$ on $D$ containing
a countable set. Give the resulting set the subspace topology.

Thus each point of $D$ is isolated. At an added point $p$ a basic
neighbourhood is $\{p\}\cup A$ with $A\in p$. We may take $A$
countable by intersecting it with a fixed countable member of $p$.

## Description

The isolated points are [dense](dense-isolated-points.md) and
witness [countable pracompactness](countably-pracompact.md). The
space has a [small diagonal](small-diagonal.md). Choosing one
ultrafilter on each column of $D$ gives a closed discrete family
with disjoint open neighbourhoods that obstructs
[star-Lindelöfness](star-lindelof.md).
