---
value: false
status: lean
lean: TopologyByExample.DeletedSequenceOfIntervals.not_countablyParacompactSpace
---
For $n \ge 1$ let $F_n = A \cap [0, \frac{1}{2n}]$. The set $A$ is closed, its complement being
open, and $[0, \frac{1}{2n}]$ is Euclidean closed, hence closed; so each $F_n$ is closed. The sets
$F_n$ decrease, and $\bigcap_n F_n = \emptyset$, since every point of $A$ is positive. We show that
for any open sets $G_n \supseteq F_n$, the point $0$ lies in $\overline{G_n}$ for every $n$. Then
$\bigcap_n \overline{G_n} \ne \emptyset$, and by the theorem on
[decreasing closed sets with empty intersection in a countably paracompact space](../../theorems/countably-paracompact-decreasing-closed-sets.md)
the space is not countably paracompact.

Fix $n$, and let $N$ be a neighbourhood of $0$; it contains $(-\varepsilon, \varepsilon) \setminus A$
for some $\varepsilon > 0$. Choose $m \ge n$ with $\frac{1}{2m} < \varepsilon$. The point
$a = \frac{1}{2m}$ lies in $F_n$, so in $G_n$. Since
[away from $0$ the topology agrees with the Euclidean topology](results/euclidean-away-from-zero.md),
$G_n$ is a Euclidean neighbourhood of $a$, so it contains $(a, a + \eta)$ for some $\eta > 0$. Let
$z$ be a point with $a < z < \min(a + \eta, \frac{1}{2m - 1}, \varepsilon)$. Then $z$ lies in the
gap $(\frac{1}{2m}, \frac{1}{2m-1})$, so $z \notin A$, and $0 < z < \varepsilon$. So
$z \in N \cap G_n$. Hence every neighbourhood of $0$ meets $G_n$, and $0 \in \overline{G_n}$.
$\blacksquare$
