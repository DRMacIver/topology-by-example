---
name: Is the Ellentuck space countably metacompact?
origin: literature
status: solved-here
settled_by: The Ellentuck space is not countably metacompact, and hence neither is van Douwen's space $\Omega$.
properties: [countably-metacompact]
cells:
  - {space: ellentuck-topology, property: countably-metacompact}
lean:
  - declaration: TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
    statement: 'The Ellentuck space is countably metacompact if and only if van Douwen’s $\Omega$ is countably metacompact.'
  - declaration: TopologyByExample.Ellentuck.not_countablyMetacompactSpace
    statement: 'The Ellentuck space is not countably metacompact.'
  - declaration: TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace
    statement: 'Van Douwen’s $\Omega$ is not countably metacompact.'
references:
  - {source: daniels-1982, locator: 'pp. 208–210, 218', note: 'The powerset description of $\Omega$ and the question raised independently by van Douwen and Scott.'}
  - {source: van-mill-1994-problems, locator: 'Question 87', note: 'Lists the question about $\Omega$ as open in 1994.'}
---
## Statement

Is the [Ellentuck space](../spaces/ellentuck-topology/index.md)
[countably metacompact](../properties/countably-metacompact.md), that is, does
every countable open cover have a point-finite open refinement covering the
space?

## What is known

*Equivalent formulation.* Let *van Douwen's space* $\Omega$ be the set of all
subsets of $\mathbb{N}$ (including $\emptyset$), where a basic neighbourhood of
$A \subseteq \mathbb{N}$ is
$$U(A, F) = \{B \subseteq \mathbb{N} : A \subseteq B \subseteq \mathbb{N} \setminus F\}$$
for a finite set $F \subseteq \mathbb{N} \setminus A$. Each of the
[Ellentuck space](../spaces/ellentuck-topology/index.md) and $\Omega$ embeds
as a closed subspace of the other. Since
[closed subspaces of countably metacompact spaces are countably metacompact](../theorems/closed-subspace-countably-metacompact.md),
[the Ellentuck space is countably metacompact if and only if $\Omega$ is](../spaces/ellentuck-topology/results/van-douwen-omega.md).

*Related covering properties.* The Ellentuck space is
[not normal](../spaces/ellentuck-topology/normal.md),
[not metacompact](../spaces/ellentuck-topology/metacompact.md), and
[not countably paracompact](../spaces/ellentuck-topology/countably-paracompact.md),
so none of the stronger covering properties holds.

*Answer.* The Ellentuck space is
[not countably metacompact](../spaces/ellentuck-topology/countably-metacompact.md):
a family of decreasing closed sets of partial graphs, indexed by nonmeagre colour
classes of functions $\mathbb{N} \to \mathbb{N}$, has no open enlargements with
empty intersection. By the equivalence above,
[$\Omega$ is not countably metacompact either](../spaces/ellentuck-topology/results/van-douwen-omega-not-countably-metacompact.md).

## Why it matters here

This question concerns only whether the
[Ellentuck space](../spaces/ellentuck-topology/index.md) is
[countably metacompact](../properties/countably-metacompact.md).
