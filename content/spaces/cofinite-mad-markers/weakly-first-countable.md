---
value: true
status: lean
lean: instance
---
Each positive level of markers will test all injective sequences
in $\mathcal A$ and in $M$. Both sets are infinite of cardinality
at most $\mathfrak c$, and $\mathfrak c^{\aleph_0}=\mathfrak c$.
Thus we can choose families
$$
s_r:\mathbb N\longrightarrow\mathcal A,\qquad
t_r:\mathbb N\longrightarrow M\qquad(r\in\mathbb R)
$$
of injections so that each family contains every injection into
its indicated target. Give $z_{k,r}$ the label $r$ and $z_*$ the
label $0$.

For each $m\in\mathbb N$ start $V_m(x)$ with $\{p,x\}$ and make
the following additions.

* At every row point and every marker add all markers of level
  at least $m$.
* At $y_A$ also add the $d_n$ for $n\in A$ with $n\ge m$.
* At a marker with label $r$ also add $y_{s_r(n)}$ and $t_r(n)$
  for $n\ge m$.

These sets decrease as $m$ increases.

*Open sets contain the required sets.* For $x\in U$ with $U$
open, if $x$ is a row point or marker then the finitely many
omitted markers have bounded levels. Each injected sequence
eventually avoids the finite set of exceptions in its target.
At $y_A$ only finitely many $n\in A$ have $d_n\notin U$.
Thus in every case $V_m(x)\subseteq U$ for some $m$.

*The tests imply openness.* Suppose each $x\in U$ has some
$V_m(x)\subseteq U$. This gives $p\in U$ if $U$ is nonempty,
and $d_n\in U$ for all but finitely many $n\in A$ if $y_A\in U$.
If $U$ contains any row point or marker, it contains an entire
positive level of markers. If infinitely many row points were
omitted, some $s_r$ would take all its values among their
indices. At the marker of that level labelled $r$, every test
would then fail. An injection $t_r$ into omitted markers gives
the same contradiction if infinitely many markers are omitted.
Thus $U$ is open. $\blacksquare$
