---
name: Positive sequences are not a countable union of closed sets
status: lean
lean: TopologyByExample.BoxRealPower.positive_not_countable_closed_union
references:
  - {source: van-douwen-1975-box-products, locator: "Section 2, p. 128", note: "Finite-prefix diagonal method adapted to real coordinates."}
---
## Statement

The set $P = \{x \in X : \forall n \in \mathbb{N},\ x(n) > 0\}$ is not a countable union of closed
subsets of the countable box product $X$.

## Proof

Suppose to the contrary that $P = \bigcup_{n \in \mathbb{N}} F_n$, where each $F_n$ is closed in
the box topology on $X$; in particular $F_n \subseteq P$.

We construct recursively, for each $n \in \mathbb{N}$, a closed box
$B_n = \prod_{k \in \mathbb{N}} [a_{n, k}, b_{n, k}]$ with $a_{n, k} < b_{n, k}$ (writing
$B_n^\circ = \prod_{k \in \mathbb{N}} (a_{n, k}, b_{n, k})$ for its box-open core) and a point
$c_n \in B_n^\circ$ such that $c_n(k) = 0$ for all $k \ge n$, and
$$B_{n + 1} \subseteq B_n^\circ \cap (X \setminus F_n) \cap \{x \in X : x(n) > 0\}.$$

At $n = 0$, take $B_0 = [-1, 1]^{\mathbb{N}}$ and $c_0 = 0$. Given $B_n$ and $c_n$, since
$c_n(n) = 0$ and $c_n \in B_n^\circ$, we have $a_{n, n} < 0 < b_{n, n}$. Choose $\varepsilon > 0$
smaller than $b_{n, n}$, and define $c_{n + 1}$ to agree with $c_n$ in all coordinates except
$c_{n + 1}(n) = \varepsilon$. Then $c_{n + 1} \in B_n^\circ$, $c_{n + 1}(n) > 0$, and
$c_{n + 1}(k) = 0$ for all $k \ge n + 1$. Because $c_{n + 1}(n + 1) = 0$, we have
$c_{n + 1} \notin P$, hence $c_{n + 1} \notin F_n$. Since
$B_n^\circ \cap (X \setminus F_n) \cap \{x \in X : x(n) > 0\}$ is open in the box topology and
contains $c_{n + 1}$, it contains a closed box $B_{n + 1}$ with $c_{n + 1} \in B_{n + 1}^\circ$.

In the ordinary product topology on $\mathbb{R}^{\mathbb{N}}$, each $B_n$ is nonempty, closed, and
compact (by Tychonoff's theorem), and $B_{n + 1} \subseteq B_n$ for all $n \in \mathbb{N}$. Hence
$\bigcap_{n \in \mathbb{N}} B_n$ contains a point $x$. For every $n \in \mathbb{N}$, membership
$x \in B_{n + 1}$ implies $x(n) > 0$ and $x \notin F_n$. Thus $x \in P \setminus \bigcup_n F_n$,
contradicting $P = \bigcup_n F_n$. $\blacksquare$
