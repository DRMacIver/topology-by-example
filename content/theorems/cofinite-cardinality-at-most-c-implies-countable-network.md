---
name: 'Cofinite spaces with at most $\mathfrak c$ points have a countable network'
kind: implication
hypotheses: [has-cofinite-topology, cardinality-at-most-c]
conclusion: countable-network
status: lean
lean: TopologyByExample.HasCofiniteTopology.countableNetwork
---
## Statement

A space with the [cofinite topology](../properties/has-cofinite-topology.md) and [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md) has a [countable network](../properties/countable-network.md).

## Proof

Let $X$ be such a space and let $f : X \to \mathbb R$ be an injection. The sets $f^{-1}((p, q))$ with
$p < q$ rational form a countable family. Let $U$ be an open neighbourhood of a point $x$. The set
$F = f(X \setminus U)$ is finite, and $f(x) \notin F$ because $f$ is injective. So there are rationals $p < q$
with $f(x) \in (p, q)$ and $(p, q) \cap F = \emptyset$. Then $x \in f^{-1}((p, q)) \subseteq U$. $\blacksquare$
