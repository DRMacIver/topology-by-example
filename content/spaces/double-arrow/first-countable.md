---
value: true
status: lean
lean: TopologyByExample.DoubleArrow.instFirstCountableTopology
---
## Proof

Let $L = [0, 1] \times \{0, 1\}$ with the lexicographic order. The set $D$ is the
interval of $L$ from $(0, 1)$ to $(1, 0)$, so it is order-connected in $L$: if
$p, q \in D$ and $p \le s \le q$ then $s \in D$. By the theorem that
[order-connected subsets inherit the criterion for first countability](../../theorems/first-countable-order-connected-subset.md),
it suffices to show that for every $p \in L$ the set $\{s : s < p\}$ has a
countable cofinal subset and the set $\{s : s > p\}$ has a countable coinitial
subset.

*Cofinal subsets.* Let $p = (x, i) \in L$.

- If $i = 1$, the point $(x, 0)$ is the greatest element of $\{s : s < p\}$, so
  $\{(x, 0)\}$ is cofinal in it.
- If $i = 0$ and $x = 0$, nothing lies below $p$, and the empty set is cofinal.
- If $i = 0$ and $x > 0$, let $A = \{(q, 1) : q \in \mathbb{Q},\ 0 \le q < x\}$,
  a countable set of points below $p$. If $(y, j) < p$, then $y < x$; choose a
  rational $q$ with $y < q < x$, so that $(y, j) < (q, 1) \in A$. So $A$ is
  cofinal.

*Coinitial subsets.* The map $(x, i) \mapsto (1 - x, 1 - i)$ is a bijection of
$L$ onto itself that reverses the order. It carries a countable cofinal subset
of $\{s : s < p\}$ to a countable coinitial subset of $\{s : s > p'\}$, where
$p'$ is the image of $p$. Since every point of $L$ is such an image, every set
$\{s : s > p\}$ has a countable coinitial subset. $\blacksquare$
