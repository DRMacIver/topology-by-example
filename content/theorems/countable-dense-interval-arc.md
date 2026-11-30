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

We construct a strictly increasing map $\psi$ of $[0, 1]$ onto $[a, b]$. This suffices. The interval
$[a, b]$ carries the order topology of the induced order, because a ray of $[a, b]$ is the trace of a
ray of $X$ (a ray of $X$ meets $[a, b]$ in a ray of $[a, b]$, in $[a, b]$ itself or in the empty
set). The interval $[0, 1]$ carries the order topology of its order as well. An order-preserving
bijection maps open rays onto open rays, and so is a homeomorphism for the order topologies.

*Step 1: a dense countable order.* Let $E = D \cap (a, b)$. Applying the hypothesis to $a < b$ shows
that $E$ is nonempty. Applying it to $x < y$, to $a < x$ and to $x < b$, for $x, y \in E$, shows that
between two elements of $E$ lies a third, and that $E$ has no least and no greatest element.
Moreover, the hypothesis holds with $E$ in place of $D$, since a point strictly between two points of
$[a, b]$ lies in $(a, b)$. By Cantor's theorem, any two countable nonempty densely ordered sets
without least or greatest element are order-isomorphic, so there is an order-preserving bijection $g$
from $E$ onto the set of rational numbers in $(0, 1)$. As the rationals are dense in $\mathbb{R}$,
for all reals $0 \le s < t \le 1$ some $d \in E$ has $s < g(d) < t$.

*Step 2: the map.* For $s \in [0, 1]$ let
$$\psi(s) = \sup\bigl(\{a\} \cup \{d \in E : g(d) < s\}\bigr).$$
The set is nonempty and bounded above by $b$, so its supremum exists and $a \le \psi(s) \le b$.

*Step 3: $\psi$ is strictly increasing.* Let $0 \le s < t \le 1$ and choose $d_1, d_2 \in E$ with
$s < g(d_1) < g(d_2) < t$. If $g(d) < s$, then $g(d) < g(d_1)$, so $d < d_1$; also $a < d_1$. Hence
$\psi(s) \le d_1 < d_2 \le \psi(t)$.

*Step 4: $\psi$ is onto $[a, b]$.* First, $\psi(0) = a$, since $g$ takes only positive values. Now let
$a < p \le b$. The set $T = \{g(d) : d \in E,\ d < p\}$ is nonempty by the hypothesis applied to
$a < p$, and lies in $(0, 1)$. Let $\sigma = \sup T$, so $0 < \sigma \le 1$. We show that
$\psi(\sigma) = p$.

If $d \in E$ and $g(d) < \sigma$, then some element $g(d')$ of $T$ exceeds $g(d)$, so
$d < d' < p$. Hence $\psi(\sigma) \le p$. Conversely, let $q < p$. Applying the hypothesis twice,
starting from the larger of $q$ and $a$, gives $d, d' \in E$ with $q < d < d' < p$. Then
$g(d) < g(d') \le \sigma$, so $d \le \psi(\sigma)$ and $q < \psi(\sigma)$. As this holds for every
$q < p$, we get $p \le \psi(\sigma)$.

So $\psi$ is an order-preserving bijection of $[0, 1]$ onto $[a, b]$, and $[a, b]$ is homeomorphic to
$[0, 1]$. $\blacksquare$
