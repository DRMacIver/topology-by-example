---
name: 'Borel selectors for both sides of an orthogonal pair'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.fromFin_iff_uniformlyFrechet
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: '§10.3, Example 10.15 and Question 10.16, p. 25'
    note: 'Guevara''s question asks for the implication from two Borel tests and two selectors to membership in $\mathcal B$. The answer is affirmative.'
---
## Statement

Let $D$ be countably infinite and $\mathcal I\subseteq 2^D$.
Call a family $\mathcal H$ [uniformly Fréchet](transversal-orthogonal-uniform.md)
if a single Borel map on $2^D$ selects from each
$A\notin\mathcal H$ an infinite subset of $A$ in
$\mathcal H^\perp$.

Then $\mathcal I$ belongs to the
[class $\mathcal B$ generated from $\mathrm{Fin}(\mathbb N)$](transversal-orthogonal-ideal.md)
if and only if $\mathcal I$ and $\mathcal I^\perp$ are both
[Borel](../glossary/g-delta-and-f-sigma-sets.md) and both
uniformly Fréchet.

## Proof

*From the construction to the selectors.* Every member of
$\mathcal B$ belongs to the larger class $\mathcal G$ that
allows finite ground sets. The
[simultaneous bound](transversal-orthogonal-bounds.md) gives
Borel membership tests on both sides. The
[construction of the two selectors](transversal-orthogonal-uniform.md)
gives both uniform Fréchet properties.

*From the selectors to the construction.* In fact, given both
Borel tests, just the selector for $\mathcal I$ suffices.
For $A\notin\mathcal I$ the selected set belongs to
$\mathcal I^\perp$ and has infinite intersection with $A$.
Thus $A\notin\mathcal I^{\perp\perp}$. Since
$\mathcal I\subseteq\mathcal I^{\perp\perp}$ always,
$\mathcal I$ is a Fréchet ideal. The
[Borel classification on countably infinite sets](transversal-orthogonal-ideal.md)
now puts $\mathcal I$ in $\mathcal B$. $\blacksquare$

With both selectors, it also suffices to assume only that
$\mathcal I$ is Borel. The
[one-test criterion](transversal-orthogonal-uniform.md) gives
$\mathcal I\in\mathcal G$ and the
[equivalence on infinite ground sets](transversal-orthogonal-normalisation.md)
gives $\mathcal I\in\mathcal B$.
