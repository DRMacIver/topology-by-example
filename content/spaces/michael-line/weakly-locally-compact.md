---
value: false
status: lean
lean: TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
---
We show that the rational point $0$ has no compact neighbourhood. Suppose that
$K$ is a compact neighbourhood of $0$. Then
$(-\varepsilon, \varepsilon) \subseteq K$ for some $\varepsilon > 0$. Choose an
irrational $a$ with $0 < a < \varepsilon/2$ and a natural number $m$ with
$1/(m + 1) < \varepsilon/2$, and put
$$c_n = a + \frac{1}{n + m + 1}, \qquad n \in \mathbb{N}.$$
Each $c_n$ is irrational, as the sum of an irrational and a rational number, and
$0 < c_n < \varepsilon$; the $c_n$ are distinct and converge to $a$ in the
Euclidean topology.

The set $C = \{a\} \cup \{c_n : n \in \mathbb{N}\}$ is
therefore closed in the Euclidean topology (it contains the limit of its only
convergent sequence of distinct points), hence closed in $M$, and
$C \subseteq (-\varepsilon, \varepsilon) \subseteq K$. A closed subset of a
compact set is compact, so $C$ is compact. But every point of $C$ is irrational,
hence isolated, so the singletons $\{y\}$, $y \in C$, form an open cover of $C$
with no finite subcover, since $C$ is infinite. This contradiction shows that
$0$ has no compact neighbourhood. $\blacksquare$
