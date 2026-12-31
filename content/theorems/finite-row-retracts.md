---
name: Nonsingleton retracts for finite row complements are the sets meeting as many rows as the whole space
kind: general
concerns:
  properties: [closed-retracts]
status: lean
lean: TopologyByExample.FiniteRows.Rows.retract_iff
---
## Statement

Let $X$ have the [topology of finite row complements](finite-row-complements.md)
with infinitely many occupied rows. A subset $S$ with at least two points
is a [retract](../properties/closed-retracts.md) exactly when it meets
as many rows as $X$ does.

## Proof

Write $p$ for the labelling map. Suppose $r\colon X\to S$ retracts onto
$S$. Then $p[S]$ is infinite. Otherwise every subset of $S$ is discrete
and closed in $X$. Splitting $S$ into two nonempty parts and taking
preimages would express $X$ as the union of two proper closed sets.
Both would meet only finitely many rows, but infinitely many rows are
occupied.

For each $i\in p[S]$ the preimage of the $i$th row under $r$ is proper
and closed, hence meets only finitely many rows. These preimages cover
$X$. Since $p[S]$ is infinite, $|p[X]|\le |p[S]|$, giving equality.

Conversely, choose an injection $e\colon p[X]\to p[S]$ and one point
$a_j\in S$ in each row $j\in p[S]$. Fix $S$ pointwise and send
$x\notin S$ to $a_{e(p(x))}$. For any proper closed set $C$, its preimage
meets rows only in $p[C]\cup e^{-1}[p[C]]$, a finite set. Thus the
retraction is continuous. $\blacksquare$
