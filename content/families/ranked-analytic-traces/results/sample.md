---
name: 'Moving a countable sample'
order: 27
status: lean
lean: TopologyByExample.RankedTrace.move_sample
---
## Statement

Let $S\subseteq\mathbb R$ be dense on a nonempty ordinary open
set $U$, so $U\subseteq\overline S$. Given a point $t$ and a
countable set $T$, some motion $g$ maps $t$ into $U$ and satisfies
$g[T\cup\{t\}]\cap U\subseteq S$.

## Proof

Take countably many translates of $T\cup\{t\}$ so that the images
of $t$ are dense. The set $S\cup U^c$ is dense. Choose a countable
subset of it dense in the line. By [analytic interpolation](interpolation.md)
a motion takes the union of the translates onto this subset.
Some translated centre goes into $U$. Compose the chosen translation
with that motion. $\blacksquare$
