---
name: 'Realising all five local $\alpha$-properties in a compact coherent space with the Scott topology'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, b-space, scott, t0, compact, coherent, has-focal-point, d-space, well-filtered, sober]
status: lean
lean: TopologyByExample.Alpha.ScottModel.local_model
---
## Statement

Fix a point $x$ of a space $X$. Let $\mathcal N(x)$ be the family of
neighbourhoods of $x$ and let
$J=\mathcal N(x)\times\mathcal P(\mathbb N)$. Write $U_j$ for the first
coordinate of $j\in J$.

Form a space $Y$ with a point $p$, a point $s_F$ for each finite
$F\subseteq J$, a point $a_y$ for each $y\in X$ and a point $b_j$
for each $j\in J$, all distinct. Call the $s_F$ the *stages*.
Assign each point a *support* in $J$ by
$$
S(p)=J,\qquad S(s_F)=F,\qquad
S(a_y)=\{j:y\in U_j\},\qquad S(b_j)=J\setminus\{j\}.
$$
Use as a base the singletons of all $a_y$ and $b_j$ and the sets
$$
C_F=\{q\in Y:F\subseteq S(q)\}
\quad(F\subseteq J\text{ finite}).
$$

Then $Y$ is a [compact](../properties/compact.md)
[coherent](../properties/coherent.md)
[T₀](../properties/t0.md) [$B$-space](../properties/b-space.md)
with a [focal point](../properties/has-focal-point.md) and the
[Scott topology](../properties/scott.md). In its
[specialisation order](../glossary/specialisation-preorder.md)
any two points with an upper bound have a least upper bound.
The space is neither a [$d$-space](../properties/d-space.md)
nor [well-filtered](../properties/well-filtered.md)
nor [sober](../properties/sober.md).

For each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md), $Y$ has the property if and only
if the selection condition holds at $x$ in $X$.

## Proof

*The base and order.* We have $C_\emptyset=Y$ and
$C_F\cap C_G=C_{F\cup G}$, so the specified sets form a base.
The smallest neighbourhood of $s_F$ is $C_F$, giving
$\uparrow s_F=C_F$. Thus $s_\emptyset$ is focal, so
$Y$ is [compact](has-focal-point-implies-compact.md).
The other basic opens are singletons, also principal upper sets.
This proves the $B$-space property.

The points $a_y$ and $b_j$ are isolated and maximal.
A point is above $p$ precisely when it has full support.
Distinct stages are separated in at least one direction by a set
$C_{\{j\}}$, as are a stage and $p$ since $J$ is infinite.
Together with the open singletons this proves the T₀ axiom.

*The Scott topology.* The set of all stages is
[directed](../glossary/dcpo.md) with supremum $p$.
A Scott-open set containing $p$ must therefore contain a stage $s_F$,
hence $C_F$ by upward closure. Upward closure also gives a basic
neighbourhood at every other point of the set.

Conversely, suppose a directed set $D$ has supremum $t$ in an open set.
If $D$ contains a maximal point then that point equals $t$.
Otherwise $D$ consists of stages and possibly $p$, so $t\le p$.
If $j\in S(t)$, some member of $D$ has $j$ in its support.
Indeed, if all members lacked $j$ then $b_j$ would bound $D$ and
$t\le b_j$, which is impossible.
Choose $C_F$ containing $t$ inside the given open set.
Directedness gives a single point of $D$ whose support contains $F$,
as required.

*Binary joins and coherence.* Consider two limits of a proper
[filter](../glossary/filter-and-ultrafilter.md) on $Y$.
If one limit is isolated, its singleton belongs to the filter, so
every neighbourhood of the other limit contains that point.
It is therefore the least upper bound of the two.
Among $p$ and the stages, $p$ is greatest.
For two stages the join $s_{F\cup G}$ is again a limit because
$C_{F\cup G}=C_F\cap C_G$ belongs to the filter.
In particular the family of limits of each ultrafilter is directed,
which [gives coherence](coherent-directed-ultrafilter-limits.md).
Applying the same argument to the principal filter of a common upper
bound gives the asserted binary joins.

*Failure of directed completeness.* Fix $j\in J$ and take the directed
set of all $s_F$ with $j\notin F$.
Both $p$ and $b_j$ are upper bounds. A least upper bound would be below
both and hence a stage, but its finite support would have to contain
$J\setminus\{j\}$. This rules out the $d$-space property,
[well-filteredness](well-filtered-t0-implies-d-space.md) and
[sobriety](sober-implies-well-filtered.md).

*The selection conditions.* In the subspace $H$ obtained by deleting
the stages, the only possible nonisolated point is $p$. Let
$f:X\to H$ send $y$ to $a_y$. For each $A\subseteq H$,
every neighbourhood of $p$ misses only finitely many members of $A$
if and only if every neighbourhood of $x$ misses only finitely many
members of $f^{-1}(A)$. Indeed, $C_{\{j\}}$ checks $U_j$ on the
points $a_y$ and misses just $b_j$ among the $b_i$.
Every neighbourhood of $x$ occurs as $U_j$, and a finite intersection
of these tests still misses only finitely many members of $A$.
The [injection criterion](alpha-injection-test.md) now identifies
all five local conditions at $p$ in $H$ with those at $x$ in $X$.

*From $X$ to $Y$.* Suppose one of the conditions holds at $x$.
It holds throughout $H$, since at isolated points there are no
countably infinite converging sets. Any countable set converging
to $p$ in $Y$ contains only finitely many stages. Indeed, their
supports have countable union, and $J$ is uncountable.
For a $j$ outside that union the neighbourhood $C_{\{j\}}$ misses
all the stages of the set. Thus [selection in $H$ suffices](alpha-local-on-converging-sets.md)
at $p$ in $Y$. Every other point has a smallest neighbourhood.
Intersecting each input set with that neighbourhood and taking the
union gives a converging set containing all but finitely many points
of every input set.

*From $Y$ to $X$.* Each property
[passes to the subspace $H$](alpha-properties-hereditary.md),
so the identified local condition holds at $x$. $\blacksquare$
