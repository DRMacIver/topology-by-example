---
name: Paths through generic points
kind: implication
hypotheses: [countably-many-regular-open-sets, quasi-sober]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.locallyPathConnected_of_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [locally path connected](../properties/locally-path-connected.md).

## Proof

Fix $x$ in an open set $U$. There are
[finitely many irreducible components](finite-regular-open-algebra.md),
each closed. Remove from $U$ all the components missing $x$ to obtain
an open neighbourhood $V$ of $x$.

For $y\in V$, choose an irreducible component containing $y$. It also
contains $x$. By quasi-sobriety this component is $\overline{\{p\}}$
for some $p$. Every open neighbourhood of either $x$ or $y$ contains
$p$, so in particular $p\in V$. The map $[0,1]\to V$ taking $0$ to
$x$, $1$ to $y$ and all other points to $p$ is continuous. Indeed,
the inverse image of any open set is either empty or contains
$(0,1)$ and hence is open in $[0,1]$. Thus $V$ is path connected.
$\blacksquare$
