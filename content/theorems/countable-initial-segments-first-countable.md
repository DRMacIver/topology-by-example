---
name: Linear orders with successors and countable initial segments are first countable
kind: general
status: lean
lean: TopologyByExample.firstCountableTopology_of_countable_Iio
concerns:
  properties: [first-countable, linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$ in which every element
$p$ that is not the greatest element of $X$ has an immediate successor, that is,
a least element $p^+$ of $\{s : s > p\}$. If $\{s : s < p\}$ is countable for
every $p \in X$, then $X$ is first countable.

## Proof

We verify the hypotheses of the
[criterion for first countability of linearly ordered spaces](first-countable-linear-order-criterion.md).
Let $p \in X$. The set $\{s : s < p\}$ is countable, and it is a cofinal subset
of itself. If $p$ is the greatest element, then $\{s : s > p\}$ is empty, and the
empty set is a countable coinitial subset of it. Otherwise $\{p^+\}$ is a
countable coinitial subset of $\{s : s > p\}$, since $p^+ \le b$ for every
$b > p$. Hence $X$ is first countable. $\blacksquare$
