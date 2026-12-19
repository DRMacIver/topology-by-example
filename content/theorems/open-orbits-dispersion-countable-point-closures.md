---
name: Countable dispersion and open homeomorphism orbits give countable point closures
kind: general
concerns:
  properties: [open-orbits, has-countable-dispersion-set, has-closed-point]
status: lean
lean: TopologyByExample.OrbitCompactClosures.countable_closure
---
## Statement

Let $X$ have [open homeomorphism orbits](../properties/open-orbits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $\overline{\{x\}}$ is countable for every $x\in X$.

## Proof

Let $D$ be a countable dispersion set. For $y\notin D$ the closure of
$\{y\}$ lies in $D\cup\{y\}$, since the totally disconnected subspace
$X\setminus D$ is [T₁](totally-disconnected-implies-t1.md).

The orbit of $x$ is clopen, so it contains $\overline{\{x\}}$.
If this orbit lies in $D$ the conclusion follows. Otherwise a
homeomorphism carries $x$ to some $y\notin D$ and hence carries
$\overline{\{x\}}$ onto the countable set $\overline{\{y\}}$. $\blacksquare$
