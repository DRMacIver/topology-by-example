---
name: The punctured tagged Corson space
construction: base
requires: [~martins-axiom-aleph-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Independence.TaggedCorson.Space required_neg_martins_2d_axiom_2d_aleph_2d_one
  module: TopologyByExample.Spaces.TaggedFurther
forms:
  subject: the punctured tagged Corson space
---
## Definition

Assume that [Martin’s axiom at $\aleph_1$](../../axioms/martins-axiom-aleph-one.md)
fails. Choose a [ccc complex](../../theorems/punctured-ccc-complex-extent.md)
$\mathcal C$ on $\omega_1$. The precaliber theorem of Todorčević and
Veličković gives a ccc complex on an uncountable set under this
hypothesis, and one can restrict it to a subset of size $\aleph_1$.

The points are the **nonempty** subsets $S$ of $\omega_1\times\mathbb N$
such that every finite subset of $\operatorname{pr}_1[S]$ belongs
to $\mathcal C$. The second coordinate is a tag. Give the space the
topology of pointwise convergence of the characteristic functions.
Equivalently, basic neighbourhoods specify finitely many coordinates
required to be present or absent.

## Description

The singleton supports form an [uncountable closed discrete
set](../../theorems/punctured-ccc-complex-extent.md).
Yet the space satisfies the
[countable chain condition](countable-chain-condition.md),
is [locally compact](locally-compact.md) and
[embeds in a topological $W$-group](embeds-in-w-group.md).
[The existence of such a space](../../theorems/cech-complete-w-group-extent-and-ma.md)
is equivalent to the failure of Martin’s axiom at $\aleph_1$.

The space is [strongly zero-dimensional](strongly-zero-dimensional.md)
and has [infinite covering dimension](finite-dimensional.md).
The tags produce a discrete sequence of closed sets whose open
expansions always have a common point. A different use
of the tags produces [a locally finite sequence of nonempty
open sets](feebly-compact.md).

The space has [cardinality $\mathfrak c$, extent $\aleph_1$ and
$2^{\aleph_1}$ homeomorphisms](results/sizes.md). One of these has
[no periodic points](torsion-homeomorphism-group.md), and the
homeomorphisms [do not form a topological group](compact-open-homeo-group.md)
in the compact-open topology.
