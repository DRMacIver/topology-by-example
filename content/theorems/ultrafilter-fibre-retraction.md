---
name: A fibre invisible to maps into Hausdorff spaces
kind: general
concerns:
  properties: [t2, extremally-disconnected]
status: lean
lean: TopologyByExample.UltrafilterFibre.no_retraction
---
## Statement

For any ultrafilter $p$ on $\mathbb N$ and any Hausdorff space
$X$ with at least two points, the copy of $X$ in the
[ultrafilter extension](ultrafilter-fibre.md) $E_p(X)$
is not a retract.

## Proof

Any two points of the fibre have intersecting neighbourhoods,
since the traces of those neighbourhoods on $\mathbb N$ both
belong to $p$. A continuous map to a Hausdorff space must send
the points to the same value. In particular no such map to $X$
can be the identity on $X$. $\blacksquare$
