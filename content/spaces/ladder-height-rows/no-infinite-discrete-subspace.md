---
value: true
status: lean
lean: TopologyByExample.LadderHeights.noInfiniteDiscrete
---
## Proof

Let $D$ be discrete. It meets each [row](index.md) at most once,
since a neighbourhood of the higher of two points in a row must contain
the lower one.

Each $D\cap C_\delta$ is finite. Indeed, if the intersection is nonempty,
choose one of its points and an open neighbourhood isolating it in $D$.
All the other points of the intersection lie in finitely many rows and
finitely many $C_\beta$ with $\beta\ne\delta$. Each such $C_\beta$ meets
$C_\delta$ in only finitely many rows.

If $D$ is nonempty, use an isolating neighbourhood of any of its points
to cover the rest by finitely many rows and finitely many $C_\delta$.
It follows that $D$ is finite. $\blacksquare$
