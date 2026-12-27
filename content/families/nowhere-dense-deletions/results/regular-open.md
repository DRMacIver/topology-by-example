---
name: 'Regular open sets'
order: 6
status: lean
lean: TopologyByExample.ThinDeletion.regular_open
references:
  - source: njastad-1965-nearly-open
    locator: 'Proposition 6, p. 965'
    note: 'Preservation of regular open sets within an α-class.'
---
## Statement

A set is [regular open](../../../properties/semiregular.md) in
$X_\kappa$ if and only if it is regular open in $X$.

## Proof

*From $X$ to the refinement.* Every original open set stays
open. Its closure is unchanged by the
[closure of the interior formula](alpha-class.md), and taking
the interior of that closed set gives the same result.

*From the refinement to $X$.* For any refined open $A$, the
same formula gives its refined closure as
$\overline{\operatorname{int}_X A}^{\,X}$.
This is also the original closure of $A$, since it contains
$A$ and is contained in that closure. Its interior is the
same in both topologies. Thus if $A$ is the refined interior
of its refined closure it is also the original interior of
its original closure. $\blacksquare$
