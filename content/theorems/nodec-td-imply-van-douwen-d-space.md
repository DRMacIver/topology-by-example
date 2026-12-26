---
name: 'Every $T_D$ nodec space is a D-space'
kind: implication
hypotheses: [t-d, nodec]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.NodecSpace.vanDouwenD
---
## Statement

A [$T_D$](../properties/t-d.md) [nodec](../properties/nodec.md) space
is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Given an open neighbourhood assignment $N$, take a maximal family of
pairs $(x,U)$ with $x$ nonisolated, $U$ open, and $x\in U\subseteq N(x)$,
such that each $U$ contains no other first coordinate of a pair in the
family. Such a family exists by Zorn's lemma, since unions of chains
preserve these requirements.

The set $D$ of first coordinates is discrete, hence
[closed](nodec-td-discrete-closed.md). If some nonisolated point $y$
were outside $\bigcup_{x\in D}N(x)$, we could adjoin
$(y,N(y)\setminus D)$ to our family. Hence the uncovered set $R$ is
closed and consists of isolated points. The union $D\cup R$ is closed
and discrete, since each of $D,R$ is closed and discrete. Its assigned
neighbourhoods cover the space. $\blacksquare$
