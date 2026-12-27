---
name: 'Incidence space of a star on $\mathfrak c$ twin pairs'
family: incident-twins
hypothesis: [selective, many-isolated, large-sample, star, continuum, many-edges]
hypothesis_phrase: '$K$ is selective with $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, $|A|$ equals $\mathfrak c$ and the graph is a star with uncountably many edges'
order: 4
witness:
  G: 'TopologyByExample.IncidentTwins.largeStar'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.before_selective TopologyByExample.IsolatedTwins.full_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.before_many TopologyByExample.IsolatedTwins.full_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.before_sample TopologyByExample.IsolatedTwins.full_sub'
  star: 'TopologyByExample.IncidentTwins.large_star'
  continuum: 'TopologyByExample.IsolatedTwins.reserve_size'
  many-edges: 'TopologyByExample.IncidentTwins.large_star_edges'
example: 'a star directed from one reserved code to the rest of the reserve'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidentTwinResults
forms:
  subject: 'an incidence space of a star on $\mathfrak c$ twin pairs'
---
## Definition

Take an [incidence space](../../families/incident-twins/index.md) over a selective
$K$ with $\mathfrak c$ isolated points and a discrete set of
size $\mathfrak c$ inside a separable subspace. Take $|A|$ equal
to $\mathfrak c$ and the graph to be a star. There are
[uncountably many edges](../../families/incident-twins/results/many-edges.md).

For example, take the [entire reserve](../isolated-twins-before-continuum/index.md)
as $A$ in the modified patch system and choose any reserved code
as centre.

## Description

There is [continuous Urysohn separation](../../families/incident-twins/results/star.md)
without [submetrizability](../../families/incident-twins/values/not-submetrizable.md).
The centre has only two anchors, and they are the only ones that can
be active. This gives [first countability](../../families/incident-twins/values/first-countable.md).
The [uncountably many edges prevent countable extent](../../families/incident-twins/values/not-countable-extent.md).
