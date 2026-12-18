---
name: Coherent products with the Khalimsky fan
kind: general
status: lean
lean: TopologyByExample.coherentSpace_prod_khalimskyFan
concerns:
  spaces: [khalimsky-fan]
  properties: [coherent, alexandrov]
---
## Statement

If $Y$ is a [coherent](../properties/coherent.md)
[Alexandrov](../properties/alexandrov.md) space and $F$ is the
[Khalimsky fan](../spaces/khalimsky-fan/index.md), then $F\times Y$
is coherent.

## Proof

Every point of $F$ other than the tip has a finite neighbourhood.
A nonprincipal ultrafilter contains no finite set, so its only
possible limit is the tip. A principal ultrafilter converges to
its generating point, which lies in every neighbourhood of every
limit of the ultrafilter. Thus the fan satisfies the
[ultrafilter criterion for coherence of products](product-coherent-directed-limits.md).
$\blacksquare$
