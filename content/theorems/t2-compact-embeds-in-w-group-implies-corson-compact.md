---
name: 'Compact Hausdorff subspaces of topological W-groups'
kind: implication
hypotheses: [t2, compact, embeds-in-w-group]
conclusion: corson-compact
status: lean
lean: TopologyByExample.CorsonGames.group
cross_ids:
  pi-base: [T000476]
---
## Statement

Every compact Hausdorff space embedding in a topological $W$-group is Corson compact.

## Proof

Identify the space $X$ with its image in the group. It is a
[$W$-space](embeds-in-w-group-implies-w-space.md), hence
[Fréchet–Urysohn](w-space-implies-frechet-urysohn.md). We verify the
diagonal neighbourhood condition in the
[retraction argument for proximal spaces](t2-compact-proximal-implies-corson-compact.md).

Fix a winning neighbourhood strategy at the identity. For finite
sequences $a,b$ of the same length let $U$ be the interior of the move
prescribed after the replies $a_j^{-1}b_j$. Put
$$R(a,b)=\{(x,y)\in X^2:x^{-1}y\in U\}.$$
This is an open neighbourhood of the diagonal.

Suppose $x,y\in\overline A$ and $(x,y)$ belongs to every $R(a,b)$
for histories in $A$. If $x\ne y$, take a closed neighbourhood $K$ of
the identity missing $x^{-1}y$. Such a neighbourhood exists by
regularity of the group, since $x$ has a neighbourhood missing $y$.
At each stage choose the next pair from $A^2$ in $R(a,b)$ with
difference outside $K$. This is possible since the conditions define
an open neighbourhood of $(x,y)$. These differences form legal replies,
so they converge to the identity despite missing $K$, a contradiction.
The diagonal condition follows.
$\blacksquare$
