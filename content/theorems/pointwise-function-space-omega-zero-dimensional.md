---
name: Countable tightness detects ω-Lindelöfness on zero-dimensional domains
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.zero-dimensional, ~arg2.t1, ~result.countable-tightness, arg1.omega-lindelof, arg2.subsingleton]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.omega_of_zeroDimensional
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md)
and $Y$ a [$T_1$](../properties/t1.md) space with at least two points.
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [countable tightness](../properties/countable-tightness.md),
then $X$ is [$\omega$-Lindelöf](../properties/omega-lindelof.md).

## Proof

Take distinct $a,b\in Y$ and an open $\omega$-cover $\mathcal U$ of $X$.
Let $A$ consist of the continuous functions equal to $b$ outside some
member of $\mathcal U$. The constant $a$ lies in $\overline A$. Indeed
each finite set lies in some $U\in\mathcal U$ and hence in a finite
union of clopens contained in $U$. Set the function equal to $a$ on
that union and $b$ elsewhere.

Choose a countable $B\subseteq A$ still having the constant $a$ in
its closure. For each $g\in B$ choose a witnessing $U_g\in\mathcal U$.
For each finite $F\subseteq X$, some $g\in B$ avoids $b$ on $F$,
since $Y\setminus\{b\}$ is open. Then $F\subseteq U_g$, so the chosen
sets form a countable $\omega$-subcover. $\blacksquare$
