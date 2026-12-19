---
name: The compact-open group property passes to the second factor when the first is nonempty
kind: transfer
operator: product
clauses:
  - [~result.compact-open-homeo-group, arg2.compact-open-homeo-group]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.HomeoGroups.ProductAction.right
lean_proof: "fun _ ↦ TopologyByExample.HomeoGroups.ProductAction.right (X := X)"
---
## Statement

If $X$ is nonempty and $X\times Y$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md),
then so does $Y$.

## Proof

Give both homeomorphism groups the compact-open topology. We show that
$E(g)(x,y)=(x,g(y))$ defines a topological embedding of groups.

Suppose $E(g)[K]\subseteq U$ with $K$ compact and $U$ open. Cover $E(g)[K]$
by finitely many open rectangles $A_i\times B_i$ inside $U$, indexed by $i\in I$.
For each $J\subseteq I$ put
$$
C_J=\pi_Y\left[K\cap\left(\left(X\setminus\bigcup_{i\notin J} A_i\right)
\times Y\right)\right].
$$
This is compact, being the projection of a closed subset of $K$.
If $y\in C_J$, take a corresponding $(x,y)\in K$. A rectangle covering
$(x,g(y))$ must have its index in $J$. Hence
$g[C_J]\subseteq\bigcup_{i\in J}B_i$.

These finitely many conditions define a compact-open neighbourhood of $g$.
For $h$ in this neighbourhood and $(x,y)\in K$, use
$J=\{i\in I:x\in A_i\}$. Then $y\in C_J$, so $h(y)\in B_i$ for some
$i\in J$. Thus $(x,h(y))\in U$, proving continuity of $E$.

Fix $x_0\in X$. The map $g$ is recovered by restricting $E(g)$ to
$\{x_0\}\times Y$ and projecting onto $Y$. This is continuous on the
image since $g[L]\subseteq V$ is equivalent to
$E(g)[\{x_0\}\times L]\subseteq X\times V$.
The group operations on the image are continuous by restriction, so
they are continuous on the homeomorphism group of $Y$. $\blacksquare$
