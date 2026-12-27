---
name: 'Coding a space with a $G_\delta$-diagonal by closed rays'
kind: general
concerns:
  properties: [gdelta-diagonal]
status: lean
lean: TopologyByExample.RayPowers.coding
---
## Statement

Let $X$ have a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).
There are a well-order of $X$ and a continuous injection of $X$
into the countable power of the [closed-ray topology](../families/closed-ray-topologies/index.md)
on the reverse of that well-order.

## Proof

Write the diagonal as $\bigcap_n O_n$, where $O_n$ is open in
$X\times X$. For each $x$ take an open neighbourhood $U_n(x)$
such that $U_n(x)\times U_n(x)\subseteq O_n$, by intersecting the
two sides of a rectangle about $(x,x)$.

Well-order $X$. For $y\in X$ let $f_n(y)$ be the first $x$ with
$y\in U_n(x)$. In this well-order,
$$
\{y\mid f_n(y)\le a\}=\bigcup_{x\le a} U_n(x).
$$
These open sets are the preimages of the basic rays in the reversed
order, so the sequence of maps defines a continuous map into the
product. If two points have identical sequences then they lie
together in some $U_n(x)$ for each $n$. Their pair therefore lies
on the diagonal, proving injectivity. $\blacksquare$
