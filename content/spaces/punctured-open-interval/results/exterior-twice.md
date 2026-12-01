---
name: Applying exterior twice
status: lean
lean: TopologyByExample.BookIntervals.exterior_exterior_punctured
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
---
## Statement

Define the exterior of a subset of $\mathbb R$ to be the interior of its
complement. For $A=(0,1/2)\cup(1/2,1)$, applying exterior twice gives
$(0,1)$.

## Proof

The exterior of a set is the complement of its closure. Applying exterior
again therefore gives the interior of that closure. Here
$\overline A=[0,1]$, whose interior is $(0,1)$. $\blacksquare$
