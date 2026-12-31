---
name: 'Coherent $T_1$ spaces with a finite bound on simultaneous limits have unique sequential limits'
kind: general
concerns:
  properties: [t1, coherent, unique-sequential-limits]
status: lean
lean: TopologyByExample.WeakLimits.Bounded.unique
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$T_1$](../properties/t1.md) space. Suppose there is a natural number $m$ such that no
infinite subset converges to $m$ distinct points, in the sense that each neighbourhood of the point misses only finitely
many members of the subset. Then $X$ has
[unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

Suppose a sequence converges to distinct $a$ and $b$. Its range $S$
is infinite since a convergent sequence with finite range is eventually
constant in a $T_1$ space. Every $B\subseteq S$ gives two compact sets
$B\cup\{a\}$ and $B\cup\{b\}$. Their intersection is $B$, so coherence
gives compactness of $B$.

Thus $S$ is Noetherian and has an infinite subset carrying the
cofinite topology, by the
[Noetherian subset argument](coherent-totally-disconnected-implies-unique-sequential-limits.md).
That subset converges to every one of its points, contradicting the
finite bound. $\blacksquare$
