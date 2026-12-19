---
name: Images of open embeddings of discrete remainders
kind: general
concerns:
  operators: [discrete-remainder]
  properties: [compact, zero-dimensional, t2]
status: lean
lean: TopologyByExample.DiscreteRemainder.exists_openEmbedding_range_iff
---
## Statement

Let $X$ be infinite, let $Y$ be any set and let $U\subseteq Y^*$.
An *open embedding* is a homeomorphism onto an open subspace.
There is an open embedding of
[discrete remainders](../operators/discrete-remainder.md)
$X^*\to Y^*$ with image $U$ if and only if $U=B^*=\{q\in Y^*:B\in q\}$
for some $B\subseteq Y$ with $|B|=|X|$.

## Proof

*A set of the right size gives an embedding.* Compose a bijection
from $X$ to $B$ with the inclusion of $B$ in $Y$. This injection
[induces a homeomorphism onto $B^*$](discrete-remainder-injection.md),
which is open in $Y^*$.

*An embedding gives a set of the right size.* An open embedding
is a local homeomorphism. The
[description of local homeomorphism images](discrete-remainder-local-images.md)
gives $U=B^*$ with $|B|=|X|$. $\blacksquare$
