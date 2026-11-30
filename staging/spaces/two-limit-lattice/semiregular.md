---
value: true
status: lean
lean: TopologyByExample.TwoLimitLattice.semiregularSpace
---
We show that every open set $W$ contains, around each of its points, a regular open set, that is,
an open set equal to the interior of its closure. We use one observation: if $R$ is open, $F$ is
closed, $R \subseteq F$ and the interior of $F$ lies in $R$, then $R$ is regular open, since
$R \subseteq \operatorname{int} \overline{R} \subseteq \operatorname{int} F \subseteq R$.

*Lattice points.* A lattice point $x \in W$ gives $\{x\}$, which is open, and closed since the
space is [T₁](t1.md). A clopen set is regular open.

*The column limit.* Let $c \in W$. There is $N$ with $C_m \subseteq W$ for every $m \ge N$, so
$c \in U_{N+1} \subseteq W$. We show that $U_{N+1}$ is regular open, using
$F = U_{N+1} \cup \{r\}$. The set $F$ is closed: its complement consists of lattice points and
contains no limit, so it is open. Its interior lies in $U_{N+1}$: a lattice point of $F$ lies in
$U_{N+1}$, and $r$ is not in the interior of $F$, since an open set containing $r$ contains a whole
row $R_n$, whose point $(0, n)$ is not in $F$ because $0 < N + 1$.

*The row limit.* Exchanging the roles of columns and rows (the map $(m, n) \mapsto (n, m)$,
$c \mapsto r$, $r \mapsto c$ is a homeomorphism of $X$) gives, in the same way, that $V_{N+1}$ is
a regular open set with $r \in V_{N+1} \subseteq W$.

So the regular open sets form a base, and $X$ is [semiregular](../../properties/semiregular.md).
$\blacksquare$
