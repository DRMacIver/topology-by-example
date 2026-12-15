---
name: Loops near a point contain a cofinite factor of the fundamental group
status: lean
lean: TopologyByExample.ConnectedBabelCube.exists_directFactor_le_imageSubgroup
order: 9
---
## Statement

Let $x \in \mathcal{C}$ and let $U$ be a neighbourhood of $x$. Then there is a finite set
$E \subseteq \mathcal{K}$ such that the subgroup $H_E$ of classes in $\pi_1(\mathcal{C}, x)$ whose
coordinates at every $X \in E$ are trivial lies in the image of $\pi_1(U, x)$ under the inclusion.
Under the [isomorphism with the product](results/fundamental-group.md), $H_E$ is the direct factor
$\prod_{X \notin E} \pi_1(X, x_X)$.

## Proof

Some basic open set $V = \{y : y_X \in N_X \text{ for } X \in E\}$, with $E$ finite and $N_X$ the
smallest open neighbourhood of $x_X$, lies in $U$. Let $g \in H_E$. For each $X \in E$ the
$X$-coordinate of $g$ is trivial, so it is the class of the constant loop; for $X \notin E$ choose
any loop representing it. The loop in $\mathcal{C}$ with these coordinates represents $g$ and
stays in $V$, since its coordinates in $E$ are constant at $x_X$. So $g$ lies in the image of
$\pi_1(V, x)$, and hence of $\pi_1(U, x)$. The last sentence is the splitting of
$\prod_X \pi_1(X, x_X)$ into the product over $E$ and the product over the rest. $\blacksquare$

So every neighbourhood of every point carries, in this sense, all but finitely many of the
factors' fundamental groups, while by [the previous result](results/local-loops.md) no single
nontrivial class survives in all of them.
