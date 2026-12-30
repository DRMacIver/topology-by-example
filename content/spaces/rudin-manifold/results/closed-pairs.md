---
name: A fixed depth pair detects every neighbourhood of the diagonal
status: lean
lean: TopologyByExample.RudinDiagonal.Original.countable_pairs
order: 3
---
## Statement

Let $M$ be [Rudin's manifold](../index.md). For every closed
$F\subseteq M^2$ missing the diagonal, only countably many $x\in J$
satisfy
$$
\big((x,-2/5),(x,-9/20)\big)\in F.
$$

## Proof

Write $A(s,t)=\{x:((x,-s),(x,-t))\in F\}$ and let $e_v$ be the
piecewise linear change of parameter carrying $1/2$ to $v$.

*Inverting a change of parameter.* For closed $K\subseteq J$, suppose
$S=A(e_v(s),e_v(t))\cap K$ is uncountable. Fix a countable dense
sequence in $S$ in the ordinary topology. For each $x\in S$ prepend
$x$ to this sequence to form $(u_n)$. Use the sequence $(u_n,-v)$ on
both sides of a lower requirement. Its trace contains $S$.

At the selected abscissae $z_j$ the chart at the assigned centre $a$
satisfies $f_a(z_j,y)=(z_j,-e_v(y))$ for every $y\in J$. Hence
$(f_a(z_j,s),f_a(z_j,t))$ lies in $F$. As $z_j\to a$, closedness
gives $a\in A(s,t)$, and $a\in K$ since $K$ is closed. The initial
terms distinguish the requirements, which have distinct centres.
Thus $A(s,t)\cap K$ is uncountable.

*Two changes with a common fixed depth.* Put $s=2/5$ and
$t_n=s+(4/9)^n/20$. On $[s,t_0]$ the composite
$e_{1/4}\circ e_{3/4}$ is $y\mapsto 9y/4-1/2$. It fixes $s$ and
sends $t_{n+1}$ to $t_n$. Write $A_n=A(s,t_n)$. Applying the
preceding argument twice shows that if $A_n\cap K$ is uncountable
then $A_{n+1}\cap K$ is uncountable.

Suppose $A_0$ is uncountable. Then $T=\bigcap_n\overline{A_n}$ is
uncountable. Indeed $J\setminus\overline{A_n}$ is a countable union of
closed sets, each meeting $A_0$ countably by the preceding implication
iterated $n$ times. Thus $A_0\setminus T$ is countable.

*Forcing a diagonal point.* Choose $u_n\in A_n$ so that the closure
of $\{u_n:n\in\mathbb N\}$ contains $T$. To do so, enumerate a countable
base of $J$ and whenever its $n$th member meets $T$, take $u_n$ in
that member. Apply a lower requirement using the sequence
$(u_n,-1/2)$ twice. At its selected abscissae $z_j=u_{k_j}$ the
change of parameter is the identity. The indices $k_j$ are distinct
since the $z_j$ are strictly increasing. Consequently $t_{k_j}\to s$.
At the new centre $a$, the pairs
$$
(f_a(z_j,s),f_a(z_j,t_{k_j}))\in F
$$
converge to $(f_a(a,s),f_a(a,s))$, contradicting the choice of $F$. $\blacksquare$
