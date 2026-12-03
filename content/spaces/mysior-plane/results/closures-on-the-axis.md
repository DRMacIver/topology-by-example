---
name: Closures of open sets on the horizontal axis
status: lean
lean: TopologyByExample.MysiorPlane.eventually_axis_mem_closure
order: 1
---
## Statement

Let $A \subseteq \mathbb{R}$ be dense in $\mathbb{R}$ with the Euclidean topology, and let $G$ be an open set of the Mysior plane containing $(a, 0)$ for every $a \in A$. Then the set of coordinates $x \in \mathbb{R}$ for which $(x, 0)$ lies in the closure $\overline{G}$ (taken in the Mysior plane) contains a countable intersection of dense open subsets of $\mathbb{R}$ with the Euclidean topology.

## Proof

For each $a \in A$, choose $r_a > 0$ so that $U_{r_a}(a) \subseteq G$. For every positive integer $n$, define
$$
D_n = \bigcup_{a \in A} \bigl(a + 1,\ a + 1 + \min(r_a, 1/n)\bigr).
$$
Each $D_n$ is open and dense in $\mathbb{R}$ with the Euclidean topology. It is a union of open intervals, hence open; given any nonempty open interval $(u, v) \subseteq \mathbb{R}$, density of $A$ yields $a \in A$ with $u - 1 < a < v - 1$, so $u < a + 1 < v$, and the nonempty interval $(a + 1, \min(v, a + 1 + \min(r_a, 1/n)))$ lies in $(u, v) \cap D_n$.

Now let $x \in \bigcap_{n \ge 1} D_n$, and let $\varepsilon > 0$. Choose a positive integer $n$ with $1/n < \varepsilon$, and pick $a \in A$ such that $x \in (a + 1, a + 1 + \min(r_a, 1/n))$. Put $t = x - a - 1$. Then $0 < t < \min(r_a, 1/n) < \varepsilon$, and $x = a + 1 + t$. The point $(x, t) = (a + 1 + t, t)$ therefore lies both in the vertical segment of $U_\varepsilon(x)$ and in the upper slanted segment of $U_{r_a}(a) \subseteq G$. Thus every basic neighbourhood $U_\varepsilon(x)$ meets $G$, so $(x, 0) \in \overline{G}$. $\blacksquare$
