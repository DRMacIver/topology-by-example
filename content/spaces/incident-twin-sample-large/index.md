---
name: 'Incidence space of a sample graph on $\mathfrak c$ twin pairs'
family: incident-twins
hypothesis: [selective, many-isolated, large-sample, sample, continuum]
hypothesis_phrase: '$K$ is selective with $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, $|A|$ equals $\mathfrak c$ and the graph is a sample graph'
order: 5
witness:
  G: 'TopologyByExample.IncidentTwins.largeSample'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.before_selective TopologyByExample.IsolatedTwins.full_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.before_many TopologyByExample.IsolatedTwins.full_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.before_sample TopologyByExample.IsolatedTwins.full_sub'
  sample: 'TopologyByExample.IncidentTwins.large_sample'
  continuum: 'TopologyByExample.IsolatedTwins.reserve_size'
example: 'the graph on the entire reserve with edges only within a countable sample'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidentTwinResults
forms:
  subject: 'an incidence space of a sample graph on $\mathfrak c$ twin pairs'
---
## Definition

Take an [incidence space](../../families/incident-twins/index.md) over a selective
$K$ with $\mathfrak c$ isolated points and a discrete set of
size $\mathfrak c$ inside a separable subspace. Take $|A|$ equal
to $\mathfrak c$ and the graph to be a sample graph.

For example, use [all reserved codes](../isolated-twins-before-continuum/index.md)
for $A$. Choose a [countable sample](../../families/incident-twins/results/sample-existence.md)
within it and use both orientations of every edge between two
members of the sample.

## Description

The [sample](../../families/incident-twins/results/sample.md)
gives continuous Urysohn separation and prevents the Fréchet–Urysohn
property. With only countably many edges the space has
[countable extent](../../families/incident-twins/values/countable-extent.md).
With continuum many pairs it has
[no coarser metric](../../families/incident-twins/values/not-submetrizable.md).
