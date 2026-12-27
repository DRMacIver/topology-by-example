---
name: 'Incidence space of a sample graph on countably many twin pairs'
family: incident-twins
hypothesis: [selective, many-isolated, large-sample, sample, countable]
hypothesis_phrase: '$K$ is selective with $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, $|A|$ equals $\aleph_0$ and the graph is a sample graph'
order: 2
witness:
  G: 'TopologyByExample.IncidentTwins.smallSample'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.before_selective TopologyByExample.IncidentTwins.sample_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.before_many TopologyByExample.IncidentTwins.sample_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.before_sample TopologyByExample.IncidentTwins.sample_sub'
  sample: 'TopologyByExample.IncidentTwins.small_sample'
  countable: 'TopologyByExample.IncidentTwins.sample_size'
example: 'the complete graph on a countable sample of reserved codes'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidentTwinResults
forms:
  subject: 'an incidence space of a sample graph on countably many twin pairs'
---
## Definition

Take an [incidence space](../../families/incident-twins/index.md) over a selective
$K$ with $\mathfrak c$ isolated points and a discrete set of
size $\mathfrak c$ inside a separable subspace. Take $|A|$ equal
to $\aleph_0$ and the graph to be a sample graph.

For example, use the
[modified patch system](../../families/isolated-twin-deletions/results/open-construction.md)
with $A$ a [countable sample](../../families/incident-twins/results/sample-existence.md)
from the reserved codes. Take the sample to be all of $A$,
giving both orientations of each edge.

## Description

There is a [coarser separable metric](../../families/incident-twins/values/separable-compression.md).
Nevertheless, [one sequential closure need not suffice](../../families/incident-twins/results/sample.md)
to obtain the closure of a set, while
[two always suffice](../../families/incident-twins/results/two-closures.md).
