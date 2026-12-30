---
name: The closed rows and the isolated points
order: 1
status: lean
lean: TopologyByExample.SplitRows.structure_of_extension
---
## Statement

The tagged pairs embed as a closed subspace of $X$, with countable
dense complement consisting of isolated points.

## Proof

The fibre over $p$ is a copy of $T$ and is closed. Each ordinary
point of $A$ is isolated and supports just one point of $X$, so the
complement of this fibre is countable and open discrete.

An open rectangle at $(t,p)$ restricts the first coordinate to a
neighbourhood of $t$, which contains some $d_k$. Infinitely many columns
carry this label, and the neighbourhood of $p$ contains a tail of
all but finitely many columns. Thus the rectangle meets the complement. $\blacksquare$
