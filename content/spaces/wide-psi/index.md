---
name: A Ψ-space over a large set of rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WidePsi.Space
  module: TopologyByExample.Spaces.WidePsiCovers
forms:
  subject: the Ψ-space over a large set of rows
---
## Definition

Let $I=\mathcal P(\mathcal P(\mathbb R))$ and $D=I\times\mathbb N$.
Start with the rows $R_i=\{i\}\times\mathbb N$ for $i\in I$ and
extend them to a maximal family $\mathcal A$ of countably infinite
subsets of $D$ with pairwise finite intersections. Such an extension
exists by Zorn's lemma, since the union of a chain of these families
still has pairwise finite intersections.

Give each $A\in\mathcal A$ its own point $p_A$ outside $D$.
On $X=D\cup\{p_A:A\in\mathcal A\}$ isolate each point of $D$ and
give $p_A$ the basic neighbourhoods
$$
\{p_A\}\cup(A\setminus F),\qquad F\subseteq A\text{ finite}.
$$
Intersecting two such neighbourhoods at the same point amounts to
taking the union of the two finite exceptions. Write
$B_A=\{p_A\}\cup A$.

## Description

The space is [Hausdorff](t2.md), [submaximal](submaximal.md)
and [countably pracompact](countably-pracompact.md). Every point
has a [countable](locally-countable.md)
[compact neighbourhood](weakly-locally-compact.md), yet the space
has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md)
and [fails star-Lindelöfness](star-lindelof.md).
