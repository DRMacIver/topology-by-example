---
name: Open sheets over connected neighbourhoods
parameters: 'a nontrivial connected locally connected separable metrizable $\sigma$-compact space $X$ with a countable dispersion set'
conditions:
  - id: contractible
    statement: '$X$ is contractible'
    lean: '(ContractibleSpace (TopologyByExample.FibreChain.Data.carrier A))'
  - id: baire
    statement: '$X$ is Baire'
    lean: '(BaireSpace (TopologyByExample.FibreChain.Data.carrier A))'
  - id: nonbaire
    statement: '$X$ is not Baire'
    lean: '¬BaireSpace (TopologyByExample.FibreChain.Data.carrier A)'
  - id: nonlocal
    statement: 'some point of $X$ has no compact neighbourhood'
    lean: '¬WeaklyLocallyCompactSpace (TopologyByExample.FibreChain.Data.carrier A)'
lean:
  binders: '(A : TopologyByExample.FibreChain.Data)'
  space: TopologyByExample.Sheets.Space A
  module: TopologyByExample.Spaces.Sheets.Base
forms:
  subject: a space of open sheets over connected neighbourhoods
---
## Definition

Let $X$ be connected, locally connected, separable and metrizable,
with at least two points. Suppose that $X$ is $\sigma$-compact and
has a [countable dispersion set](../../properties/has-countable-dispersion-set.md).
Choose a countable base $\mathcal B$ of nonempty connected open sets
and an injection $c\colon\mathcal B\to\mathbb N$.

For each $U\in\mathcal B$ adjoin $c(U)+2$ separate copies of $U$,
called sheets. Write $p$ for projection to $X$, acting as the identity
on $X$ and as the inclusion of $U$ on each copy of $U$. An open set
has open trace on $X$ and on each sheet, and contains all of $p^{-1}(x)$
whenever it contains the original point $x\in X$.

## Description

Each sheet is open. The original $X$ is closed, and at its points
the inverse images of open neighbourhoods form a base.
Projection is continuous and open. Each sheet point specialises to
its projection.

The number of copies distinguishes the different basic open sets.
This forces every homeomorphism to fix $X$ pointwise, although it can
still permute the copies of a given $U$. These permutations explain
why the [compact-open topology makes the homeomorphism group a topological group](values/compact-open-homeo-group.md).
