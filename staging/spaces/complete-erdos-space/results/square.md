---
name: A homeomorphism with the square
status: lean
lean: TopologyByExample.CompleteErdos.squareHomeomorph
references:
- source: erdos-1940
  locator: p. 734
---
## Statement

The map
$$x\longmapsto ((x_{2i})_{i\in\mathbb N},(x_{2i+1})_{i\in\mathbb N})$$
is a homeomorphism $E_c\to E_c\times E_c$.

## Proof

Its inverse interleaves the coordinates of the two sequences. Both operations preserve the allowed coordinate set and square summability. Coordinate restriction does not increase the norm, so the forward map is continuous. If $w$ interleaves $u$ and $v$, then
$$\|w\|_2^2=\|u\|_2^2+\|v\|_2^2,$$
whence $\|w\|_2\leq2\max(\|u\|_2,\|v\|_2)$. Applying this estimate to differences proves continuity of the inverse. $\blacksquare$
