---
name: Embeddings of sums of cofinite spaces
kind: general
concerns:
  properties: [has-cofinite-topology, t1]
status: lean
lean: TopologyByExample.TorontoStudy.cofiniteSum_embedding
---
## Statement

Let $p:X\to I$ be a map. Make the fibres open and give each fibre
the [cofinite topology](../properties/has-cofinite-topology.md).
If an injection $f:X\to X$ satisfies
$$
p(f(x))=p(f(y))\quad\Longleftrightarrow\quad p(x)=p(y),
$$
then $f$ is an embedding.

## Proof

Every fibre maps into one fibre, so the inverse image of an open
set meets each fibre in the empty set or a cofinite set, by
injectivity. Hence $f$ is continuous.

Given an open $U\subseteq X$, take the union of the fibres meeting
$f[U]$ and remove $f[X\setminus U]$. In each of these fibres the
points removed come from a single source fibre meeting $U$, and
there are only finitely many such points. The resulting set is open
and has preimage $U$. This proves the embedding property. $\blacksquare$
