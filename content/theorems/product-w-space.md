---
name: Products of two $W$-spaces are $W$-spaces
kind: transfer
operator: product
clauses:
- - ~arg1.w-space
  - ~arg2.w-space
  - result.w-space
status: lean
lean: TopologyByExample.WSpace.prod
---
## Statement

Products of two $W$-spaces are $W$-spaces.

## Proof

Run the two strategies on the coordinate histories and play products of the two neighbourhoods. Convergence in both coordinates gives convergence in the product. $\blacksquare$
