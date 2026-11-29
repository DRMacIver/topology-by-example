---
value: true
status: lean
lean: TopologyByExample.DoubleArrow.instSeparableSpace
---
## Proof

Let $Q = \{(q, 0) : q \in \mathbb{Q},\ 0 < q \le 1\}$, a countable subset of
$D$. We show that every nonempty open set $U \subseteq D$ meets $Q$. Choose
$p \in U$. The set $U$ contains a basic open set containing $p$: $D$, an open
ray, or an open interval.

*Case $p = (x, 0)$, $0 < x \le 1$.* Then $p$ is not the least point, since
$(0, 1) < p$. So there is $l < p$ with $\{s : l < s \le p\} \subseteq U$: take
the lower end of the basic set if it has one, and $l = (0, 1)$ otherwise. Write
$l = (y, j)$; then $y < x$. Choose a rational $q$ with $y < q < x$. Then
$l < (q, 0) < p$, so $(q, 0) \in U \cap Q$.

*Case $p = (x, 1)$, $0 \le x < 1$.* Then $p$ is not the greatest point, since
$p < (1, 0)$. So there is $r > p$ with $\{s : p \le s < r\} \subseteq U$: take
the upper end of the basic set if it has one, and $r = (1, 0)$ otherwise. Write
$r = (y, j)$; then $y > x$, since $r > (x, 1)$. Choose a rational $q$ with
$x < q < y$. Then $p < (q, 0) < r$, so $(q, 0) \in U \cap Q$.

So $Q$ is a countable dense subset of $D$. $\blacksquare$
