---
name: Analytic families are completely Ramsey
status: lean
lean: TopologyByExample.Ellentuck.completelyRamsey_of_analytic
order: 7
references:
  - {source: ellentuck-1974-analytic-ramsey, locator: 'Corollary 11'}
---
## Statement

Identify infinite subsets of $\mathbb N$ with their characteristic
functions in $\{0,1\}^{\mathbb N}$. Every family that is
[analytic](../../../theorems/analytic-preimage-baire-property.md) in
the resulting subspace of the product of discrete two-point spaces
is [completely Ramsey](open-completely-ramsey.md).

## Proof

The characteristic-function map from the Ellentuck space to that
Hausdorff subspace is continuous. At a set $X$ containing $i$ the
neighbourhood $[\{i\},X]$ forces the $i$th coordinate to be $1$.
If $i\notin X$, the neighbourhood $[\emptyset,X]$ forces it to be $0$.

The family is the inverse image of its image under this injection.
Since [continuous preimages of analytic sets in Hausdorff spaces have
the Baire property](../../../theorems/analytic-preimage-baire-property.md),
it has the Baire property in the Ellentuck topology. Apply
[Ellentuck’s theorem](completely-ramsey.md). $\blacksquare$
