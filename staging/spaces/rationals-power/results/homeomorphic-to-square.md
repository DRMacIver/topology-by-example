---
name: Homeomorphic to its square
status: lean
lean: TopologyByExample.RationalsPower.nonempty_homeomorph_prod
order: 1
---
## Statement

$\mathbb{Q}^{\mathbb{N}}$ is homeomorphic to $\mathbb{Q}^{\mathbb{N}} \times \mathbb{Q}^{\mathbb{N}}$.

## Proof

Define $h(x) = ((x_{2n})_n, (x_{2n+1})_n)$, splitting a sequence into its terms
of even and of odd index. It is a bijection, with inverse interleaving two
sequences. Each coordinate of $h(x)$ is a coordinate of $x$, and each coordinate
of $h^{-1}(y, z)$ is a coordinate of $y$ or of $z$; since maps into products are
continuous when their coordinates are, $h$ and $h^{-1}$ are continuous.
$\blacksquare$

The same argument shows that the countable power of any space is homeomorphic to
its square.
