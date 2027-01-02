---
name: 'Cofinite capture on every row passes to induced topologies'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.AllRowsAt.of_inducing
---
## Statement

Let $x\in X$ and let $f:X\to Y$ induce the topology of $X$, so the
open sets of $X$ are precisely the inverse images of open sets of $Y$. If
[cofinite capture on every row](transversal-all-rows.md) holds at
$f(x)$ in $Y$, then it holds at $x$ in $X$.

## Proof

Take countably infinite rows $S_n$ converging to $x$. Suppose every
thinning admits a set converging to $x$ that meets every thinned row.
The images $R_n=f[S_n]$ are countable and converge to $f(x)$ by
continuity. Some may be finite.

*Projecting the hypothesis.* Let $J$ be any infinite set of indices
for which we can choose infinite $T_n\subseteq R_n$ for $n\in J$.
Given such a choice, thin $S_n$ to
$S_n\cap f^{-1}(T_n)$ for $n\in J$, leaving all other rows unchanged.
These intersections are infinite since they map onto the $T_n$.
There is a set $B$ converging to $x$ that meets every row of this
thinning. Then $f[B]$ converges to $f(x)$ and meets each $T_n$ for
$n\in J$.

*Lifting the conclusion.* The
[lemma allowing finite rows](transversal-all-rows-traces.md) applies
to the $R_n$, since the required implication for disjoint rows holds
at $f(x)$. It gives a set $A$ converging to $f(x)$ such that
$f[S_n]\setminus A$ is finite for every $n$. The
[row lifting theorem](transversal-row-lift.md) gives a single set
$C$ converging to $x$ with $S_n\setminus C$ finite for every $n$.
$\blacksquare$

In particular, cofinite capture on every row passes to subspaces,
since the inclusion of a subspace induces its topology.
