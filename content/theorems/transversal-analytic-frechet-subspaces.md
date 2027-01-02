---
name: 'Both transversal dichotomies from analytic Fréchet–Urysohn subspaces'
kind: general
concerns:
  properties: [frechet-urysohn, countable, full-transversal-dichotomy, partial-transversal-dichotomy]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.dichotomies_of_analytic_subspaces
---
## Statement

Suppose every nonempty countable subspace $D$ of $X$ is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) and admits
a surjection $f\colon\mathbb N\to D$ for which
$$
 \{f^{-1}(U)\mid U\text{ is open in }D\}
$$
is [analytic](../glossary/analytic-and-projective-sets.md) in
[Cantor space](../spaces/cantor-set/index.md), identifying subsets
of $\mathbb N$ with their characteristic functions.

Then $X$ satisfies the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies.

## Proof

Fix $x\in X$. Choose a [countable subspace preserving both
dichotomies at $x$](transversal-countable-support.md). It contains
$x$, so the hypotheses apply. By the
[analytic topology theorem](transversal-analytic-frechet.md)
both dichotomies hold throughout this subspace. They therefore hold
at $x$ in $X$. $\blacksquare$

## Which subspaces to check

Every nonempty finite $D$ satisfies the hypothesis. Its family of
open codes is finite, hence closed, for any surjection onto $D$.
If a point lies in the closure of a finite set, it lies in the
closure of one of its singletons, and the corresponding constant
sequence converges to the point. Thus only countably infinite
subspaces need checking. $\blacksquare$

For a fixed $D$, [changing its enumeration](transversal-analytic-subspaces.md)
preserves analyticity. Indeed if $g\colon\mathbb N\to D$ is another
surjection, write $g=f\circ r$ by choosing an index for each value
of $g$. Taking $r^{-1}$ on sets of indices is continuous, since
each coordinate reads a single bit. It maps the family of open
codes for $f$ onto the one for $g$. $\blacksquare$
