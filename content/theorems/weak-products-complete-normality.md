---
name: 'An obstruction to complete normality in weak products'
kind: general
concerns: {properties: [completely-normal, t1]}
status: lean
lean: TopologyByExample.WeakProduct.not_completely_normal
---
## Statement

A [weak product](weak-products-normality.md) of uncountably many
[T₁](../properties/t1.md) spaces with at least two points each
is not [completely normal](../properties/completely-normal.md).

## Proof

In each coordinate restrict to the central value and one other
point. These pairs are discrete by the T₁ hypothesis. In the
resulting subspace, identify each tuple with its finite set of
noncentral entries.

Fix a countably infinite set $J$ of indices. Take the singletons
indexed by $J$ and those indexed by its complement. These families
are separated, since requiring membership of its own index gives
each singleton a neighbourhood missing the other family. If the
families had disjoint open neighbourhoods, take a basic cylinder
at each singleton in the first family inside its neighbourhood.
Together these test only countably many indices. Choose $i$ outside
those indices and $J$. A cylinder at $\{i\}$ in the second
neighbourhood leaves some $j\in J$ unrestricted. Then $\{i,j\}$
belongs to both neighbourhoods. This rules out complete normality
of the subspace and hence of the weak product. $\blacksquare$
