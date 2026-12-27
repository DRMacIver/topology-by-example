---
name: 'Single-move tactics as compact-valued maps'
kind: general
concerns: {properties: [metacompact]}
status: lean
lean: TopologyByExample.CompactPoint.tactical_iff_sparse
references:
  - source: qagt-v34n1-p1-clontz
    locator: 'Game 1.1, p. 1 and Definition 1.3, p. 2'
    note: 'For the game and the definition of a tactic. The reformulation as a compact-valued map is proved here directly.'
---
## Statement

K has a winning $1$-tactic in the
[compact-point game](compact-point-game-blocks.md) on $X$ if
and only if there is a compact-valued map $R$ on $X$ such that
every sequence $(p_n)$ satisfying
$$
p_m\notin R(p_n)\qquad(n<m)
$$
is locally finite, in the sense that each point has a
neighbourhood visited at only finitely many indices.

## Proof

*From a map to a tactic.* Play $\varnothing$ initially and
$R(y)$ after each point $y$. Legal plays satisfy the displayed
condition.

*From a tactic to a map.* Take $R(y)$ to be the union of the
initial reply and the reply following $y$. In any sequence as
above, every term after the first avoids the initial reply.
Deleting the first term therefore gives a legal play against the
tactic. It is locally finite, as is the original sequence. $\blacksquare$
