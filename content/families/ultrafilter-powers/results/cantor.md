---
name: 'A continuous image onto Cantor space'
order: 1
status: lean
lean: TopologyByExample.Canjar.onto_cantor
---
## Statement

For each nonempty index set $J$, the power $p^J$ admits a continuous
surjection onto $2^{\mathbb N}$.

## Proof

Exactly one of the sets of even and odd positions belongs to $p$. Choose an increasing enumeration of the other set. Read the
bits in those positions on one fixed row. This map is continuous,
since each output coordinate reads a single entry. Every prescribed
sequence occurs, since one can fill all remaining positions with ones.
The chosen row will then contain the whole other parity class. $\blacksquare$
