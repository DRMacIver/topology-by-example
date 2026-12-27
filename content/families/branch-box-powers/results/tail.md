---
name: 'Separating off the first coordinate'
order: 9
status: lean
lean: TopologyByExample.BranchBox.headTail
---
## Statement

For any uniform space $D$, its denumerable uniform box power
is homeomorphic to the ordinary product of $D$ with that
same power.

## Proof

Send a sequence to its first term and its tail.
The two projections are continuous since an entourage
controlling the whole sequence controls both parts.
Conversely, to put the reconstructed sequence in a basic
neighbourhood, require the first term to be in the
corresponding entourage ball and use the same entourage
uniformly on the tail. $\blacksquare$
