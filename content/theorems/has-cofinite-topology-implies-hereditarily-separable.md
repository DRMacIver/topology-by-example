---
name: Every space with the cofinite topology is hereditarily separable
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.HasCofiniteTopology.hereditarilySeparable
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Let $Y$ be a subspace. If $Y$ is finite, it is itself a countable dense
subset. Otherwise choose a countably infinite subset $D$ of $Y$.
Each nonempty open set in $Y$ is the trace of a nonempty open set in the
ambient space, so its complement in $Y$ is finite. It must therefore
meet $D$. $\blacksquare$
