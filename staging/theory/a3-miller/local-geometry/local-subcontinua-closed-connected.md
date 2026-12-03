---
name: Small subcontinua of closed connected sets
kind: general
status: lean
lean: TopologyByExample.MillerTheory.exists_local_subcontinuum
---
## Statement

Let $X$ be a proper metric space and let $B$ be a closed connected subset
containing at least two points. For every $x\in B$ and every neighborhood
$O$ of $x$, there is a compact connected set $R$ containing $x$ and at least
one other point such that $R\subseteq B\cap O$.

## Proof

Choose $y\in B\setminus\{x\}$ and a positive radius $r<d(x,y)$ such that
$\overline B(x,r)\subseteq O$. The set $B\cap\overline B(x,r)$ is compact.
Its component containing $x$ meets the closure of
$X\setminus\overline B(x,r)$ by boundary bumping. More precisely, the
boundary-bumping argument only needs compactness of the part outside the
chosen open set, so it applies even when $B$ itself is unbounded.

This component is closed in the compact set $B\cap\overline B(x,r)$ and
is therefore compact. A point where it meets the closure of the exterior
of the ball cannot lie in $B(x,r)$ and hence differs from $x$. The component
has all the required properties. $\blacksquare$
