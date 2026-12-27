---
name: 'Simulating a play by selecting late visits to a compact set'
kind: general
concerns: {properties: [compact, metacompact]}
status: lean
lean: TopologyByExample.CompactPoint.Blocks.late
---
## Statement

Suppose the maps $R_i$ and the boundaries come from the
[block construction](compact-point-game-blocks.md) for a winning
strategy. Then every sequence $(p_n)$ satisfying
$$
p_m\notin R_i(p_n)\qquad(i\le n<m)
$$
visits each compact set at only finitely many indices. Call this
the **escape condition** on the maps.

## Proof

Suppose some compact $C$ is visited infinitely often. Construct a
play against the original strategy, maintaining at each boundary
$h$ that some tail of $(p_n)$ avoids $S(h)$. This holds initially
since all terms after $p_0$ avoid $R_0(p_0)$, which contains $K_0$.

Take the index $i$ for $h$. Choose a visit $p_n\in C$ so late
that $n\ge i$ and the tail starting at $n$ avoids $S(h)$.
Play $p_n$ and complete the block. At the resulting boundary
$l$ all terms after $p_n$ avoid
$S(l)\subseteq S(h)\cup R_i(p_n)$.

Iterating gives a legal play with at least one new visit to $C$
in every block. This contradicts the winning condition, since a
compact set is covered by finitely many neighbourhoods with only
finitely many visits. $\blacksquare$
