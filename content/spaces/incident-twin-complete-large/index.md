---
name: 'Incidence space of the complete graph on $\mathfrak c$ twin pairs'
family: incident-twins
hypothesis: [selective, many-isolated, large-sample, full, continuum, many-edges]
hypothesis_phrase: '$K$ is selective with $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, $|A|$ equals $\mathfrak c$ and the graph is complete with uncountably many edges'
order: 6
witness:
  G: 'TopologyByExample.IncidentTwins.universal'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.before_selective TopologyByExample.IsolatedTwins.full_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.before_many TopologyByExample.IsolatedTwins.full_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.before_sample TopologyByExample.IsolatedTwins.full_sub'
  full: 'TopologyByExample.IncidentTwins.full (TopologyByExample.IsolatedTwins.before TopologyByExample.IsolatedTwins.full_sub)'
  continuum: 'TopologyByExample.IsolatedTwins.reserve_size'
  many-edges: 'TopologyByExample.IncidentTwins.universal_edges'
example: 'the complete graph on the entire reserve'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidentTwinResults
forms:
  subject: 'an incidence space of the complete graph on $\mathfrak c$ twin pairs'
---
## Definition

Take an [incidence space](../../families/incident-twins/index.md) over a selective
$K$ with $\mathfrak c$ isolated points and a discrete set of
size $\mathfrak c$ inside a separable subspace. Take $|A|$ equal
to $\mathfrak c$ and the graph to be complete. There are
[uncountably many edges](../../families/incident-twins/results/many-edges.md).

For example, start with the
[modified patch system retaining every reserved pair](../isolated-twins-before-continuum/index.md).
Take every ordered pair of distinct reserved codes as an edge.

## Description

This [weakly continuously Urysohn space](../../families/incident-twins/results/weak.md)
[is not continuously Urysohn](../../families/incident-twins/results/full.md).
Its [active anchors](../../families/incident-twins/results/active.md)
fail to be closed in the old subspace, since
[the Fréchet–Urysohn property fails](../../families/incident-twins/values/full-not-frechet.md).
The space is [ultranormal](../../families/incident-twins/values/ultranormal.md)
and [countably paracompact](../../families/incident-twins/values/countably-paracompact.md).
