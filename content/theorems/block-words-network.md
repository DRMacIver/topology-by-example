---
name: A network of singletons for the space of words
kind: general
concerns: {properties: [sigma-locally-finite-network, sigma-space]}
status: lean
lean: TopologyByExample.BlockWords.Block.sigma
---
## Statement

Under the [neighbourhood base hypothesis](block-words-moore.md)
on the letters, the [space of words](block-words.md) has a
[$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

At level $n$ use all singletons $\{x\}$ such that at stage $n$
of the [development](block-words-moore.md) the only cover member
containing $x$ is centred at $x$. Every singleton occurs at some
level. The open set centred at $y$ at stage $n$ meets at most the
singleton of $y$ from that level. This proves local finiteness and
all singletons together form a network. $\blacksquare$
