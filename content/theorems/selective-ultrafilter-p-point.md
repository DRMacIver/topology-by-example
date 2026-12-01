---
name: Selective ultrafilters are P-points of the remainder
kind: general
status: lean
lean: TopologyByExample.UltrafilterProperties.IsSelective.isPPoint
references:
- source: blass-rupprecht-ultrafilters
  locator: Definition 30 and the following discussion, pp. 16–17
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

A free [selective ultrafilter](selective-ultrafilter-finite-partitions.md) is
a P-point of $\mathbb N^*$: every countable intersection of its neighbourhoods
is again a neighbourhood.

## Proof

Refine each neighbourhood to a basic clopen set $A_n^*$, where
$A_n$ belongs to the ultrafilter. Selectivity supplies a member $H$ such that
$H\setminus A_n$ is finite for every $n$. Consequently
$H^*\subseteq A_n^*$ for every $n$. The basic neighbourhood $H^*$ therefore
lies in the original intersection. $\blacksquare$
