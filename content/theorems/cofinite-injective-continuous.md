---
name: Every injective map from a T₁ space to a cofinite topology is continuous
kind: general
status: lean
lean: TopologyByExample.CofiniteTopology.continuous_of_injective
concerns:
  properties: [t1]
---
## Statement

Let $X$ be a set with the *cofinite topology*, whose open sets are $\emptyset$ and
the sets with finite complement, and let $Y$ be a [T₁](../properties/t1.md) space.
Then every injective map $f : Y \to X$ is continuous.

## Proof

The closed sets of $X$ are $X$ and the finite sets. The preimage of $X$ is $Y$. The
preimage of a finite set $F$ is the union of the finitely many sets
$f^{-1}(\{a\})$, $a \in F$, each of which has at most one point, since $f$ is
injective, and so is closed, since $Y$ is T₁. So the preimage of every closed set
is closed. $\blacksquare$
