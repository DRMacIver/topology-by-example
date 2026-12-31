---
name: 'Weak bases and finite limit sets'
kind: general
concerns:
  properties: [weakly-first-countable, t1]
status: lean
lean: TopologyByExample.WeakLimits.FiniteLimits.hits
---
## Statement

Let $X$ be a [$T_1$ space](../properties/t1.md) in which every infinite
set converges to only finitely many points. Here a set converges to $x$
if each neighbourhood of $x$ misses only finitely many of its points.

Let $q:I\to X$ and give each $i$ a decreasing sequence of sets $D_n(i)$
such that $U\subseteq X$ is open exactly when each $i$ with $q(i)\in U$
has some $D_n(i)\subseteq U$. If $S$ is an infinite set converging to
$x\notin S$, some $i$ over $x$ has $D_n(i)\cap S\ne\varnothing$ for every $n$.

## Proof

[Thin $S$](stable-limits-by-thinning.md) to an infinite $T$ such that
every infinite subset of $T$ has the same finite limit set $L$.
The set $W=X\setminus(T\cup(L\setminus\{x\}))$ contains $x$ and is
not open, since it misses $T$. Choose $i$ over $W$ for which every
$D_n(i)$ meets the complement of $W$. The finite set $L\setminus\{x\}$
is closed, so some $D_m(i)$ misses it. Thus all $D_n(i)$ meet $T$.

Pick $t_n\in D_n(i)\cap T$. These points converge to $q(i)$ since
every open neighbourhood of $q(i)$ contains some $D_n(i)$.
Their range is infinite, since a finite range would be closed yet
miss $q(i)$. By the choice of $T$, we have $q(i)\in L$.
But $L\cap W=\{x\}$, as required. $\blacksquare$
