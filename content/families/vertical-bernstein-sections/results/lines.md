---
name: 'Lines avoiding exceptional points'
order: 24
status: lean
lean: TopologyByExample.VerticalBernstein.line_remainder
---
## Statement

Let $G_0$ be a countable group of motions and $A$ countable.
Delete from $Y$ the set $A$ and all points at which distinct members
of $G_0$ agree, leaving $T$. There is a point of $T$, and on every
complex line through a point of $T$ the trace of $T$ is Bernstein.

## Proof

Choose $u\in H$ at which the members of $G_0$ have distinct values.
This is possible by the Baire theorem, since each
[coincidence set](exceptional.md) is closed with empty interior.
On any complex line through $u$ the coincidences are countable
by one-variable uniqueness. The line meets $B$ at most once.
Its [Bernstein trace](../../bernstein-colors/results/preimage.md)
on $X$ therefore [remains Bernstein](../../bernstein-colors/results/small-deletions.md)
after the deletions. This gives a point of $T$. The same argument
works with any point of $T$ in place of $u$. $\blacksquare$
