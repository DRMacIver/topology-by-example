---
name: A union of regular open sets need not be regular open
status: lean
lean: TopologyByExample.BookIllustrations.regular_open_union
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
---
## Statement

The intervals $L=(0,1/2)$ and $R=(1/2,1)$ are regular open in $\mathbb R$:
each equals the interior of its closure. Their union $A=L\cup R$ is not
regular open.

## Proof

Closing either interval adds its endpoints, and taking the interior removes
them again. But $\operatorname{int}\overline A=(0,1)$ contains the midpoint
$1/2$, which does not belong to $A$. $\blacksquare$
