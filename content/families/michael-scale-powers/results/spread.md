---
name: 'Three hereditary invariants'
order: 27
status: lean
lean: TopologyByExample.MichaelScale.Scale.hereditary
---
## Statement

Spread, hereditary density and hereditary Lindelöf degree of the
power all equal $\max(\mathfrak b,|I|)$.

## Proof

The [weight](weight.md) bounds all three from above. Constant tuples
at the isolated ranges form a discrete subspace of size $\mathfrak b$.
Fix two distinct values and change a constant tuple from the first
to the second at a single coordinate in all possible ways. This
gives another discrete subspace, of size $|I|$. $\blacksquare$
