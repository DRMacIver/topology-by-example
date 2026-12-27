---
name: Powers of free ultrafilters in Cantor space
aliases: [Ultrafilter powers, countable powers of ultrafilters]
parameters: 'a free ultrafilter $p$ on $\mathbb N$ and a nonempty countable index set $J$'
conditions:
  - {id: finite, statement: '$J$ is finite', lean: 'Finite J'}
  - {id: infinite, statement: '$J$ is infinite', lean: 'Infinite J'}
  - id: menger
    statement: '$p$ is Menger as a subspace of Cantor space'
    lean: '(TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.ReznichenkoUltrafilter.Space p.val))'
    implies: [p-point]
    implies_proof: 'TopologyByExample.Canjar.ppoint_of_menger h_menger'
  - id: not-menger
    statement: '$p$ fails the Menger property'
    lean: '¬ TopologyByExample.CoverGames.Wins .point .fin .sequence (TopologyByExample.ReznichenkoUltrafilter.Space p.val)'
  - id: p-point
    statement: '$p$ is a $P$-point'
    lean: '(TopologyByExample.Canjar.PPoint p.val)'
  - id: not-p-point
    statement: '$p$ is not a $P$-point'
    lean: '¬ TopologyByExample.Canjar.PPoint p.val'
    implies: [not-menger]
    implies_proof: 'fun h ↦ h_not_p_point (TopologyByExample.Canjar.ppoint_of_menger h)'
  - id: rapid
    statement: '$p$ is rapid'
    lean: '(TopologyByExample.Canjar.Rapid p.val)'
    implies: [not-menger]
    implies_proof: 'TopologyByExample.Canjar.Rapid.not_menger h_rapid p.property'
  - id: grid
    statement: '$p$ contains the iterated cofinite filter'
    lean: '(TopologyByExample.Canjar.RowLarge p.val)'
    implies: [not-p-point]
    implies_proof: 'TopologyByExample.Canjar.RowLarge.not_ppoint h_grid'
lean:
  binders: '(p : TopologyByExample.Canjar.Free) (J : Type) [Countable J] [Nonempty J]'
  space: 'TopologyByExample.Canjar.Power p.val J'
  module: TopologyByExample.Spaces.CanjarStudy
forms:
  subject: 'a nonempty countable power of a free ultrafilter'
references:
  - source: medini-milovich-2012-ultrafilters
    locator: '§2, p. 3, and Theorem 24, p. 11'
    note: 'The subspace topology, Baire property of the space and a countable dense homogeneous countable power.'
  - source: kunen-medini-zdomskyy-2015-p-filters
    locator: 'Theorems 1 and 2, p. 2, and Theorem 10, pp. 7–8'
    note: 'Characterisations for filters, including the correction of an earlier claim about ultrafilters.'
  - source: chodounsky-repovs-zdomskyy-2015-mathias
    locator: 'Theorem 1.1, p. 1, and Claim 5.5, p. 10'
    note: 'The covering condition on filters and its preservation by finite powers.'
---
## Definition

Let $p$ be a [free ultrafilter](../../spaces/free-ultrafilter-in-cantor-space/index.md)
on $\mathbb N$. For a nonempty finite or countably infinite set $J$,
take the product $X=p^J$. Regard a point as a binary array with rows
indexed by $J$ and columns by $\mathbb N$. Each row has its set of
ones in $p$. A basic open set prescribes finitely many entries.

A **$P$-point** is an ultrafilter in which every sequence $A_n\in p$
has a *pseudointersection* in $p$, a set $A\in p$ with
$A\setminus A_n$ finite for every $n$. Call $p$ **rapid** if the
increasing enumerations of its members form a dominating family for
eventual domination in $\mathbb N^{\mathbb N}$.
For the **iterated cofinite filter**, identify $\mathbb N$ with
$\mathbb N\times\mathbb N$ by a fixed pairing. Take the sets that
are cofinite on all but finitely many vertical lines.

## Description

Each power is a [Baire space](values/baire.md) with a
[compatible group operation](values/group.md). It is
[strongly locally homogeneous](values/strongly-locally-homogeneous.md).
In its ambient cube it [lacks the property of Baire](results/ambient-category.md)
and is [neither analytic nor coanalytic](results/analytic.md).

Both [complete Baireness](results/complete-baire.md) and
[countable dense homogeneity](results/cdh.md) characterise the
$P$-points. The [Menger property](results/powers.md) holds precisely
when $J$ is finite and $p$ is Menger. A Menger ultrafilter is
[always a $P$-point](results/pseudointersection.md). A
[rapid $P$-point](../../spaces/rapid-p-point-powers/index.md)
fails Menger selection, and an ultrafilter containing the
[iterated cofinite filter](../../spaces/grid-ultrafilter-powers/index.md)
fails even the $P$-point condition.

With [Menger ultrafilters](results/menger.md) the finite powers are
[$\omega$-Menger](values/omega-menger.md), yet none satisfies the
[polarized partition relation](results/polarized.md) for $\omega$-covers.
