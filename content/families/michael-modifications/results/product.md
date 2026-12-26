---
name: Failure of Lindelöfness in a product
order: 8
when: [hausdorff]
status: lean
lean: TopologyByExample.MichaelModification.product_not_lindelof
references:
  - source: szewczak-tsaban-2017-general-menger
    locator: '§2, Proposition 2.4, p. 3, for subsets of Cantor space'
---
## Statement

Let $X$ be Hausdorff and let $A\subseteq X$ be disjoint from $D$,
with the ordinary subspace topology. If $A\cap L$ is uncountable
then $A\times M(D,L)$ is not [Lindelöf](../../../properties/lindelof.md).

## Proof

The [closed discrete diagonal](closed-diagonal.md) has cardinality
$|A\cap L|$. In a Lindelöf space every closed subspace is Lindelöf,
whereas the singletons of this diagonal form a cover of it without
a countable subcover. $\blacksquare$
