---
name: 'The density of a power at an infinite cardinal'
kind: general
concerns: {properties: [t2, separable, density-at-most-c]}
status: lean
lean: TopologyByExample.MartinPower.density_iff
---
## Statement

Let $\kappa$ be infinite and $X$ a [Hausdorff](../properties/t2.md)
space with at least two points and a dense subset of size at most
$\kappa$. Then $X^I$ has a dense subset of size at most $\kappa$
if and only if $|I|\leq 2^\kappa$.

## Proof

*Sufficiency.* Assign distinct labels $e_i\in 2^\kappa$ to
the coordinates and fix a dense set $D\subseteq X$ of size at
most $\kappa$. For each finite $S\subseteq\kappa$ and function
$f:2^S\to D$ form the tuple with $i$th entry
$f(e_i\!\restriction S)$. There are at most $\kappa$ choices of
$S$ and at most $\kappa$ choices of $f$ for each.

A nonempty basic open box restricts only finitely many
coordinates. Choose one bit distinguishing the labels for each
pair of these coordinates, and use those bits as $S$. The
restricted labels are distinct, so one function $f$ can assign
to each a point of $D$ in its prescribed open set. The resulting
tuple lies in the box.

*Necessity.* Take a dense $H\subseteq X^I$ of size at most
$\kappa$ and disjoint nonempty open sets $U,V\subseteq X$.
For $i\ne j$ some $x\in H$ satisfies $x_i\in U$ and $x_j\in V$.
Thus the subsets $\{x\in H:x_i\in U\}$ are distinct for
distinct $i$, giving $|I|\leq 2^{|H|}\leq 2^\kappa$.
$\blacksquare$
