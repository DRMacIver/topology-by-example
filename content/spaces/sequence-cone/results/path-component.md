---
name: The added limit is a singleton path component
order: 1
status: lean
lean: TopologyByExample.SequenceCone.path_from_limit
---
## Statement

In the [cone with an extra limit](../index.md), every point joined by
a path to $p$ equals $p$.

## Proof

Let $W$ consist of $p$ and all the principal arms
$\{n\}\times(0,1]$. Each arm is open since $n$ is isolated in
$\beta\mathbb N$. Thus $W$ is open, and deleting any one of these
arms leaves an open set, since the remaining arms still contain
all but one $s_n$. Consequently every connected subset of $W$
containing $p$ is a singleton.

Let $\gamma:[0,1]\to X$ be a path starting at $p$. Around each
$t$ with $\gamma(t)=p$, take a connected neighbourhood mapped into
$W$. Its image is $\{p\}$, so $\gamma^{-1}(\{p\})$ is open.
It is closed as well since the complement of $\{p\}$ is the open
cone. As $[0,1]$ is connected, $\gamma$ is constant. $\blacksquare$
