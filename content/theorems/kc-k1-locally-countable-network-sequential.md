---
name: 'A KC $k_1$-space locally having a countable network is sequential'
kind: implication
hypotheses: [kc-space, k1-space, locally-countable-network]
conclusion: sequential
status: lean
lean: TopologyByExample.OnePointTests.sequential_network
lean_proof: "@TopologyByExample.OnePointTests.sequential_network X t h1 h2 (.inl h3)"
---
## Statement

A [KC](../properties/kc-space.md) [$k_1$-space](../properties/k1-space.md)
that [locally has a countable network](../properties/locally-countable-network.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed and $K$ compact. The local hypothesis
passes to $K$, so $K$ has a [countable network](locally-countable-network-lindelof-implies-countable-network.md).
It is therefore [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md)
and [sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).

Now $A\cap K$ is sequentially closed in $K$, hence sequentially compact.
It is both countably compact and Lindelöf, so it is
[compact](lindelof-countably-compact-implies-compact.md). By KC it is
closed. The $k_1$ condition makes $A$ closed. $\blacksquare$
