---
name: 'Projection of a decreasing closed family'
order: 17
when: [rich]
status: lean
lean: TopologyByExample.TwinPatches.System.Rich.decreasing
---
## Statement

Let the system be rich. For decreasing closed sets $F_n$ in $X$
with empty intersection, $\bigcap_n\overline{p[F_n]}$ is countable.

## Proof

Otherwise choose a [countable sample](sampling.md) in each
$F_n$ with the same projected closure. With arbitrary binary
labels the request is eligible. The $n$th selected term on the
first side lies in $F_{k_n}\subseteq F_n$ since $k_n\ge n$.
The limit belongs to every closed $F_n$, a contradiction. $\blacksquare$
