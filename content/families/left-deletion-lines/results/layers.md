---
name: 'Covers requiring arbitrarily large intersections'
order: 17
status: lean
lean: TopologyByExample.LeftDeletion.Line.full_order
---
## Statement

Suppose every small set has empty ordinary interior. For each
$m\ge1$ there is an open cover $U_1,\ldots,U_m$ of the left deletion
line such that whenever open sets $V_i\subseteq U_i$ cover the
line, $\bigcap_{i=1}^m V_i$ is nonempty.

## Proof

First consider sets $A$ for which every real $x$ has a gap on its
right, meaning that $(x,b)$ misses $A$ for some $b>x$. The ordinary
closure of $A$ has the same property. It is countable, since the
points of the closure can be assigned pairwise disjoint open
intervals immediately to their right. Thus $A$ is closed in the
deletion line. At $x\notin A$ choose such a gap and delete
$\overline A\cap(-\infty,x)$ from $(-\infty,b)$.

Starting with $W_1=\{0\}$, build pairwise disjoint sets $W_i$ whose
union has this gap property, with $W_i\subseteq\overline{W_{i+1}}$
in the ordinary topology. If $A$ is the union so far, take positive
$\varepsilon_n\to0$ outside the countable difference set $A-A$
and use $\bigcup_n(A-\varepsilon_n)$ as the next set. For a gap
$(x,b)$ of $A$, all sufficiently late translates miss
$(x,(x+b)/2)$. The finitely many earlier translates have gaps at
$x$ too, so the enlarged union has the required property.

Take $U_i$ to be the complement of the union of the $W_j$ for
$j\ne i$. Then $W_i\subseteq V_i$. With interiors and closures
in the ordinary topology put
$$
O_i=\operatorname{int}\overline{\operatorname{int} V_i}.
$$
These open sets contain their respective $W_i$. In fact, near each
point of $V_i$ there is an ordinary open interval in which $V_i$
contains the complement of a closed set of empty interior, by the
hypothesis on deletions. The intersection of the first $i$ sets
$O_j$ meets $W_i$ by induction. Being open, it also meets $W_{i+1}$
when $i<m$. Hence $\bigcap_i O_i$ is a nonempty open set on which
each $\operatorname{int} V_i$ is dense. Their finite intersection
is nonempty. $\blacksquare$
