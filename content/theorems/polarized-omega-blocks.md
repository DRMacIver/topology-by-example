---
name: 'Polarized partitions split finite blocks'
kind: general
concerns:
  properties: [omega-menger]
status: lean
lean: TopologyByExample.PolarizedCovers.Polarized.splits
---
## Statement

If $X$ has the [polarized partition relation](polarized-omega-covers.md)
for $\omega$-covers, then $X$ splits finite blocks.

## Proof

Let $\mathcal U=\bigcup_n\mathcal M_n$ be an $\omega$-cover with
each $\mathcal M_n$ finite. Assign to each $U\in\mathcal U$ one index
$f(U)$ with $U\in\mathcal M_{f(U)}$. Color a pair $(U,V)$ of members
of $\mathcal U$ by whether $f(U)<f(V)$, $f(U)>f(V)$ or $f(U)=f(V)$.
Choose $\omega$-subcovers $\mathcal A,\mathcal B$ giving a rectangle
with at most two colors.

The indices of each subcover are unbounded. Indeed, a finite family
of proper sets cannot be an $\omega$-cover, as we can take a point
outside each of its members to obtain a finite set missed by all.
Thus both strict colors occur on the rectangle, leaving no room for
equality. The indices $f[\mathcal A]$ give one part of the split.
Their complement contains $f[\mathcal B]$, so the blocks on each
side together form an $\omega$-cover. $\blacksquare$
