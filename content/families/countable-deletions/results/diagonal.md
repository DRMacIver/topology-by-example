---
name: 'The diagonal before and after countable deletions'
order: 20
status: lean
lean: TopologyByExample.CountableDeletion.diagonal_iff
---
## Statement

Suppose $X$ is a [Lindelöf](../../../properties/lindelof.md)
[$T_1$](../../../properties/t1.md) space with
[$G_\delta$ points](../../../properties/gdelta-points.md).
Then $X'$ has a [$G_\delta$-diagonal](../../../properties/gdelta-diagonal.md)
if and only if $X$ does.

## Proof

*From $X$ to $X'$.* Open sets of $X^2$ remain open in $(X')^2$.

*From $X'$ to $X$.* Write the diagonal as a countable intersection of
open sets $U_n$ in $(X')^2$. Fix $n$. For each $x\in X$ take an
open neighbourhood $V_x$ in $X$ and a countable set $C_x$ missing
$x$ such that $(V_x\setminus C_x)^2\subseteq U_n$. Take a countable
$F\subseteq X$ with $\bigcup_{x\in F} V_x=X$ and put
$C=\bigcup_{x\in F} C_x$. Define
$$
W_n=\left(\bigcup_{x\in F}V_x^2\right)
  \cap\bigcap_{c\in C}\left((X\setminus\{c\})^2\cup\{(c,c)\}\right).
$$
This is a $G_\delta$ in $X^2$ since the singletons are closed and
$G_\delta$, and finite unions of $G_\delta$ sets are $G_\delta$.
Each of the sets intersected contains the diagonal, and so does $W_n$. Any pair of distinct points in
$W_n$ avoids $C$ in both coordinates and hence belongs to $U_n$.
Therefore the intersection of the $W_n$ is the diagonal. $\blacksquare$
