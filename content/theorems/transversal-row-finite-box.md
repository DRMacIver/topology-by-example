---
name: 'An analytic ideal restricts to the row-finite sets after finite deletions'
kind: general
concerns:
  properties: [countable, partial-transversal-dichotomy]
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Bipolar.cofinite_box
---
## Statement

Let $X$ be countable. Suppose $\mathcal I$ is an
[analytic](../glossary/analytic-and-projective-sets.md) family in
$2^X$ equal to its [double orthogonal](transversal-orthogonal-ideal.md),
using characteristic functions to code sets. Let
$S_n\in\mathcal I^\perp$ for $n\in\mathbb N$. Suppose every
$A\in\mathcal I^\perp$ meets only finitely many $S_n$ in infinite sets.

Then there are $T_n\subseteq S_n$ with $S_n\setminus T_n$ finite
such that for every $B\subseteq\bigcup_nT_n$,
$$
 B\in\mathcal I
 \quad\Longleftrightarrow\quad
 B\cap T_n\text{ is finite for every }n.
$$

## Proof

Since $\mathcal I$ is an orthogonal, it contains $\emptyset$.
Analyticity gives a continuous map from
[Baire space](../spaces/baire-space/index.md) onto $\mathcal I$.
Reading one coordinate gives a clopen membership test. Take the
[cofinite thinnings](transversal-cofinite-thinning.md) $T_n$ so
that every $A\in\mathcal I^\perp$ meets only finitely many $T_n$.

*Membership implies finite intersections.* If $B\in\mathcal I$,
then $B\cap T_n$ is finite since $T_n\subseteq S_n\in\mathcal I^\perp$.

*Finite intersections imply membership.* For $A\in\mathcal I^\perp$,
the set $A\cap B$ is covered by the finitely many $B\cap T_n$
for which $A\cap T_n\ne\emptyset$. Thus $A\cap B$ is finite and
$B\in\mathcal I^{\perp\perp}=\mathcal I$. $\blacksquare$

## Disjoint infinite rows

If the $S_n$ are pairwise disjoint and infinite, so are the $T_n$.
Every [infinite partial transversal](../properties/partial-transversal-dichotomy.md)
of the $T_n$ belongs to $\mathcal I$, since it meets each $T_n$
in at most one point. $\blacksquare$
