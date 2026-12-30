---
name: The Stone–Čech compactification
status: lean
lean: TopologyByExample.StarUltrafilters.compactification
order: 10
---
## Statement

The map $q\mapsto\lim_q g$ identifies $\beta X$ with $K\times 2^J$.

## Proof

The map induces the topology by definition. Its restriction to the
principal ultrafilters already realizes every first coordinate together
with any prescription of at most $\lambda$ bits. As $K$ is compact
Hausdorff of size at most $\lambda$, the [Stone–Čech theorem for these
projections](../../../theorems/boolean-full-projection-stone-cech.md)
gives the claimed identification. $\blacksquare$
