---
name: 'Not homeomorphic to the real line or to $[0, 1]$'
status: lean
lean: TopologyByExample.HalfOpenInterval.not_homeomorphic
order: 3
---
## Statement

The interval $J = [0, 1)$ is not homeomorphic to the real line, and it is not
homeomorphic to the unit interval $I = [0, 1]$.

## Proof

*Not homeomorphic to $\mathbb{R}$.* Let $h : J \to \mathbb{R}$ be a
homeomorphism. Then $h$ maps $J \setminus \{0\} = (0, 1)$ onto
$\mathbb{R} \setminus \{h(0)\}$. The interval $(0, 1)$ is not the union of two
disjoint nonempty sets open in it, since it contains $[a, b]$ whenever it
contains $a$ and $b$, by the theorem that
[the connected subsets of the real line are its intervals](../../real-line/results/connected-subsets.md).
A continuous image of such a set is again such a set. But
$\mathbb{R} \setminus \{h(0)\}$ contains $h(0) - 1$ and $h(0) + 1$ and not
$h(0)$, so by the same theorem it is the union of two disjoint nonempty sets
open in it. This is a contradiction.

*Not homeomorphic to $I$.* The interval $I$ is compact, and $J$ is
[not compact](../compact.md). $\blacksquare$
