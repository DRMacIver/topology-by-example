---
name: σ-discrete Baire spaces with open orbits are Alexandrov
kind: implication
hypotheses: [open-orbits, baire, sigma-discrete]
conclusion: alexandrov
status: lean
lean: TopologyByExample.OpenOrbitsSpace.alexandrov_of_baire_sigmaDiscrete
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md)
is [Alexandrov](../properties/alexandrov.md).

## Proof

Write $X=\bigcup_n D_n$ with each $D_n$ discrete. The closures of
these sets cover $X$. For each $x\in X$, its orbit
[meets the interior of one of these closures](open-orbits-baire-closed-cover.md).
Since the orbit is open, it contains a point
$d\in D_n\cap\operatorname{int}\overline{D_n}$ for some $n$.

Choose an open neighbourhood $V$ of $d$ meeting $D_n$ only at $d$.
Then $V\cap\operatorname{int}\overline{D_n}$ is an open neighbourhood
of $d$ in which $\{d\}$ is dense. Hence $d$ lies in the interior of
its own closure. Moving $d$ to $x$ by a homeomorphism gives
$x\in\operatorname{int}\overline{\{x\}}$.

Each closed set contains the closure of each of its points, so it is
open. By complementation every open set is closed. This gives a
[partition topology](../properties/partition-topology.md), which is
[Alexandrov](partition-topology-implies-alexandrov.md). $\blacksquare$
