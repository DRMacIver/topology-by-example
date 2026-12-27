---
name: 'Clopen direction tails'
order: 4
status: lean
lean: TopologyByExample.SplitSequences.Data.ray_clopen
---
## Statement

Each $L(d,k)$ is clopen.

## Proof

The tail is open and its traces on cells are clopen.
At a tip take a cutoff past the at most one cell in that row
used by $d$. For the limit of another direction $e$ take a
cutoff beyond which $P(e,n)$ and $P(d,n)$ are disjoint.
These neighbourhoods miss the given tail. $\blacksquare$
