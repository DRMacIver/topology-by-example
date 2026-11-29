---
name: The rational and irrational points of an antidiagonal cannot be separated
status: lean
lean: TopologyByExample.SorgenfreyLine.not_separatedNhds_rat_irrational_antidiag
order: 6
references:
  - {source: steen-seebach-2e, locator: "Example 84"}
---
## Statement

Let $P = \{(x, -x) : x \in \mathbb{Q}\}$ and
$T = \{(x, -x) : x \in \mathbb{R} \setminus \mathbb{Q}\}$. There are no disjoint
open sets $U, V \subseteq \mathbb{S} \times \mathbb{S}$ with $P \subseteq U$ and
$T \subseteq V$.

## Proof

Suppose that $U \supseteq P$ and $V \supseteq T$ are open. We find a point of
$U \cap V$. For $(x, y) \in \mathbb{S} \times \mathbb{S}$ and an integer $n \ge 1$
let
$$S_n(x, y) = [x, x + 1/n) \times [y, y + 1/n).$$
For each point $(x, y)$ these sets form a decreasing neighbourhood base at
$(x, y)$: every neighbourhood contains a product $[x, b) \times [y, d)$ with
$b > x$ and $d > y$, and hence contains $S_n(x, y)$ once $1/n \le \min(b - x, d - y)$.

For each irrational $x$, the open set $V$ contains $(x, -x)$, so we can choose an
integer $k(x) \ge 1$ with $S_{k(x)}(x, -x) \subseteq V$. For $n \ge 1$ let
$T_n = \{x \in \mathbb{R} \setminus \mathbb{Q} : k(x) = n\}$. Then
$$\mathbb{R} = \bigcup_{q \in \mathbb{Q}} \{q\} \cup \bigcup_{n \ge 1} T_n$$
is a countable union. By the Baire category theorem for the Euclidean line, not
all of these sets are nowhere dense in the Euclidean topology. Each singleton is
nowhere dense, so some $T_N$ is not: there is a nonempty Euclidean open interval
$J$ in which $T_N$ is dense.

Choose a rational $r \in J$. Since $(r, -r) \in P \subseteq U$, there is
$n \ge N$ with $S_n(r, -r) \subseteq U$. The set $J \cap (r, r + 1/n)$ is a
nonempty Euclidean open interval contained in $J$, so it contains some
$x \in T_N$. Consider the point $(x, -r)$.

- Since $r < x < r + 1/n$, it lies in $S_n(r, -r) \subseteq U$.
- Since $-x < -r$ and $-r < -x + 1/n \le -x + 1/N$, it lies in
  $S_N(x, -x) = S_{k(x)}(x, -x) \subseteq V$.

So $(x, -r) \in U \cap V$, and $U$ and $V$ are not disjoint. $\blacksquare$
