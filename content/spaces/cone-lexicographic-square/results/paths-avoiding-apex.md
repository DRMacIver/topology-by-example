---
name: Paths avoiding the apex keep their first coordinate
status: lean
lean: TopologyByExample.ConeLexicographicSquare.fst_eq_of_joinedIn
order: 2
---
## Statement

Let $((a, b), s)$ and $((c, d), t)$ be points of $Z = L \times [0, 1)$ that are
joined by a path in $K$ not passing through the apex. Then $a = c$.

## Proof

The path takes its values in $Z$, whose topology as a subspace of $K$ is its own,
so it is a path in $Z$. Following it by the continuous projection $Z \to L$ gives a
path in $L$ from $(a, b)$ to $(c, d)$. So $a = c$, since in the lexicographic
square
[two points are joined by a path only if they have the same first coordinate](../../lexicographic-square/results/joined-iff-same-first-coordinate.md).
$\blacksquare$
