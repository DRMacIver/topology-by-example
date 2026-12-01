---
name: Complementing the closed interior also gives three real lines
status: lean
lean: TopologyByExample.RealRaySums.complementClosureInteriorHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\mathbb R\setminus\overline{\operatorname{int}(A)}
=(-\infty,2)\cup(4,5)\cup(6,\infty)$$
is homeomorphic to the sum of three real lines.

## Proof

The closed interior is $[2,4]\cup[5,6]$. The three displayed complementary
components are separated open subsets. Each is homeomorphic to $\mathbb R$:
use an interval homeomorphism for the bounded component and a translated
or reflected logarithm for each open ray. Their sum gives the identification.
$\blacksquare$
