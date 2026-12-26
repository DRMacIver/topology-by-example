---
name: The local bases
status: lean
lean: TopologyByExample.SouslinDowker.Point.basis
---
## Statement

At each $p$, the sets $U(p,m)$ for $m\in\mathbb N$ form a local base.

## Proof

The [block argument](blocks.md) shows by induction that every point of
$U(p,m)$ has one of its own basic sets contained there. Hence $U(p,m)$
is open. By definition every open set containing $p$ contains some
$U(p,m)$. $\blacksquare$
