---
name: A cozero set witnessing a closure point
kind: general
concerns: {properties: [completely-regular, countable-tightness]}
status: lean
lean: TopologyByExample.TightCozero.witness
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and [countably tight](../properties/countable-tightness.md).
For any open $U\subseteq X$ and $x\in\overline U$, there is a
[cozero set](../glossary/zero-and-cozero-sets.md) $V\subseteq U$ with $x\in\overline V$.

## Proof

Choose a countable $D\subseteq U$ with $x\in\overline D$.
For each $y\in D$ take a continuous $f_y:X\to[0,1]$ equal to $1$
at $y$ and $0$ off $U$. The union $V$ of their cozero sets is a
cozero set. Indeed, enumerate $D$ with repetitions as $(y_n)$
and use the uniformly convergent series
$\sum_{n\ge0}2^{-n-1}f_{y_n}$. Now $D\subseteq V\subseteq U$. $\blacksquare$
