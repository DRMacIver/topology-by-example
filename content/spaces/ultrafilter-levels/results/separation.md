---
name: Separating the compact cover games
order: 3
status: lean
lean: TopologyByExample.UltrafilterLevels.separation
references:
  - {source: caruvana-clontz-holshouser-2024-selection, locator: "Questions 6.2 and 6.5"}
---
## Statement

The [tower of free ultrafilters](../index.md) is Markov $k$-Menger
and fails to be $k$-Rothberger.

## Proof

The [Markov strategy](../../../theorems/anticompact-sigma-relatively-compact-implies-markov-k-menger.md)
applies since the space is [anticompact](../anticompact.md)
and [$\sigma$-relatively compact](../sigma-relatively-compact.md).

If the space were $k$-Rothberger, anticompactness would make it
[$\omega$-Rothberger](../../../theorems/anticompact-k-rothberger-implies-omega-rothberger.md)
and hence [Rothberger](../../../theorems/omega-rothberger-implies-rothberger.md),
contradicting [the interval obstruction](../rothberger.md).
$\blacksquare$
