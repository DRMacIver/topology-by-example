---
name: 'Regular subspaces are nowhere dense'
order: 29
status: lean
lean: TopologyByExample.RankedTrace.regular_nowhere
when: [continuous, noncompact]
---
## Statement

Every regular subspace of $L(r)$ is nowhere dense in the ordinary line.

## Proof

Suppose $S$ is regular and ordinarily dense on a nonempty ordinary
open set $U$. Fix a closed $F\subseteq X$ and a
[missing limit](defect.md) $t$ of $e[r[F]]$. Take a countable
$T\subseteq e[r[F]]$ with $t\in\overline T$ in the ordinary topology.
[Move the sample](sample.md) so that $g(t)\in S\cap U$ and
$g[T]\cap U\subseteq S$.

The complement of $j_g[F]$ in the extension is open and contains $g(t)$.
On $S$ it must contain a
[relative ordinary neighbourhood](relative.md) of $g(t)$.
This is impossible since $g[T]\cap U$ accumulates there and lies in
$j_g[F]$. $\blacksquare$
