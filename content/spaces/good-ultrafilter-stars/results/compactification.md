---
name: The Stone–Čech compactification is the product of the Fort space and a Boolean cube
status: lean
lean: TopologyByExample.StarUltrafilters.compactification
order: 10
---
## Statement

There is a homeomorphism from the
[Stone–Čech compactification](../../../glossary/stone-cech-compactification.md)
$\beta X$ onto $K\times 2^J$ whose composite with the canonical map
$X\to\beta X$ is $q\mapsto\lim_q g$.

## Proof

The map induces the topology by definition. Its restriction to the
principal ultrafilters already realizes every first coordinate together
with any prescription of at most $\lambda$ bits, so it has
[full projections up to $\lambda$](../../../theorems/boolean-full-projection-extension.md).
As $K$ is compact
Hausdorff of size at most $\lambda$, the [Stone–Čech theorem for these
projections](../../../theorems/boolean-full-projection-stone-cech.md)
gives the claimed identification. $\blacksquare$
