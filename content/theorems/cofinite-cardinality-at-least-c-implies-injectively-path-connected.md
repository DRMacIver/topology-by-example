---
name: 'Cofinite spaces with at least $\mathfrak c$ points are injectively path connected'
kind: implication
hypotheses: [has-cofinite-topology, ~cardinality-less-than-c]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.HasCofiniteTopology.injectivelyPathConnected
---
## Statement

A space with the [cofinite topology](../properties/has-cofinite-topology.md) and [at least $\mathfrak c$ points](../properties/cardinality-less-than-c.md) is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Let $X$ be such a space. A map from a $T_1$ space into $X$ is continuous if its fibres are finite, since the inverse
image of a finite set is then finite and hence closed. In particular every injection $[0, 1] \to X$ is continuous.

Let $x \neq y$ be points of $X$. The set $X \setminus \{x, y\}$ has at least $\mathfrak c$ points, so there is an injection
$(0, 1) \to X \setminus \{x, y\}$. Extend it by $0 \mapsto x$ and $1 \mapsto y$ to an injection $[0, 1] \to X$. This is
an injective path from $x$ to $y$. $\blacksquare$
