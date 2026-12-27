---
name: A countable set with dense open neighbourhoods
kind: general
concerns:
  properties: [separable, t1]
status: lean
lean: TopologyByExample.CountableDeletion.dense_of_cofinite
---
## Statement

Let $f:X\to Y$ be a bijection onto a [separable](../properties/separable.md)
[$T_1$](../properties/t1.md) space whose nonempty open sets are uncountable.
Suppose that for each open $U\subseteq X$ and $x\in U$ there is an open
neighbourhood $V$ of $f(x)$ in $Y$ such that $f^{-1}V\setminus U$ is countable.
There is a countable $D\subseteq X$ such that every open set in $X$
containing all but finitely many points of $D$ is dense.

## Proof

Take a countable dense subset $S$ of $Y$ and put $D=f^{-1}S$. Suppose
$U$ is open in $X$ and $D\setminus U$ is finite. For a nonempty open
$A\subseteq X$ take a nonempty open $V\subseteq Y$ such that
$f^{-1}V\setminus A$ is countable. The set $V\setminus f(D\setminus U)$
is nonempty and open in $Y$. It meets $S$, say at $f(p)$ with $p\in D\cap U$.

Take an open neighbourhood $W$ of $f(p)$ in $Y$ such that $f^{-1}W\setminus U$
is countable. The uncountable set $f^{-1}(V\cap W)$ still has a point after
deleting the two countable exceptional sets. This point lies in $A\cap U$. $\blacksquare$
