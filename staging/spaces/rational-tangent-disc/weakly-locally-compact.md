---
value: false
status: lean
lean: TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
---
We show that $p = (0, 0)$ has no compact neighbourhood in $X$. Suppose that $K$ is one. It contains
a basic neighbourhood $\{p\} \cup D_r(0)$ with $r > 0$. The set $K$ is also compact in the Niemytzki
plane $N$, being the image of a compact set under the inclusion of $X$, which is continuous. The set
$U = \{p\} \cup D_{r/2}(0)$ is open in $N$, so $K \setminus U$ is a closed subset of the compact set
$K$, hence compact in $N$. The inclusion of $N$ into the Euclidean plane is continuous, since
[the topology of $N$ is finer than the Euclidean one](../niemytzki-plane/results/finer-than-euclidean.md),
so $K \setminus U$ is compact, and therefore closed, in the Euclidean plane.

For $0 < t < r/2$ let $b = t^2/r$, so that $0 < b < t$ and $rb = t^2$, and let $q_t = (t, b)$. Then
$q_t \in D_r(0)$, since $t^2 + b^2 < 2t^2 = 2rb$; and $q_t \notin D_{r/2}(0)$, since
$t^2 + b^2 < rb = t^2$ fails. As $q_t \ne p$, the point $q_t$ lies in $K \setminus U$. But
$q_t \to (0, 0)$ in the Euclidean plane as $t \to 0$, so $(0, 0)$ lies in the Euclidean closure of
$K \setminus U$, which is $K \setminus U$ itself; that is, $p \in K \setminus U$, although
$p \in U$. This contradiction shows that $p$ has no compact neighbourhood. $\blacksquare$
