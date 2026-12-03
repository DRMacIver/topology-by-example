---
name: A lexicographic cone over a nonempty space fails the countable chain condition
kind: transfer
operator: pathless-cone
clauses:
  - [~result.countable-chain-condition]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PathlessCone.not_countableChainCondition
---
## Statement

If $X$ is nonempty, then the uniform cone with lexicographic height over $X$
does not satisfy the countable chain condition.

## Proof

Let $h$ be the height map of the cone onto $K$, given by $h(v)=0_K$ for the
apex $v$ and $h(x,t)=t$ on the cylinder. It is continuous, and since $X$ is
nonempty it is surjective.

The [lexicographic Hilbert cube](../spaces/lexicographic-hilbert-cube/index.md)
$K$ [does not satisfy the countable chain condition](../spaces/lexicographic-hilbert-cube/countable-chain-condition.md), so it has an uncountable
family $\mathcal I$ of pairwise disjoint nonempty open sets. The preimages $h^{-1}(I)$ for $I\in\mathcal I$ are open
and pairwise disjoint. Because $h$ is surjective, each preimage is nonempty and distinct members of
$\mathcal I$ have distinct preimages. This is an uncountable family of
pairwise disjoint nonempty open sets in the cone. $\blacksquare$
