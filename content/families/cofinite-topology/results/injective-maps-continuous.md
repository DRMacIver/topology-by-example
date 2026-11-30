---
name: Injective maps from T₁ spaces are continuous
status: lean
lean: TopologyByExample.CofiniteTopology.continuous_of_injective
order: 4
---
## Statement

Let $Y$ be a [T₁](../../../properties/t1.md) space. Then every injective map
$f : Y \to X$ is continuous.

## Proof

The closed sets of $X$ are $X$ and the finite sets, so it suffices to show that
the preimage of each is closed. The preimage of $X$ is $Y$. The preimage of a
finite set $F$ is the union of the finitely many sets $f^{-1}(\{a\})$, $a \in F$.
Each of these has at most one point, since $f$ is injective, and so is closed,
since $Y$ is T₁. $\blacksquare$
