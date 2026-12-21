---
name: Finite chains over a dense set
parameters: 'a nontrivial connected locally connected separable metrizable $\sigma$-compact space $X$ with a countable dispersion set, and a labelling $n$'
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
  space: TopologyByExample.FibreChain.Modified A
  module: TopologyByExample.Spaces.FibreChain.Examples
forms:
  subject: a space of finite chains over a dense set
---
## Definition

Let $X$ be a connected, locally connected, separable metrizable space
with at least two points. Suppose $X$ is $\sigma$-compact and has a
[countable dispersion set](../../properties/has-countable-dispersion-set.md).
Give the points of a countable dense subset distinct positive integer
labels and label all other points zero. Denote the label of $x$ by $n(x)$.

Replace $x$ by the chain of points $(x,i)$ for $0\le i\le n(x)$.
A set is open if it contains with each $(x,i)$ both

* every $(x,j)$ with $j\ge i$, and
* all the chains over some punctured neighbourhood of $x$.

## Description

Projection onto $X$ is continuous and open. Every section is continuous,
since an open set containing the chosen point over $x$ also contains
every point over a sufficiently small punctured neighbourhood of $x$.

The lengths of the chains make the space [rigid](values/rigid.md).
The top points form a dense copy of $X$ and the bottom points a copy
onto which the space [deformation retracts](values/contractible.md). The former explains the behaviour of [dense opens](values/baire.md)
and the latter controls [open covers](values/paracompact.md).
