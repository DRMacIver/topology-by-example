---
name: Finite open subsets in semiregular Baire spaces without nontrivial convergent sequences
kind: general
concerns: {properties: [baire, semiregular, sigma-locally-finite-network, has-nontrivial-convergent-sequence, locally-finite]}
status: lean
lean: TopologyByExample.NetworkSequences.finite_open
---
## Statement

Let $X$ be a [semiregular](../properties/semiregular.md)
[Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).
Then every nonempty open set in $X$ contains a finite nonempty open set.

## Proof

Given a nonempty open set $U$, choose $x\in U$ with a
[countable neighbourhood base](baire-semiregular-network-dense-countable-character.md).
Some neighbourhood $W$ of $x$ is finite, since otherwise an
[injective sequence would converge to $x$](countable-character-infinite-neighbourhoods-convergent-sequence.md).
Now $U\cap\operatorname{int} W$ is open, finite and contains $x$. $\blacksquare$
