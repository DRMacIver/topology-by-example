---
name: 'Compact tests and separable extensions'
kind: general
concerns:
  properties: [regular, first-countable, separable]
status: lean
lean: TopologyByExample.CompactTraceTests.CompactTests.exists_lambdaSet
---
## Statement

Suppose $X$ satisfies the following *compact test condition*.
There are points $p_j$ and open neighbourhoods $U_j$ of them,
indexed by $j\in J$. For every choice of open neighbourhoods
$R_j$ of the same points there is a map $a:\mathbb R\to J$
such that each countable $T\subseteq\mathbb R$ has a countable
compact test set $L\subseteq X$ satisfying
$$
 L\cap R_{a(i)}\ne\varnothing\quad(i\in T),\qquad
 L\cap U_{a(i)}=\varnothing\quad(i\notin T).
$$

If $X$ embeds in a [separable](../properties/separable.md)
[regular](../properties/regular.md)
[first countable](../properties/first-countable.md) space,
then the Cantor space contains a
[$\lambda$-set](psi-branches-pseudonormal.md) of size $\mathfrak c$.

## Proof

Identify $X$ with a subspace of such a space $Y$.
For each $j$ choose an ambient open set tracing out $U_j$.
By regularity there is an open neighbourhood $V_j$ of $p_j$
in $Y$ whose closure is contained in this ambient set.
Use $R_j=X\cap V_j$ to obtain $a$.

A test set $L$ is compact in $Y$ as well as in $X$.
It meets $\overline{V_{a(i)}}$ exactly for $i\in T$,
since $X\cap\overline{V_{a(i)}}\subseteq U_{a(i)}$.
Apply the [trace coding theorem](transversal-fan-lambda.md)
to $(V_{a(i)})_{i\in\mathbb R}$. $\blacksquare$
