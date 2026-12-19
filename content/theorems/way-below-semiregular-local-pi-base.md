---
name: Finding a countable local $\pi$-base by a decreasing sequence of sets
kind: general
concerns:
  properties: [semiregular, countable-tightness, core-compact, countable-pi-character]
status: lean
lean: TopologyByExample.CountablePiCharacter.exists_of_wayBelow
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md) and of
[countable tightness](../properties/countable-tightness.md). For arbitrary
subsets of $X$ write $V\ll U$ if $V\subseteq U$ and each open cover of
$U$ has a finite subfamily covering $V$.

Suppose $V_0\ll O$ and $V_{m+1}\ll V_m$ for all $m\in\mathbb N$, with
each $V_m$ somewhere dense. Then some point of $O$ has a
[countable local $\pi$-base](../properties/countable-pi-character.md).

## Proof

Suppose no point of $O$ has such a base. We shall construct finite covers
of $V_0$ by regular open sets, one cover for each $\alpha<\omega_1$.
Put $W_m=\operatorname{int}\overline{V_m}$. The requirement is that

$$W_m\setminus\bigcup_{U\in D}\overline U$$

remain nonempty for every $m$ and every finite selection $D$ of at
most one member from each cover.

At stage $\alpha$ the earlier covers give only countably many such
nonempty open sets. For each $x\in O$ there is a neighbourhood of $x$
containing none of them as a subset. Shrink it to a regular open
neighbourhood $U_x$. No one of the displayed open sets lies in
$\overline{U_x}$, since it would then lie in $U_x$. Take finitely many
of these neighbourhoods covering $V_0$, using $V_0\ll O$. This
preserves the requirement. Write the cover as
$(U_{\alpha,i})_{i<n_\alpha}$.

For a closed set $Z$, consider the condition that $Z\cap V_m$ meets
the complement of $\bigcup D$ for every $m$ and every selection $D$
as above. It holds for $Z=X$, since the displayed open set meets $V_m$.
We construct closed sets $Z_j$ satisfying this condition, starting with
$Z_0=X$. At step $j$, put

$$Z_{j+1}=\bigcup_{\gamma<\omega_1}
\left(Z_j\setminus\bigcup_{\substack{\alpha>\gamma\\j<n_\alpha}}
U_{\alpha,j}\right).$$

This increasing union of closed sets is closed. Indeed any point of its
closure already lies in the closure of a countable subset, and such a
subset lies in one term of the union.

To verify the condition, fix $m,D$ and choose $\gamma$ above all stages
used by $D$. In addition to the sets in $D$, select $U_{\alpha,j}$ at
every later stage where it occurs. No finite subfamily of the resulting
collection covers $Z_j\cap V_{m+1}$. Consequently the whole collection
cannot cover $Z_j\cap V_m$, since adjoining $X\setminus Z_j$ would
give an open cover of $V_m$ and $V_{m+1}\ll V_m$. A point it misses
in $Z_j\cap V_m$ witnesses the condition for $Z_{j+1}$.

Finally choose $x_j\in Z_j\cap V_0$ for every $j$. Beyond some stage
$x_j$ misses the first $j$ members of each cover, or the entire cover
if it has fewer members. Since $\omega_1$ has uncountable cofinality,
there is a single stage $\alpha$ beyond all these bounds. Taking
$j=n_\alpha$ gives a point of $V_0$ missed by its cover.
$\blacksquare$
