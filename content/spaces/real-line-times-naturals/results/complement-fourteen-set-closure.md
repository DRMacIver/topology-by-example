---
name: The complement of the fourteen-set closure is a countable sum of real lines
status: lean
lean: TopologyByExample.ComplementClosureIntervals.complementHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

Let $A$ be the subset of $\mathbb{R}$ giving
[fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md).
Then $\mathbb{R} \setminus \overline{A}$ is homeomorphic to
$\mathbb{R} \times \mathbb{N}$, where $\mathbb{N}$ has the discrete topology.

## Proof

By definition,
$$A = \{1/n : n \ge 1\} \cup (2, 3) \cup (3, 4) \cup \{9/2\} \cup [5, 6] \cup \bigl(\mathbb{Q} \cap [7, 8)\bigr),$$
so its closure in $\mathbb{R}$ is
$$\overline{A} = \{0\} \cup \{1/n : n \ge 1\} \cup [2, 4] \cup \{9/2\} \cup [5, 6] \cup [7, 8].$$
We claim that $\mathbb{R} \setminus \overline{A}$ is the disjoint union of the
open intervals
$$\left(\frac{1}{n + 2}, \frac{1}{n + 1}\right), \qquad n \in \mathbb{N},$$
together with the six open intervals
$$(-\infty, 0), \quad (1, 2), \quad (4, 9/2), \quad (9/2, 5), \quad (6, 7), \quad (8, \infty).$$

Every listed interval is disjoint from $\overline{A}$. Conversely, if
$x \in \mathbb{R} \setminus \overline{A}$ lies outside $(0, 1]$, then $x$
belongs to one of the six displayed intervals outside $[0, 1]$. If instead
$x \in (0, 1] \setminus \overline{A}$, then $x$ is not of the form $1/m$ for
any $m \ge 1$. Since $1/(k + 1) \to 0$, there is a least $k \in \mathbb{N}$
with $1/(k + 1) < x$. Because $x \le 1 = 1/1$, this index satisfies $k \ge 1$,
and minimality together with $x \ne 1/k$ gives $1/(k + 1) < x < 1/k$; setting
$n = k - 1$ places $x$ in $(1/(n + 2), 1/(n + 1))$.

These open intervals are pairwise disjoint and open in $\mathbb{R}$, so their
union $\mathbb{R} \setminus \overline{A}$ carries the disjoint-sum topology.
Each bounded open interval $(a, b)$ is homeomorphic to $\mathbb{R}$ (via an
affine map onto $(-1, 1)$ followed by $t \mapsto t/(1 - |t|)$), and the two
open rays $(-\infty, 0)$ and $(8, \infty)$ are homeomorphic to $\mathbb{R}$ via
$x \mapsto \log(-x)$ and $x \mapsto \log(x - 8)$. Since there are countably
infinitely many intervals, enumerating them by $\mathbb{N}$ produces a
homeomorphism $\mathbb{R} \setminus \overline{A} \to \mathbb{R} \times \mathbb{N}$.
$\blacksquare$
