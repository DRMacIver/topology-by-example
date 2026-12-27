---
name: 'Finite powers under the continuum hypothesis'
order: 21
status: lean
lean: TopologyByExample.RankedSigma.finite_under_ch
axioms: [ch]
---
## Statement

Under [CH](../../../axioms/ch.md), every finite power of $X_\sigma$
with at least one factor is an ultraparacompact Tychonoff P-space
of Lindelöf degree $\aleph_1$ without the D property.

## Proof

Finite products preserve the Tychonoff and P-space properties.
The [power theorem](powers.md) gives the failure of the D property
and the Lindelöf degree $\mathfrak c$, which here is $\aleph_1$.
Apply [ultraparacompactness for regular P-spaces of small degree](../../../theorems/regular-p-space-aleph-one-ultraparacompact.md). $\blacksquare$
