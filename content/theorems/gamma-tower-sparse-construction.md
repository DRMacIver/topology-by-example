---
name: 'A chain missing the odd integers with nonnormal successors'
kind: general
concerns:
  properties: [normal, completely-normal]
status: lean
lean: TopologyByExample.GammaTowers.sparse_nonnormal
---
## Statement

Apply the [threshold construction](../families/gamma-towers/results/scores.md)
to the [initial Franklin–Rajagopalan chain](gamma-tower-initial.md).
Colour the resulting prefixes by the next bit and adjoin
the red codes at their own stages. The resulting
[$\gamma\mathbb N$-space](../families/gamma-towers/index.md)
has a nonnormal successor subspace.

## Proof

For the branch $\chi_{E_i}$ there are infinitely many zeros,
since the infinite set $C_i$ misses $E_i$. The threshold
construction gives the prefix test needed by the
[colouring argument](gamma-tower-colouring.md).
The resulting chain still uses only even integers. $\blacksquare$
