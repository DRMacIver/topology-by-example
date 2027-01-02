---
name: 'Realising local $\alpha$-properties at one point of a noncoherent sober $B$-space'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, b-space, scott, t0, compact, coherent, has-focal-point, d-space, well-filtered, sober]
status: lean
lean: TopologyByExample.Alpha.ScottLadder.local_model
---
## Statement

Let $x$ be a point of a space $X$ with a neighbourhood base
$(V_i)_{i<\omega_1}$ at $x$, allowing repetitions.
For each [countable ordinal](../glossary/ordinal-and-cofinality.md) $i$
choose an injection $e_i:i\to\mathbb N$. Write
$$
 E_m(F)=F\cup\bigcup_{i\in F}\{j<i:e_i(j)<m\}.
$$

A *stage* is a pair $(F,n)$ with $F\subseteq\omega_1$ finite and
$n\in\mathbb N$, requiring $F=\emptyset$ when $n=0$.
Order the stages by
$$
 (F,n)<(G,m)\quad\Longleftrightarrow\quad n<m
 \text{ and } E_m(F)\subseteq G.
$$
Take all ideals of stages, meaning nonempty
[directed](../glossary/dcpo.md) lower sets, and add one point $a_y$
for each $y\in X$. Give the resulting space $Y$ the base consisting
of all $\{a_y\}$ and the sets
$$
 C_{(F,n)}=\{I:(F,n)\in I\}\cup
      \{a_y:y\in\bigcap_{i\in F}V_i\}.
$$

Then $Y$ is a [compact](../properties/compact.md)
[T₀](../properties/t0.md) [$B$-space](../properties/b-space.md)
with a [focal point](../properties/has-focal-point.md) and the
[Scott topology](../properties/scott.md).
It is a [$d$-space](../properties/d-space.md),
[well-filtered](../properties/well-filtered.md) and
[sober](../properties/sober.md). It fails
[coherence](../properties/coherent.md).
The principal ideals of $(\emptyset,1)$ and $(\{0\},1)$ have
no least upper bound in the
[specialisation order](../glossary/specialisation-preorder.md).

Every point other than the ideal of all stages has a countable
neighbourhood base.
For each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md), $Y$ has the property if and
only if the corresponding selection condition holds at $x$.

## Proof

*The order and topology.* The sets $E_m(F)$ are finite and grow
with $F$. This gives transitivity of the order. Any two stages have
a common extension. Take a higher level $m$ and expand the union of
their finite sets by $E_m$. Thus the set $P$ of all stages is an ideal.

For stages $b\le c$ we have $C_c\subseteq C_b$. At any ideal in
$C_b\cap C_c$, directedness supplies a stage of the ideal giving
a smaller basic neighbourhood. The other points are isolated.
The order on ideals is inclusion, each $a_y$ is maximal, and
$I\le a_y$ exactly when $a_y\in C_b$ for all $b\in I$.
This proves T₀. Each $C_b$ is the principal upper set of
$\downarrow b$, giving the $B$-space property. The principal ideal
of $(\emptyset,0)$ is focal and
[implies compactness](has-focal-point-implies-compact.md).

A directed set meeting the isolated points has a maximum.
A directed family of ideals has its union as supremum, even taking
the points $a_y$ into account. Any cone containing this union already
contains a member of the family. This proves the $d$-space property.
Since [every $B$-space is a $C$-space](b-space-implies-c-space.md),
we have the [Scott topology](c-space-d-space-implies-scott.md) and
[sobriety](c-space-d-space-implies-sober.md), hence
[well-filteredness](sober-implies-well-filtered.md).

*Missing joins.* Consider
$C_{(\emptyset,1)}\cap C_{(\{0\},1)}$.
It contains the distinct principal ideals of
$b_i=(\{0,i\},2)$ for $i<\omega_1$.
Each is minimal there. Indeed, any smaller ideal in the intersection
contains a stage above both level-one stages and below $b_i$.
Its level must be at least two, so this stage is $b_i$ itself.
Consequently there is no least upper bound of the two given points.
Each cone is compact since it has a least point. Their intersection
is open and cannot be compact. Every basic open set contained in the
intersection has a least point, so covers at most one of its minimal
points. Thus coherence fails.

*The proper ideals.* For each ideal $I$ put
$D_I=\bigcup_{(F,n)\in I}F$. Any finite subset of $D_I$ occurs
together in one stage in $I$. If $D_I$ is uncountable, every stage
in $I$ has a strict extension there, by adding a label outside its
finite set using directedness. Hence each stage has extensions of
arbitrarily high level. By the rule for $E_m$, the occurrence of $i$
then forces the occurrence of every $j<i$. Thus $D_I=\omega_1$.

Given any stage $(F,n)$, take a stage in $I$ containing $F$,
then extend it to a level $m>n$ in $I$. Its finite set contains
$E_m(F)$, so $(F,n)\in I$. This proves $I=P$.
Every proper ideal therefore has countably many labels and only
countably many stages, giving countable character.

*Selection.* On deleting the proper ideals only $P$ can be nonisolated.
A set there converges to $P$ exactly when its inverse image under
$y\mapsto a_y$ converges to $x$. Each $C_{(\{i\},1)}$ tests $V_i$,
and an arbitrary cone tests just finitely many of these neighbourhoods.
The [injection criterion](alpha-injection-test.md) identifies the five
local conditions. They are necessary since the properties are
[hereditary](alpha-properties-hereditary.md).

For sufficiency, a countable set converging to $P$ in $Y$ has only
finitely many proper ideals. Their sets $D_I$ have countable union.
For $i$ outside the union, $C_{(\{i\},1)}$ misses them all.
Thus [selection in the smaller subspace suffices](alpha-local-on-converging-sets.md)
at $P$. At the remaining points use the
[countable base argument](first-countable-implies-alpha-1.md),
which gives a converging set almost containing every row.
$\blacksquare$

See also the [spectral construction](alpha-spectral-model.md) for
a way to retain coherence and sobriety simultaneously when starting
from a compact space with a suitable family of clopen sets.
