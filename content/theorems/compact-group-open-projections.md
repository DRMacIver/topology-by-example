---
name: 'Open coordinate projections and dyadic compacta'
kind: general
concerns:
  properties: [compact, t2, dyadic, completely-metrizable]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.dyadic_of_open_projections
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space. Suppose continuous maps
$v_i:X\to Y$ into a complete metric space, indexed by $i\in I$, separate
the points of $X$. For each $J\subseteq I$, suppose the map
$x\mapsto(v_j(x))_{j\in J}$ is open onto its image. Then $X$ is
[dyadic](../properties/dyadic.md).

## Proof

Write $D=\{0,1\}^{\mathbb N}$ and $Z=D^I$. We construct continuous
coordinate maps on $Z$ whose joint range is exactly the joint range
of the $v_i$.

*Partial families.* For $J\subseteq I$, consider families of continuous
$f_j:Z\to Y$ for $j\in J$ depending only on $z|_J$. Require the relation
$$
R(z,x)\quad\Longleftrightarrow\quad f_j(z)=v_j(x)\ \text{for all }j\in J
$$
to project onto both $Z$ and $X$. The empty family qualifies. Order the
families by extension. In a chain the maps on earlier coordinates stay
fixed. For each $z$ the corresponding sets of possible $x$ form a nested
family of nonempty closed subsets of $X$. For each $x$ the possible inputs
form such a family in $Z$. Compactness of both spaces therefore gives
both projections for the union. Take a maximal family by Zorn's lemma.

*One more coordinate.* Suppose $i\notin J$. Put
$F(z)=\{v_i(x):R(z,x)\}$. These sets are nonempty and compact. For open
$U\subseteq Y$, let $V$ consist of all points of $X$ agreeing on the
$v_j$, $j\in J$, with some point of $v_i^{-1}(U)$. The open projection
hypothesis makes $V$ open. The inputs for which $F(z)$ misses $U$ are
exactly the projection of $R\cap(Z\times(X\setminus V))$ to $Z$. This
projection is closed by compactness.

The compact metric space $v_i(X)$ is the
[continuous image](compact-metrizable-implies-dyadic.md) of $D$ under
some map $d$. Take $t(z)=d(z_i)$. The inputs for which $t(z)\in F(z)$
also form a closed set, by projecting the closed part of $R$ on which
$v_i(x)=t(z)$. The [selection theorem](compact-group-continuous-selection.md)
gives a continuous choice from $F(z)$ agreeing with $t(z)$ whenever
possible. Before evaluating it, reset every coordinate outside
$J\cup\{i\}$ to a fixed value. This leaves $F$ and $t$ unchanged.

The new choice preserves the existence of a matching $x$ for every
input. Conversely, given $x$, take an old matching input and set its
$i$th coordinate to a preimage of $v_i(x)$ under $d$. This preserves all
the old equalities and forces the new one. Maximality now gives $J=I$.

*The surjection.* The maps $v_i$ separate points, so the final relation
assigns each input a unique $x$ and gives a surjection. It is continuous
because the inverse image of each closed set $C\subseteq X$ is the closed
projection of $R\cap(Z\times C)$. Finally $Z$ is the Cantor cube indexed
by $I\times\mathbb N$. $\blacksquare$
