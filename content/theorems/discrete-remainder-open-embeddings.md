---
name: Existence of open embeddings between discrete remainders
kind: general
concerns:
  operators: [discrete-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.exists_openEmbedding_iff
---
## Statement

For infinite $X$ and any $Y$ there is an open embedding
$X^*\to Y^*$ of [discrete remainders](../operators/discrete-remainder.md)
if and only if $|X|\le |Y|$. An *open embedding* is a homeomorphism
onto an open subspace.

## Proof

*The inequality gives an open embedding.* An injection from $X$
to $Y$ [induces a homeomorphism](discrete-remainder-injection.md)
of $X^*$ onto the clopen subset of $Y^*$ represented by its range.

*An open embedding gives the inequality.* Its
[image has a representative](discrete-remainder-open-images.md)
$B\subseteq Y$ with $|X|=|B|\le |Y|$. $\blacksquare$
