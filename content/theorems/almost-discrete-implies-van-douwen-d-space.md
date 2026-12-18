---
name: 'Almost discrete spaces are D-spaces'
kind: implication
hypotheses: [almost-discrete]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.vanDouwen
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Let $p$ be the nonisolated point and $N$ a neighbourhood assignment.
Take
$$
D=\{p\}\cup(X\setminus N(p)).
$$
The complement of $D$ consists of isolated points, so $D$ is closed.
It is discrete because $N(p)$ isolates $p$ in $D$. The assigned
neighbourhoods at the points of $D$ cover $X$. $\blacksquare$
