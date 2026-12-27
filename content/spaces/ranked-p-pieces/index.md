---
name: 'P-spaces of ranked supports with countably many sparse pieces'
family: ranked-p-spaces
hypothesis: [pieces, small]
hypothesis_phrase: 'the support rule uses countably many sparse pieces and $|A|\le 2^{\mathfrak c}$'
witness:
  A: Unit
  q: TopologyByExample.RankedSigma.Rule.pieces
witness_proofs:
  pieces: rfl
  small: TopologyByExample.RankedP.unit_small
example: '$A$ a singleton'
example_name: 'the P-space of ranked supports with countably many sparse pieces and a single tag'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.RankedSigmaExamples
forms:
  subject: 'a P-space of ranked supports with countably many sparse pieces'
---
## Definition

Take the [space of ranked supports](../../families/ranked-p-spaces/index.md)
$X_\sigma$ with the rule allowing countably many sparse pieces
and a nonempty tag set $A$ of size at most $2^{\mathfrak c}$.
For example, take a single tag.

## Description

The supports form a [σ-ideal](../../families/ranked-p-spaces/results/pieces.md).
With [symmetric difference](../../families/ranked-p-spaces/values/pieces-group.md)
as addition the space is a topological group.
Each [countable power](../../families/ranked-p-spaces/results/powers.md)
with at least one factor has Lindelöf degree $\mathfrak c$ and fails
the D property.

Under [CH](../../axioms/ch.md) this group and all its nonempty
[finite powers](../../families/ranked-p-spaces/results/pieces-ch.md)
are ultraparacompact Tychonoff P-spaces of Lindelöf degree $\aleph_1$.
