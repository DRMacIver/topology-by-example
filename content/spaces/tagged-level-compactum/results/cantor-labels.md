---
name: 'A continuous injection on the punctured space'
order: 2
status: lean
lean: TopologyByExample.TaggedLevels.Compactum.injection
---
## Statement

There is a continuous injection from $Y$ into
$2^{\mathbb N}\times 2^{\mathbb N}$, the square of Cantor space.

## Proof

For the first coordinate, label $p_f$ by $e(f)$.
Label a triple $(r,s,k)$ by $s$ followed by zeros, and an unused
natural number by the zero sequence. Any prescribed
initial segment of the label of $p_f$ occurs on all but finitely many
points of $C_f$, since only finitely many of them use shorter words.
This coordinate is continuous.

For the second coordinate, label every tip by the zero sequence and
each natural number $j$ by the sequence with its only $1$ at position
$j$. Each bit is the indicator of a clopen singleton of $Y$, so this
coordinate is continuous too. The second coordinate separates every
natural number from every other point. Distinct tips have distinct
first coordinates. $\blacksquare$
