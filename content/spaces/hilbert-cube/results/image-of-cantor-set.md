---
name: A continuous image of the Cantor set
status: lean
lean: TopologyByExample.HilbertCube.exists_continuous_surjective_cantor
order: 2
---
## Statement

There is a continuous surjection from the [Cantor set](../../cantor-set/index.md)
$C = \{0, 1\}^{\mathbb{N}}$ onto $Q$.

## Proof

Let $b : C \to I$ be the binary expansion map, $b(x) = \sum_{n \ge 0} x_n / 2^{n+1}$.
It is continuous: if $x$ and $y$ agree in their first $m$ coordinates, then
$|b(x) - b(y)| \le \sum_{n \ge m} 2^{-n-1} = 2^{-m}$. It is onto $I$, since every
number in $[0, 1]$ has a binary expansion.

The Cantor set is
[homeomorphic to its countable power](../../cantor-set/results/homeomorphic-to-countable-power.md);
let $h : C \to C^{\mathbb{N}}$ be a homeomorphism. Define $g : C \to Q$ by
$g(x)_m = b(h(x)_m)$. Each coordinate of $g$ is continuous, so $g$ is continuous.
Given $t \in Q$, choose for each $m$ a point $y^{(m)} \in C$ with $b(y^{(m)}) = t_m$;
then $x = h^{-1}((y^{(m)})_m)$ has $g(x) = t$. So $g$ is onto. $\blacksquare$
