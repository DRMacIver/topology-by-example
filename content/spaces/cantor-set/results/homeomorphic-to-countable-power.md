---
name: Homeomorphic to its own countable power
status: lean
lean: TopologyByExample.CantorSet.nonempty_homeomorph_pi
order: 2
---
## Statement

The Cantor set $C$ is homeomorphic to its countable power $C^{\mathbb{N}}$.

## Proof

Fix a bijection $\pi : \mathbb{N} \times \mathbb{N} \to \mathbb{N}$, and define
$h : C \to C^{\mathbb{N}}$ by $h(x) = (h(x)_m)_m$ with $h(x)_m = (x_{\pi(m, n)})_n$.
Then $h$ is a bijection, with inverse sending $(y^{(m)})_m$ to the sequence whose
term of index $\pi(m, n)$ is $y^{(m)}_n$. Each coordinate of each coordinate of
$h(x)$ is a single coordinate of $x$, and each coordinate of $h^{-1}(y)$ is a
single coordinate of a single $y^{(m)}$. Since a map into a product is continuous
when each of its coordinates is, and coordinate projections are continuous, both
$h$ and $h^{-1}$ are continuous. $\blacksquare$
