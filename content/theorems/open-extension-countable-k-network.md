---
name: The open extension of a space with a countable k-network has a countable k-network
kind: transfer
operator: open-extension
rule: all-implies
property: countable-k-network
status: lean
lean: TopologyByExample.SatX3.countableKNetwork_openExtension
---
## Statement

If $X$ has a [countable $k$-network](../properties/countable-k-network.md), then so does its
[open extension](../operators/open-extension.md) $X^+$.

## Proof

Let $\mathcal{N}$ be a countable $k$-network of $X$, and let $\mathcal{N}^+$ consist of the whole space
together with the members of $\mathcal{N}$, regarded as subsets of $X^+$. Let $K \subseteq U$ with $K$
compact and $U$ open in $X^+$. If $U$ contains the added point, then $U$ is the whole space and the
whole space alone serves. Otherwise $U$ and $K$ lie in $X$, $K$ is compact in $X$ and $U$ is open in $X$,
and finitely many members of $\mathcal{N}$ cover $K$ and lie inside $U$. $\blacksquare$
