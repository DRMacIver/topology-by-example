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
$a \in A$), and the set $\{s : s > p\}$ has a countable coinitial subset (a countable
$B \subseteq \{s : s > p\}$ such that every $b > p$ satisfies $c \le b$ for some
$c \in B$). Then $X$ is first countable.

## Proof

Fix $p \in X$, a countable cofinal subset $\{a_m\}$ of $\{s : s < p\}$ and a
countable coinitial subset $\{b_n\}$ of $\{s : s > p\}$. Let $\mathcal{N}$ be the
following countable family of open sets containing $p$:

- the intervals $(a_m, b_n)$, if something lies below $p$ and something lies
  above $p$;
- the rays $\{s : s < b_n\}$, if nothing lies below $p$ and something lies above
  $p$;
- the rays $\{s : s > a_m\}$, if something lies below $p$ and nothing lies above
  $p$;
- $X$ itself, if nothing lies below $p$ and nothing lies above $p$.

We show that every neighbourhood of $p$ contains a member of $\mathcal{N}$. Such
a neighbourhood contains a basic open set containing $p$: an interval $(a, b)$, a
ray, or $X$. There are four cases.

- *Something lies below $p$ and something lies above $p$.* The basic set is
  $X$, a ray or an interval, so it contains an interval $(a, b)$ with
  $a < p < b$: use the bounds of the basic set where they occur, and otherwise
  any element below $p$ for $a$, or any element above $p$ for $b$. By
  cofinality $a \le a_m$ for some $m$, and by coinitiality $b_n \le b$ for some
  $n$, so $(a_m, b_n) \subseteq (a, b)$.
- *Nothing lies below $p$, and something lies above $p$.* The basic set is $X$
  or a ray $\{s : s < b\}$ with $b > p$; in the first case take any $b > p$. By
  coinitiality $b_n \le b$ for some $n$,
  and $\{s : s < b_n\} \subseteq \{s : s < b\}$.
- *Something lies below $p$, and nothing lies above $p$.* The basic set is $X$ or
  a ray $\{s : s > a\}$ with $a < p$; in the first case take any $a < p$. By
  cofinality $a \le a_m$ for some $m$, and
  $\{s : s > a_m\} \subseteq \{s : s > a\}$.
- *Nothing lies below or above $p$.* Then $X$ itself is in $\mathcal{N}$.

Hence $\mathcal{N}$ is a countable neighbourhood base at $p$. $\blacksquare$
