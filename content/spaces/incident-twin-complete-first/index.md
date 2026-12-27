---
name: 'Incidence space of the complete graph on $\aleph_1$ twin pairs'
family: incident-twins
hypothesis: [selective, many-isolated, large-sample, full, first, many-edges]
hypothesis_phrase: '$K$ is selective with $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, $|A|$ equals $\aleph_1$ and the graph is complete with uncountably many edges'
order: 3
witness:
  G: 'TopologyByExample.IncidentTwins.initial'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.before_selective TopologyByExample.IsolatedTwins.first_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.before_many TopologyByExample.IsolatedTwins.first_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.before_sample TopologyByExample.IsolatedTwins.first_sub'
  full: 'TopologyByExample.IncidentTwins.full (TopologyByExample.IsolatedTwins.before TopologyByExample.IsolatedTwins.first_sub)'
  first: 'TopologyByExample.IsolatedTwins.first_size'
  many-edges: 'TopologyByExample.IncidentTwins.initial_edges'
example: 'the complete graph on a set of $\aleph_1$ reserved codes'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidentTwinResults
forms:
  subject: 'an incidence space of the complete graph on $\aleph_1$ twin pairs'
---
## Definition

Take an [incidence space](../../families/incident-twins/index.md) over a selective
$K$ with $\mathfrak c$ isolated points and a discrete set of
size $\mathfrak c$ inside a separable subspace. Take $|A|$ equal
to $\aleph_1$ and the graph to be complete. There are
[uncountably many edges](../../families/incident-twins/results/many-edges.md).

For example, choose $\aleph_1$ of the reserved codes in the
[modified patch construction](../../families/isolated-twin-deletions/results/open-construction.md)
and join each chosen code to every other in both directions.

## Description

The [weak continuous Urysohn condition](../../families/incident-twins/results/weak.md)
holds, while the [uniform condition fails](../../families/incident-twins/results/full.md).
There are [uncountably many closed discrete vertices](../../families/incident-twins/values/not-countable-extent.md).
The [least infinite size of a family of continuous binary tests](../../families/incident-twins/results/binary.md)
separating all the points is $\aleph_1$.
