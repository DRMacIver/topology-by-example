---
name: 'Incidence space of a star on countably many twin pairs'
family: incident-twins
hypothesis: [selective, many-isolated, large-sample, star, countable]
hypothesis_phrase: '$K$ is selective with $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, $|A|$ equals $\aleph_0$ and the graph is a star'
order: 1
witness:
  G: 'TopologyByExample.IncidentTwins.smallStar'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.before_selective TopologyByExample.IncidentTwins.sample_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.before_many TopologyByExample.IncidentTwins.sample_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.before_sample TopologyByExample.IncidentTwins.sample_sub'
  star: 'TopologyByExample.IncidentTwins.small_star'
  countable: 'TopologyByExample.IncidentTwins.sample_size'
example: 'a star centred at one member of a countable sample of reserved codes'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidentTwinResults
forms:
  subject: 'an incidence space of a star on countably many twin pairs'
---
## Definition

Take an [incidence space](../../families/incident-twins/index.md) over a selective
$K$ with $\mathfrak c$ isolated points and a discrete set of
size $\mathfrak c$ inside a separable subspace. Take $|A|$ equal
to $\aleph_0$ and the graph to be a star.

For example, choose a [countable sample](../../families/incident-twins/results/sample-existence.md)
from the reserved codes. Use the
[modified patch system](../../families/isolated-twin-deletions/results/open-construction.md)
retaining these pairs, choose one of the sample codes as centre
and draw an arrow from it to every other sample code.

## Description

The star gives [first countability and continuous Urysohn separation](../../families/incident-twins/results/star.md).
The countably many anchor pairs allow a
[separable compression](../../families/incident-twins/values/separable-compression.md).
The space has [countable extent](../../families/incident-twins/results/extent.md)
but [is not Lindelöf](../../families/incident-twins/values/lindelof.md).
