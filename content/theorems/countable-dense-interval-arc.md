---
name: A closed interval with a countable order-dense subset is an arc
kind: general
status: lean
lean: TopologyByExample.nonempty_homeomorph_Icc_of_countable_dense
concerns:
  properties: [linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$ in which every nonempty subset with an upper
bound has a least upper bound, and every nonempty subset with a lower bound has a greatest lower
bound. Let $a < b$ in $X$, and let $D \subseteq X$ be a countable set such that whenever
$a \le x < y \le b$ some element of $D$ lies strictly between $x$ and $y$. Then the closed interval
$[a, b] = \{x : a \le x \le b\}$, with the subspace topology, is homeomorphic to $[0, 1]$.

## Proof

We construct a bijection $\psi : [0, 1] \to [a, b]$ that preserves the order. Both intervals carry
their order topologies (the subspace topology of an interval of a linearly ordered space is the
order topology of the induced order, since a ray of the interval is the trace of a ray of the
whole space), and an order-preserving bijection maps the open rays of one onto the open rays of the
other, so $\psi$ is then a homeomorphism.

*A dense countable order.* Let $E = D \cap (a, b)$. Applying the hypothesis to $a < b$ shows that
$E$ is nonempty, and applying it to $x < y$, to $a < x$ and to $x < b$ for $x, y \in E$ shows that
between any two elements of $E$ lies a third and that $E$ has no least and no greatest element.
Moreover the hypothesis holds with $E$ in place of $D$, since a point strictly between two points of
$[a, b]$ lies in $(a, b)$. By Cantor's theorem, any two countable, nonempty, densely ordered sets
without least or greatest elements are order-isomorphic; so there is an order-preserving bijection
$g$ from $E$ onto the set of rational numbers in $(0, 1)$. Since the rationals are dense in the
reals, for any reals $0 \le s < t \le 1$ some $d \in E$ satisfies $s < g(d) < t$.

*The map.* For a real number $s$ let
$$\psi(s) = \sup\bigl(\{a\} \cup \{d \in E : g(d) < s\}\bigr).$$
The set is nonempty and bounded above by $b$, so the supremum exists and $a \le \psi(s) \le b$.

*$\psi$ is strictly increasing on $[0, 1]$.* Let $0 \le s < t \le 1$. Choose $d_1, d_2 \in E$ with
$s < g(d_1) < g(d_2) < t$. Every $d \in E$ with $g(d) < s$ has $g(d) < g(d_1)$, hence $d < d_1$;
also $a < d_1$. So $\psi(s) \le d_1 < d_2 \le \psi(t)$.

*$\psi$ maps $[0, 1]$ onto $[a, b]$.* We have $\psi(0) = a$, since $g$ takes positive values. Let
$a < p \le b$, and let $\sigma$ be the supremum of the set $T = \{g(d) : d \in E,\ d < p\}$, which
is nonempty by the hypothesis applied to $a < p$ and contained in $(0, 1)$, so $0 < \sigma \le 1$.
We show $\psi(\sigma) = p$. If $d \in E$ and $g(d) < \sigma$, some element $g(d')$ of $T$ exceeds
$g(d)$, so $d < d' < p$; hence $\psi(\sigma) \le p$. Conversely let $q < p$. By the hypothesis
(applied twice, starting from the larger of $q$ and $a$) there are $d, d' \in E$ with
$q < d < d' < p$. Then $g(d) < g(d') \le \sigma$, so $d \le \psi(\sigma)$ and $q < \psi(\sigma)$.
As this holds for every $q < p$, we get $p \le \psi(\sigma)$.

So $\psi$ restricted to $[0, 1]$ is an order-preserving bijection onto $[a, b]$, and $[a, b]$ is
homeomorphic to $[0, 1]$. $\blacksquare$
