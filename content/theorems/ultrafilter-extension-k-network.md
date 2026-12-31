---
name: 'An ultrafilter closed extension has a countable $k$-network iff the original space does'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [countable-k-network]
status: lean
lean: TopologyByExample.CantorUltrafilter.network_iff
---
## Statement

The [ultrafilter attachment](../operators/ultrafilter-attachment.md)
$E=R\sqcup\mathbb N$ with every point of $R$ marked has a
[countable $k$-network](../properties/countable-k-network.md)
exactly when $R$ does.

## Proof

*From $E$ to $R$.* Restrict the network to the subspace.

*From $R$ to $E$.* The copy of $R$ is closed, and
[each compact subset](ultrafilter-extension-compacta.md) of $E$
meets $\mathbb N$ in a finite set. Apply the
[finite trace test](countable-k-network-finite-traces.md). $\blacksquare$
