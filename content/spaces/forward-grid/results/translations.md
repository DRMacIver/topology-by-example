---
name: Compact-open convergence of factorial translations
status: lean
lean: TopologyByExample.ForwardGrid.forward_limit
order: 2
---
## Statement

On the [grid with the forward topology](../index.md), the homeomorphisms
$T_{n!}$ converge to the identity in the compact-open topology.

## Proof

Each $T_d$ is a [homeomorphism of the original grid](../../kannan-grid/results/self-maps.md)
with inverse $T_{-d}$. The translations commute, so inverse images of
basic open sets in the forward topology are again basic open sets.

Suppose a compact set $C$ lies in an open set $U$. Cover $C$ by
finitely many basic open sets contained in $U$. For all sufficiently
large $n$, the map $T_{n!}$ sends each of these sets into itself.
Thus $T_{n!}(C)\subseteq U$ eventually, as required. $\blacksquare$
