---
name: Is the Ellentuck space countably metacompact?
origin: literature
status: open
properties: [countably-metacompact]
cells:
  - {space: ellentuck-topology, property: countably-metacompact}
lean:
  - declaration: TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
    statement: 'The Ellentuck space is countably metacompact if and only if van Douwen’s $\Omega$ is countably metacompact.'
references:
  - {source: daniels-1982, locator: 'pp. 208–210, 218', note: 'The powerset description of $\Omega$ and the question raised independently by van Douwen and Scott.'}
  - {source: van-mill-1994-problems, locator: 'Question 87', note: 'Lists the question about $\Omega$ as open in 1994.'}
---
## Statement

Does every countable open cover of the [Ellentuck space](../spaces/ellentuck-topology/index.md)
have a point-finite open refinement covering the space?

## Equivalent formulation

Van Douwen and B. Scott independently asked whether van Douwen's space $\Omega$ is
[countably metacompact](../properties/countably-metacompact.md). Its points may be
taken to be all subsets of $\mathbb N$, including the empty set. A basic
neighbourhood of $A$ consists of all supersets of $A$ disjoint from a prescribed
finite set $F\subseteq\mathbb N\setminus A$.

Each of the two spaces embeds as a closed subspace of the other. Thus
[the two questions have the same answer](../spaces/ellentuck-topology/results/van-douwen-omega.md).
Van Mill's 1994 collection lists the question about $\Omega$ as open. We have
found no later resolution under either formulation.
