---
name: A criterion for first countability of linearly ordered spaces
kind: general
status: lean
lean: TopologyByExample.firstCountableTopology_of_countable_cofinal
concerns:
  properties: [first-countable, linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$. Suppose that for every
$p \in X$ the set $\{s : s < p\}$ has a countable cofinal subset (a countable
$A \subseteq \{s : s < p\}$ such that every $b < p$ satisfies $b \le a$ for some
$a \in A$), and the set $\{s : s > p\}$ has a countable coinitial subset
(defined dually). Then $X$ is first countable.

## Proof

Fix $p$, a countable cofinal subset $\{a_m\}$ of $\{s : s < p\}$ and a countable
coinitial subset $\{b_n\}$ of $\{s : s > p\}$. Consider the countably many open
sets containing $p$ obtained as follows: the intervals $(a_m, b_n)$; the rays
$\{s : s < b_n\}$ if nothing lies below $p$; the rays $\{s : s > a_m\}$ if
nothing lies above $p$; and $X$ itself if both. A neighbourhood of $p$ contains
a basic open set containing $p$: an interval $(a, b)$, a ray, or $X$. For an
interval $(a, b)$ with $a < p < b$, cofinality gives $a_m \ge a$ and
coinitiality gives $b_n \le b$, and then $(a_m, b_n) \subseteq (a, b)$ (or the
corresponding ray, if one side of $p$ is empty). Rays containing $p$ are
handled in the same way, and $X$ contains every set. So these sets form a
countable neighbourhood base at $p$. $\blacksquare$
