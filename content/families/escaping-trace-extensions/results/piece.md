---
name: 'Compact neighbourhoods above compact sets'
order: 13
status: lean
lean: TopologyByExample.EscapingTraces.Data.compact_piece
---
## Statement

If $K\subseteq X$ is compact and $B\in\mathcal B$ lies in $K$,
then $K\cup P(B,k)$ is compact in $Y$ for every $k$.

## Proof

An ultrafilter containing $K$ has a limit in $K$ by compactness.
Thus no escaping $p_i$ contains $B$. The set in question lies in the
[intermediate integer extension](core.md), where it is a
[compact piece](../../moore-trace-extensions/results/piece.md). $\blacksquare$
