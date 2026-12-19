---
name: Open components from closed cozero sets and compact coherence
kind: general
concerns:
  properties: [k1-space, open-components]
status: lean
lean: TopologyByExample.FSpace.openComponents_of_closed_cozero
---
## Statement

In a [$k_1$-space](../properties/k1-space.md) where all [cozero sets](../properties/f-space.md)
are closed, [components are open](../properties/open-components.md).

## Proof

Fix $x$ and let $Q$ be the intersection of all clopen neighbourhoods
of $x$. Each point outside $Q$ belongs to a clopen set missing $x$.

For any compact $K$, a single clopen set missing $x$ contains
$K\setminus Q$. Otherwise, starting with the empty set, successively
adjoin clopen sets missing $x$ so that the resulting increasing sequence
$(C_n)$ has strictly increasing traces on $K$. Its union $C$ is a
cozero set, as witnessed by the uniformly convergent sum of the
indicator functions with weights $2^{-n}$. Thus $C$ is closed.
The compact set $K\cap C$ is covered by the increasing open sets
$C_n$ and hence lies in one of them, a contradiction.

It follows that $K\setminus Q$ is closed in $K$ for every compact $K$,
so $X\setminus Q$ is closed. Thus $Q$ is clopen. Any disconnection of
$Q$ would give a smaller clopen neighbourhood of $x$, contradicting
its definition. Hence $Q$ is the component of $x$. $\blacksquare$
