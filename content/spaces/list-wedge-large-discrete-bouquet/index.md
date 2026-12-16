---
name: Wedge of the list space with a large discrete bouquet
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ListWedge.Large
  module: TopologyByExample.Spaces.CWComplexes.Bundle08
forms:
  subject: the wedge of the list space with a large discrete bouquet
---
## Definition

Let $L$ be the [countable list space](../list-dispersion-space/index.md), with dispersion point $p$, and consider the Knaster–Kuratowski bouquet $B(D)$ over a space $D$ (defined as for the [bouquet over the Tychonoff plank](../knaster-tychonoff-plank-bouquet/index.md), with $D$ in place of the plank): a copy of the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) is attached at each point of $D$ by one foot point, and the apices of all the copies are identified to one apex $a$. Take $D = \mathcal{P}(\mathcal{P}(\mathbb{R}))$. The space is the wedge sum obtained from the disjoint sum $L \sqcup B(D)$ by identifying $p$ with $a$, with the quotient topology.

Here $D$ carries the discrete topology.

## Description

The glued point is a [dispersion point](has-dispersion-point.md). The base points form a closed discrete subspace of cardinality $2^{2^{\mathfrak c}}$, so the space [has more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md) and is [not Lindelöf](lindelof.md). It [lacks the fixed-point property](fixed-point-property.md).
