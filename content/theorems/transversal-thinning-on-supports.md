---
name: 'Finite deletions on countable Fréchet–Urysohn subspaces with analytic topology'
kind: general
concerns:
  properties: [countable, frechet-urysohn, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.cofinite_thinning_of_analytic_subspaces
---
## Statement

Suppose every nonempty countable subspace $D$ of $X$ is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) and has an
[analytic topology](transversal-analytic-frechet-subspaces.md).
That is, for some surjection $e\colon\mathbb N\to D$ the sets
$e^{-1}(U)$ for $U$ open in $D$ form an analytic family in
$2^{\mathbb N}$.

Fix $x\in X$. A set converges to $x$ if every neighbourhood of $x$
contains all but finitely many of its points. Let $S_n$ be countable
sets converging to $x$. They may overlap, repeat or be finite.
Suppose no set converging to $x$ meets $S_n$ in an infinite set
for infinitely many $n$.

Then there are $T_n\subseteq S_n$ with $S_n\setminus T_n$ finite
such that, for every $A$ converging to $x$,
$$
 \{n\mid A\cap T_n\ne\emptyset\}\text{ is finite}.
$$

## Proof

Take $D=\{x\}\cup\bigcup_n S_n$. A subset of $D$ converges to $x$
in $D$ exactly when it converges to $x$ in $X$, since the
neighbourhoods in $D$ are the traces of those in $X$.
Thus the same rows still have no converging set meeting infinitely
many of them in infinite sets.

The [projection of the open codes](transversal-analytic-open-codes.md)
shows that the sets of indices whose images miss a neighbourhood of
$x$ in $D$ form an analytic family. The
[finite deletion theorem](transversal-frechet-thinning.md)
applies in $D$. Its sets $T_n$ also work in $X$, since any set $A$
converging to $x$ in $X$ meets each $T_n$ in precisely the same
points as $A\cap D$, which converges to $x$ in $D$. $\blacksquare$

## The partial dichotomy

For disjoint countably infinite rows the conclusion says that
if no converging set meets infinitely many rows infinitely, there is
a cofinite thinning admitting no infinite partial transversal
converging to $x$. Thus in the
[partial dichotomy](../properties/partial-transversal-dichotomy.md)
under these hypotheses it suffices to test cofinite thinnings. $\blacksquare$
