---
value: true
status: lean
lean: instance
---
Each positive level will test every injective sequence in $\mathcal A$.
Since $\mathcal A$ is an infinite family of subsets of $\mathbb N$
and $\mathfrak c^{\aleph_0}=\mathfrak c$, we can choose injections
$s_r:\mathbb N\to\mathcal A$ for $r\in\mathbb R$ so that every such
injection occurs. Give $z_{k,r}$ the label $r$ and $z_*$ the label $0$.

For each $m\in\mathbb N$ start $V_m(x)$ with $\{p,x\}$ and make
the following additions.

* At $y_A$ add the $d_n$ for $n\in A$ with $n\ge m$.
* At a marker of label $r$ add all markers of strictly greater
  level and the points $y_{s_r(n)}$ for $n\ge m$.

These sets decrease as $m$ increases.

*Open sets contain the required sets.* If $y_A$ belongs to an open
set $U$, only finitely many $n\in A$ have $d_n\notin U$. At a marker
in $U$ all higher levels are present and $s_r$ eventually avoids the
finite set of indices of omitted row points. Thus each $x\in U$ has
some $V_m(x)\subseteq U$.

*The tests imply openness.* Suppose each $x\in U$ has some
$V_m(x)\subseteq U$. This gives every condition for openness except
possibly the requirement on row points when $U$ contains a marker.
In that case $U$ contains a whole positive level of markers. If
infinitely many row points were omitted, some $s_r$ would take
all its values among their indices. At the marker of that level
labelled $r$, every test would then fail. Thus $U$ is open.
$\blacksquare$
