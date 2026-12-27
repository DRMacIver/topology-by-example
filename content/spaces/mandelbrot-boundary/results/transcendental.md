---
name: 'Transcendental parameters with two accesses'
status: lean
lean: TopologyByExample.exists_transcendental_mandelbrot_cut_points
order: 13
---
## Statement

There is a closed embedding of $\{0,1\}^{\mathbb N}$ into $\mathbb R$ whose
values are transcendental over $\mathbb Q$ and lie in $B$. Exactly two rays land at
each value and its deletion from $M$ leaves exactly two components.

## Proof

Apply the [Cantor construction](cantor.md) with $D$ the countable set of real algebraic
numbers. Use the [component count](accesses.md) at the selected parameters. $\blacksquare$
