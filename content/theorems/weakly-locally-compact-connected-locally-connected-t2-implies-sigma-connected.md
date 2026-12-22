---
name: 'Closed partitions of locally compact connected spaces'
kind: implication
hypotheses: [weakly-locally-compact, connected, locally-connected, t2]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.LocalCharts.sigma
cross_ids:
  pi-base: [T000486]
---
## Statement

A weakly locally compact, connected, locally connected Hausdorff space is $\sigma$-connected.

## Proof

Suppose a map into the natural numbers has closed fibres. At each point
take a compact neighbourhood and let $U$ be the component of the point in
its interior. Local connectedness makes $U$ open. Its closure is connected
and compact, since the compact neighbourhood is closed. By Sierpiński’s
theorem only one fibre meets this closure. Thus each fibre is open as
well as closed, so connectedness makes the map constant.
$\blacksquare$
