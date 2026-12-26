---
name: CW-complexes with a countable dispersion set, countable homeomorphism group, and the homeomorphism fixed-point property are subsingletons
kind: implication
hypotheses:
  - cw-complex
  - has-countable-dispersion-set
  - countable-homeomorphism-group
  - homeomorphism-fixed-point-property
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_cw_countableDispersionSet_countableHomeoGroup_hfpp
---
## Statement

Every [CW-complex](../properties/cw-complex.md) with a [countable dispersion set](../properties/has-countable-dispersion-set.md), a [countable homeomorphism group](../properties/countable-homeomorphism-group.md), and the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) is a [subsingleton](../properties/subsingleton.md).

## Proof

Let $D \subseteq X$ be a countable dispersion set, so $X \setminus D$ is totally disconnected.

First, $X$ has no cells of dimension $m \ge 2$. Suppose an $m$-cell existed with $m \ge 2$, and restrict its characteristic map to the continuous injection $f : I^2 \to X$ sending $(s, t) \in I^2$ to the point with first two coordinates $s/2, t/2$ and remaining coordinates $0$ in the open unit ball of $\mathbb{R}^m$. For each $s \in I$, the image $f(\{s\} \times I)$ is a connected subset of $X$ containing more than one point, so it cannot lie in the totally disconnected set $X \setminus D$ and therefore meets $D$ at some point $f(s, t_s)$. By injectivity of $f$, the assignment $s \mapsto f(s, t_s)$ injects the uncountable interval $I$ into the countable set $D$, a contradiction.

Second, $X$ has no $1$-cells. Since $X$ has no cells of dimension at least $2$, any $1$-cell $e^1$ is top-dimensional, hence open in $X$ and homeomorphic to $(-1, 1)$. For each $t \in I$, there is an autohomeomorphism of $(-1, 1)$ sending $0$ to $t/4$ and equal to the identity outside $[-1/2, 1/2]$. Transferring this map to $e^1$ and extending by the identity on $X \setminus e^1$ yields an autohomeomorphism of $X$. Distinct values of $t \in I$ yield distinct images of the point corresponding to $0$, producing uncountably many autohomeomorphisms of $X$ and contradicting that the homeomorphism group of $X$ is countable.

Hence $X$ contains only $0$-cells. Every subset of $X$ meets each closed cell (a singleton) in a finite, hence closed, set, so by the weak topology $X$ is discrete. Any discrete space with two distinct points admits a fixed-point-free autohomeomorphism (swapping those two points and fixing all others), contradicting the homeomorphism fixed-point property. Therefore $X$ is a subsingleton. $\blacksquare$
