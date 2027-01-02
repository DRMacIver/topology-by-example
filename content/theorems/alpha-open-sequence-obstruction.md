---
name: 'Nondivergent finite fibres over a convergent sequence force $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1, compact, t2]
status: lean
lean: TopologyByExample.Alpha.one_of_nondivergent
---
## Statement

Let $f:X\to\mathbb N\cup\{\infty\}$ be an open continuous map
from a compact Hausdorff space to an ordinary convergent sequence.
Assume each $f^{-1}\{n\}$ has positive finite size $m_n$.
If the $m_n$ do not tend to infinity then $X$ has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

If $f^{-1}\{\infty\}$ is infinite, take $k$ distinct points in it
and separate them by pairwise disjoint open neighbourhoods.
The images of these neighbourhoods are open sets containing
$\infty$. Their intersection contains all but finitely many $n$.
For every such $n$ the fibre contains at least $k$ points.
Since $k$ was arbitrary, $m_n\to\infty$, contrary to hypothesis.

Thus all fibres are finite. The map is closed by compactness, so
the [compact fibre lifting theorem](alpha-compact-fibre-lift.md)
applies with $\alpha_1$ on the convergent sequence. $\blacksquare$

This is [sharp for every diverging sequence of sizes](alpha-open-sequence-threshold.md).
