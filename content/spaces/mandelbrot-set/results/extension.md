---
name: 'Extension of maps into the Mandelbrot set'
status: lean
lean: TopologyByExample.MandelbrotSet.tietzeExtension
order: 6
---
## Statement

For any normal space $X$ and closed $A\subseteq X$, every continuous $g:A\to M$ has a continuous extension $X\to M$.

## Proof

Apply the Tietze extension theorem to the two real coordinates of $g$ separately.
This gives a map into the plane. Composing it with the [retraction](retraction.md)
preserves all its values on $A$. $\blacksquare$
