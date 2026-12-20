---
name: Compact sets have countable projections
order: 3
status: lean
lean: TopologyByExample.Escaping.Base.countable_projection
---
## Statement

Every compact subset of $X$ projects onto a countable subset of $I$.

## Proof

Let $K$ be compact in $X$. For each rational $q$ write
$$
P_q=\{i\in I:(i,t)\in K\text{ for some }t\ge q\}.
$$
The part of $K$ at heights at least $q$ is closed in $K$ and thus
compact. Its projection $P_q$ is compact in $Y'$, hence
[closed in $Y$](cocompact.md). Here $Y$ is locally compact since it
is Hausdorff and has compact open neighbourhoods at all points.

Suppose that $P_0$, the projection of $K$, is uncountable. The union
of the countable $P_q$ is countable, so it is bounded in $\omega_1$.
Fix any $h\in(0,1)$. Apply the [simultaneous closure property](auxiliary-space.md)
to the uncountable $P_q$, repeating sets if necessary. Beyond the
bound we obtain an $i$ with $d(i)=h$ belonging to every uncountable
$P_q$. In particular $i\in P_0$.

The part of $K$ over $i$ is compact since singletons are closed in
$Y'$. Its heights have a maximum $s$. Indeed, without a maximum
the lower rays ending at those heights would cover them with no
finite subcover. For every rational $q$ we have
$$
q\le s\quad\Longleftrightarrow\quad i\in P_q
\quad\Longleftrightarrow\quad P_q\text{ is uncountable}.
$$
Thus the maximum is determined by $K$ alone, independently of $h$.
Repeating the argument with $h=s$ gives a fibre attaining its forbidden
height, a contradiction. $\blacksquare$
