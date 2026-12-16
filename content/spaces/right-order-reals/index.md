---
name: Right order topology on a set of reals with no least and no greatest element
aliases: [right order topology on the real line, right ray topology on the reals]
family: right-order-topologies
hypothesis: [no-bot, no-top, embeds-in-reals, nontrivial]
hypothesis_phrase: "$X$ is nonempty, order-isomorphic to a subset of the real line, and has no least and no greatest element"
order: 5
witness: {X: "ℝ"}
witness_proofs:
  embeds-in-reals: "⟨id, strictMono_id⟩"
example: 'the real line $\mathbb{R}$'
example_name: 'the right order topology on $\mathbb{R}$'
cross_ids:
  steen-seebach: [49, 50]
  pi-base: S000042
construction: base
lean:
  module: TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
references:
  - {source: steen-seebach-2e, locator: "Examples 49–50, p. 74", note: "the right order topology, and its instance on the real line"}
forms:
  subject: the right order topology on a set of reals with no least and no greatest element
---
## Definition

The [right order topology](../../families/right-order-topologies/index.md) on a nonempty linearly
ordered set $X$ that is order-isomorphic to a subset of the real line and has no least and no
greatest element. The example is the real line $\mathbb{R}$, whose open sets are $\emptyset$,
$\mathbb{R}$ and the rays $(a, \infty)$; the rationals and the integers are other examples.

## Description

The space is [second countable](../../families/right-order-topologies/values/second-countable.md),
since $X$ embeds in the real line, and so
[Lindelöf](../../theorems/second-countable-implies-lindelof.md). It is
[not countably compact](../../families/right-order-topologies/values/not-countably-compact.md), as the
rays $(c_n, \to)$ along a sequence $c_n$ with no lower bound show, and it is
[meagre in itself](../../families/right-order-topologies/values/not-second-category.md), being the
union of the closed rays $(\leftarrow, c_n]$ along a sequence with no upper bound. It is still
[weakly locally compact](../../families/right-order-topologies/values/weakly-locally-compact.md),
each closed ray $[a, \to)$ being a compact neighbourhood of the points above $a$. Like every right order topology it is
[hereditarily connected](../../families/right-order-topologies/values/hereditarily-connected.md),
and so [hyperconnected](../../theorems/hereditarily-connected-implies-hyperconnected.md),
[locally path connected](../../theorems/hereditarily-connected-implies-locally-path-connected.md)
and [ultraconnected](../../theorems/hereditarily-connected-implies-ultraconnected.md), hence
[path connected](../../theorems/ultraconnected-implies-path-connected.md).
