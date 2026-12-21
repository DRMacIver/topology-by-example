---
name: An amalgam over the dyadic rationals
status: lean
lean: TopologyByExample.DyadicDouble.fundamentalGroup
order: 1
---
## Statement

At the orbit of the constant identity function in $Y$, the
fundamental group of $D$ is the amalgamated product of two copies
of $\pi_1(X)$ along $\pi_1(Y)$, with both maps induced by $f$.

## Proof

The open sets $X_i\cup Y$ cover $D$ and meet in $Y$. Each retracts
onto $X_i$ by sending $y$ to the copy of $f(y)$. This retraction is
a homotopy equivalence. Keep each point fixed until the last instant
of the homotopy and then apply the retraction. Continuity at the
last instant follows because every open set containing the image
also contains the original point.

All three sets are path connected, since $X$ and $Y$ are quotients
of the contractible [step function space](../aspherical.md).
Composing the inclusions of $Y$ with the retractions gives $f$ on
both sides. The van Kampen theorem gives the stated amalgam. $\blacksquare$
