---
name: 'Lifting a basic subset of a compact set'
order: 10
status: lean
lean: TopologyByExample.MooreTraces.Data.compact_piece
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.6–4.7, p. 154'
---
## Statement

For every compact $K\subseteq X$, every $B\in\mathcal B$
contained in $K$ and every $k\in\mathbb N$, the set
$K\cup B^k$ is compact in $Y$.

## Proof

Given an open cover, choose at each point of $K$ a lifted
basic neighbourhood inside a member of the cover.
Finitely many $C_i^{k_i}$ cover $K$.
Then $B\subseteq K\subseteq\bigcup_i C_i$.
The finite cover condition puts all but finitely many
members of $A_B$ in $\bigcup_i A_{C_i}$.
The finitely many cutoffs discard only finitely many more.
Hence the chosen cover members leave at most finitely
many points to cover. $\blacksquare$
