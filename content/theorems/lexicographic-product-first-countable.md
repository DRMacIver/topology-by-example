---
name: A lexicographic product of densely ordered first countable linear orders, the second with least and greatest elements, is first countable
kind: general
status: lean
lean: TopologyByExample.ProdLex.firstCountableTopology
concerns:
  properties: [first-countable, linearly-orderable]
---
## Statement

Let $A$ and $B$ be linear orders, each densely ordered (between any two elements
there is a third) and first countable in its order topology, and suppose that $B$
has a least element $\bot$ and a greatest element $\top$. Order $A \times B$
lexicographically: $(a, b) < (c, d)$ if $a < c$, or $a = c$ and $b < d$. Then
$A \times B$, with the order topology of this order, is first countable.

## Proof

We verify the hypotheses of the
[criterion for first countability of linearly ordered spaces](first-countable-linear-order-criterion.md):
for every $p \in A \times B$, the set $\{s : s < p\}$ has a countable cofinal
subset and the set $\{s : s > p\}$ has a countable coinitial subset.

*Claim 1: in a densely ordered linear order $Y$ that is first countable in its
order topology, every set $\{s : s < y\}$ has a countable cofinal subset.* If
nothing lies below $y$, the empty set will do. Otherwise let $N_1, N_2, \dots$ be
a countable neighbourhood base at $y$, and fix some $y_0 < y$. Each $N_k$
contains a basic open set containing $y$: an interval $(d, e)$ with
$d < y < e$, a ray $\{s : s < e\}$ with $y < e$, a ray $\{s : s > d\}$ with
$d < y$, or $Y$. Let $d_k$ be the larger of $d$ and $y_0$, or $y_0$ if the basic
set has no lower bound $d$. Then $d_k < y$, and every $s$ with $d_k < s \le y$ lies
in $N_k$. Since the order is dense, we can choose $c_k$ with $d_k < c_k < y$, so
$c_k \in N_k$ and $c_k < y$. The set $\{c_k\}$ is countable and lies below $y$.
It is cofinal: if $b < y$, the ray $\{s : s > b\}$ is an open set containing $y$,
so it contains some $N_k$, and then $b < c_k$.

Reversing the order of $Y$ gives a densely ordered linear order with the same
order topology, in which $\{s : s > y\}$ becomes $\{s : s < y\}$ and coinitial
subsets become cofinal ones. So Claim 1 applied to the reversed order gives:
*every set $\{s : s > y\}$ has a countable coinitial subset.*

*Claim 2: every set $\{s : s < p\}$ in $A \times B$ has a countable cofinal
subset.* Write $p = (x, t)$.

- *Something lies below $t$ in $B$.* By Claim 1, $\{u : u < t\}$ has a countable
  cofinal subset $S$; it is nonempty, since something lies below $t$. Let
  $R = \{(x, u) : u \in S\}$, a countable set of points below $p$. Let $q < p$.
  If $q = (y, v)$ with $y < x$, then $q < (x, u)$ for any $u \in S$. If
  $q = (x, v)$ with $v < t$, then $v \le u$ for some $u \in S$, and
  $q \le (x, u)$.
- *Nothing lies below $t$, so $t = \bot$.* By Claim 1, $\{y : y < x\}$ has a
  countable cofinal subset $S$ in $A$. Let $R = \{(y, \top) : y \in S\}$, a
  countable set of points below $p$, since $y < x$. Let $q = (y, v) < p$. Since
  $v < \bot$ is impossible, $y < x$, so $y \le z$ for some $z \in S$. Then
  $q \le (z, \top)$: if $y < z$ this is clear, and if $y = z$ it holds because
  $v \le \top$.

In both cases $R$ is a countable cofinal subset of $\{s : s < p\}$.

*Claim 3: every set $\{s : s > p\}$ has a countable coinitial subset.* Reverse
the orders of $A$ and $B$. The reversed orders again satisfy the hypotheses of the
theorem, with the least and greatest elements of $B$ exchanged, and their
lexicographic product is $A \times B$ with the reversed lexicographic order, which
has the same order topology. Claim 2 for the reversed orders is Claim 3.

By Claims 2 and 3 and the criterion, $A \times B$ is first countable.
$\blacksquare$
