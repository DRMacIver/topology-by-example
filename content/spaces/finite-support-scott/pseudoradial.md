---
value: false
status: lean
lean: TopologyByExample.FiniteSupportScott.not_pseudo
---
The finite subsets form a nonclosed set, since every neighbourhood of the
full point $t$ meets them. The other maximal points are isolated. Suppose a
transfinite sequence $(F_i)$ of finite sets converges to $t$. For each real
$r$ choose an index $i(r)$ after which, inclusively, every $F_i$ contains
$r$. This is possible by considering the basic open set $U_{\{r\}}$.

Choose $r$ outside the countable union $\bigcup_{n\in\mathbb N}F_{i(n)}$.
Then $i(r)>i(n)$ for every $n\in\mathbb N$. Consequently $F_{i(r)}$
contains every natural number, contradicting finiteness. The finite subsets
are therefore radially closed. $\blacksquare$
