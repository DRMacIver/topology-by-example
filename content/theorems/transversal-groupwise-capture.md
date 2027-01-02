---
name: 'A common infinite set of rows below the groupwise density number'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.JointConvergence.capture_of_groupwise
---
## Statement

Let $\tau$ and $\tau_i$ for $i\in I$ be topologies on a set $X$,
and fix $x\in X$. Assume that a set converges to $x$ in $\tau$
exactly when it converges to $x$ in each $\tau_i$. A set converges
to $x$ if each neighbourhood of $x$ misses only finitely many of
its points.

Let $(S_n)$ be a sequence of countably infinite sets converging to
$x$ in $\tau$. For each $i$ let $\mathcal J_i$ consist of the sets
$K\subseteq\mathbb N$ for which some $A_i$ converging to $x$ in
$\tau_i$ satisfies $S_n\setminus A_i$ finite for every $n\in K$.

Assume all three conditions.

* $|I|<\mathfrak b$, the [bounding number](bounding-dominating-splitting-numbers.md).
* In every $\mathcal J_i$ the infinite members form a
  [groupwise dense family](transversal-groupwise-ideals.md).
* Fewer than $\mathfrak g$ indices $i$ have
  $\mathcal J_i\ne\mathcal P(\mathbb N)$, where $\mathfrak g$ is
  the [groupwise density number](transversal-groupwise-ideals.md).

Then some $A$ converges to $x$ in $\tau$ and contains all but
finitely many points of $S_n$ for infinitely many $n$.

## Proof

*Choosing the rows.* For each $i$ with $\mathcal J_i$ proper take
its family of infinite members. By the definition of $\mathfrak g$
these families have a common infinite member $K$. If there are no
such indices take $K=\mathbb N$. Thus $K\in\mathcal J_i$ for every
$i$, including the indices with the whole power set as ideal.

*Choosing one witness.* The
[intersection formula for cofinite row ideals](alpha-row-ideal-intersections.md)
applies since the rows are countable and the total number of
topologies $\tau_i$ is below $\mathfrak b$. It puts $K$ in the
cofinite row ideal for $\tau$. A witness for $K$ is the required
set. $\blacksquare$
