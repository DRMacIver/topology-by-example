---
value: true
status: lean
lean: TopologyByExample.Escaping.Base.kOne
lean_proof: TopologyByExample.Escaping.Base.kOne (TopologyByExample.Escaping.auxiliary required_pos_diamond)
---
Suppose $A\subseteq X$ has open intersection with every compact
subspace, relative to that subspace. We prove that $A$ is open.

Within a single fibre, the segment of allowed heights up to and
including any allowed height is compact. Any open set containing
its top contains the whole segment. Testing $A$ on these segments
shows that it is downward closed in each fibre. Also, for every
$(i,h)\in A$ we have $(i,s)\in A$ for some $s>h$. Indeed, take a
segment ending strictly above $h$. Every relative neighbourhood of
$(i,h)$ in it contains a higher point.

Fix such $(i,h)$ and $(i,s)$ and take $h<t<s$. Put
$$
F=\{j\in I:(j,u)\notin A\text{ for all }u>t\}.
$$
We claim $F$ is closed in $Y$. Given $j\notin F$, choose $(j,u)\in A$
with $u>t$. Choose $v$ between $t$ and $u$ avoiding the countably
many heights forbidden over $D_j$. Then $D_j\times\{v\}$ is a
compact subset of $X$ since $D_j$ is closed in $Y$ and thus
[compact in $Y'$](results/cocompact.md). The trace of $A$ on this
section is relatively open and contains $(j,v)$. Since $Y$ is finer
than $Y'$ and $D_j$ is open in $Y$, the projection of this trace is
a $Y$-open neighbourhood of $j$ disjoint from $F$.

For each $a\in I$ the set $B=E_a\cap F$ is closed in $Y$ and
countable. Choose $t<v<s$ avoiding the forbidden heights over $B$.
The set
$$
\{(i,s)\}\cup (B\times\{v\})
$$
is again compact in $X$. Its intersection with $A$ is just
$\{(i,s)\}$. A basic neighbourhood witnessing relative openness
therefore has a compact exceptional set $C$ in $Y$ containing $B$,
since $v<s$. Finitely many $D_j$ cover $C$ and each meets $E_a$
only finitely. Hence $E_a\cap F$ is finite.

By the [first two properties of the auxiliary space](results/auxiliary-space.md),
$F$ is countable and covered by finitely many $G_a$. As $F$ meets
each $E_a$ only finitely, it is a closed subset of a union of
finitely many $D_a$ and finitely many points. Thus $F$ is compact
in $Y$. Now $((I\setminus F)\times(0,t))\cap X$ is an open
neighbourhood of $(i,h)$ contained in $A$ by downward closure.
$\blacksquare$
