---
name: 'Small traces of an ideal preserve the $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
  operators: [finite-blade-fan, cofinite-refinement]
status: lean
lean: TopologyByExample.Alpha.Refinement.preserve
---
## Statement

Let $\mathcal J$ be a nonempty family of subsets of $Z$ closed under
subsets and finite unions. Write $Z_{\mathcal J}$ for the refinement
whose basic open sets are the differences $U\setminus E$, with $U$
open in $Z$ and $E\in\mathcal J$.

Suppose that for every countable $D\subseteq Z$ there is a family
$\mathcal B\subseteq\mathcal J$ of size less than the
[bounding number](../axioms/bounding-number-aleph-one.md)
$\mathfrak b$ such that every $D\cap E$ with $E\in\mathcal J$ is
covered by finitely many members of $\mathcal B$.
For each $k=1,1.5,2,3,4$, if $Z$ has $\alpha_k$, then so does
$Z_{\mathcal J}$.
The properties in question are
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md).

## Proof

A set converges to $z$ in $Z_{\mathcal J}$ precisely when it converges
to $z$ in $Z$ and meets each $E\in\mathcal J$ only finitely. Indeed,
$Z\setminus(E\setminus\{z\})$ is a refined neighbourhood of $z$.
Conversely, only finitely many points are lost on passing from an
original neighbourhood to its difference with $E$.

Consider eligible countably infinite sets $S_n$ converging to $z$
in the refinement. Apply the hypothesis to $D=\bigcup_n S_n$.
Enumerate each $S_n$ without repetitions. For $B\in\mathcal B$ let
$f_B(n)$ be a cutoff beyond which this enumeration misses $B$.
Some $g$ eventually dominates every $f_B$. Therefore the union of
the tails starting at $g(n)$ meets each $B$ only finitely. It also
meets every $E\in\mathcal J$ only finitely by the hypothesis on $D$.

Apply $\alpha_k$ in $Z$ to the tails. The resulting set converges in
the refinement by the preceding criterion. Removing finitely many
points from each row preserves disjointness when needed, and each
of the five amalgamation conditions for the tails implies the same
condition for the original rows. $\blacksquare$
