---
name: Pointwise convergence and the γ property of the domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~arg2.t1, ~result.frechet-urysohn, arg1.gamma-space, arg2.totally-path-disconnected]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.gamma_or_totallyPathDisconnected
---
## Statement

Suppose $X$ is [completely regular](../properties/completely-regular.md)
and $Y$ is a [$T_1$ space](../properties/t1.md) with a
[nonconstant path](../properties/totally-path-disconnected.md).
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
then $X$ has the [Gerlits–Nagy γ property](../properties/gamma-space.md).

## Proof

Take a path from $a$ to $b$ with $a\ne b$ and an open $\omega$-cover
$\mathcal U$ of $X$. The constant $a$ lies in the closure of the functions
equal to $b$ outside some $U\in\mathcal U$. Indeed, given a finite set
$F\subseteq X$, take $U$ containing $F$. Complete regularity gives a continuous
map to $[0,1]$ equal to zero on $F$ and one off $U$, by taking a finite
minimum. For $F=\varnothing$ use the constant one. Compose with the path.

Choose a sequence of such functions converging pointwise to $a$ and
corresponding members $U_n$. Since $Y\setminus\{b\}$ is open, each point
of $X$ lies in $U_n$ eventually. Each $U_n$ is proper, so none recurs
infinitely often. Their range is therefore a $\gamma$-cover. $\blacksquare$
