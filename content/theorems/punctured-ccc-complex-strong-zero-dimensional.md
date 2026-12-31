---
name: Punctured ccc complexes are strongly zero-dimensional
kind: general
concerns: {properties: [countable-chain-condition, corson-compact, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.Independence.Punctured.strong
---
## Statement

The [punctured space of a ccc complex](punctured-ccc-complex-extent.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

It is zero-dimensional as a subspace of a product of discrete pairs.
For each continuous real function all but countably many fibres lie
in [one σ-compact subspace](punctured-ccc-complex-fibres.md). These
fibres are closed in that subspace, so σ-compact and hence Menger.
There is therefore a Menger fibre at some level strictly between $0$
and $1$, and the [intermediate fibre criterion](menger-fibres-strong-zero-dimensional.md)
applies. $\blacksquare$
