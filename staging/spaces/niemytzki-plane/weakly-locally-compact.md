---
value: false
status: lean
lean: TopologyByExample.Niemytzki.not_weaklyLocallyCompactSpace
references:
  - {source: willard, locator: "Exercise 18A.2"}
---
We show that $p = (0, 0)$ has no compact neighbourhood. Suppose that $K$ is one. It contains a
basic neighbourhood $\{p\} \cup D_r(0)$ with $r > 0$. The set $U = \{p\} \cup D_{r/2}(0)$ is open,
so $K \setminus U$ is a closed subset of the compact set $K$, and hence compact. The inclusion of
$N$ into the Euclidean plane is continuous, since
[the topology of $N$ is finer than the Euclidean one](results/finer-than-euclidean.md), so
$K \setminus U$ is compact in the Euclidean plane, and therefore closed there.

For $0 < t < r$ let $q_t = (t, t^2/r)$, and put $b = t^2/r$, so that $0 < b < t$ and $rb = t^2$.
Then $q_t \in D_r(0)$, since $t^2 + b^2 < 2t^2 = 2rb$; and $q_t \notin D_{r/2}(0)$, since
$t^2 + b^2 < rb = t^2$ fails. As $q_t \ne p$, the point $q_t$ lies in $K \setminus U$. But
$q_t \to (0, 0)$ in the Euclidean plane as $t \to 0$, so $(0, 0)$ lies in the Euclidean closure of
$K \setminus U$, which is $K \setminus U$ itself; that is, $p \in K \setminus U$, although
$p \in U$. This contradiction shows that $p$ has no compact neighbourhood. $\blacksquare$
