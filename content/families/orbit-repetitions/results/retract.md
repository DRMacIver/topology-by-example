---
name: 'The countable power as a retract'
status: lean
lean: TopologyByExample.OrbitRepetition.retract
order: 4
---
## Statement

There is an embedding $X^{\mathbb N}\to R(X)$ with a continuous left inverse.

## Proof

Choose $x\in R(X)$ by [nonemptiness](../values/nonempty.md). Send
$y\in X^{\mathbb N}$ to the tuple whose entries at $2n$ and $2n+1$
are $y_n$ and $x_n$, respectively. The odd entries ensure that every
orbit occurs infinitely often. Reading the even entries recovers $y$.
Both maps are continuous coordinatewise. $\blacksquare$
