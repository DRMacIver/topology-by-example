---
name: Not homeomorphic to the real line
status: lean
lean: TopologyByExample.Plane.isEmpty_homeomorph_real
order: 2
---
## Statement

The plane $\mathbb{R}^2$ is not homeomorphic to the real line.

## Proof

Let $h : \mathbb{R}^2 \to \mathbb{R}$ be a homeomorphism and let $p = (0, 0)$.
Then $h$ maps $\mathbb{R}^2 \setminus \{p\}$ onto $\mathbb{R} \setminus \{h(p)\}$.
The set $\mathbb{R}^2 \setminus \{p\}$ is
[path connected](punctured-plane-path-connected.md), so it is not the union of
two disjoint nonempty sets open in it, since
[path connected spaces are connected](../../../theorems/path-connected-implies-connected.md), and neither is its continuous image
$\mathbb{R} \setminus \{h(p)\}$. But this set contains $h(p) - 1$ and
$h(p) + 1$ and not $h(p)$, so it is such a union, by the theorem that
[the connected subsets of the real line are its intervals](../../real-line/results/connected-subsets.md).
This is a contradiction. $\blacksquare$
