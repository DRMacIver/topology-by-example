---
name: Minimal points in $T_D$ monotone convergence spaces with finitely many orbits
kind: general
concerns:
  properties: [t-d, d-space, finitely-many-orbits]
status: lean
lean: TopologyByExample.LocallyClosedOrbits.minimal
---
## Statement

In a [$T_D$](../properties/t-d.md) [$d$-space](../properties/d-space.md)
with [finitely many orbits](../properties/finitely-many-orbits.md),
every nonempty subset has a minimal element for the specialisation
order $x\le y$ defined by $x\in\overline{\{y\}}$.

## Proof

A nonempty directed set $D$ has a supremum $s$ in its closure.
By local closedness of $\{s\}$, some open neighbourhood of $s$
meets $\overline{\{s\}}$ only at $s$. It meets $D$, which lies
in $\overline{\{s\}}$, so $s\in D$.

If $x\le h(x)$ for a homeomorphism $h$, the forward iterates of
$x$ form an increasing sequence. By the preceding argument some
$h^n(x)$ is its greatest term. Hence $h^n(x)=h^{n+1}(x)$ and
$x=h(x)$.

Every orbit is therefore an antichain. A strict descent in a
nonempty subset visits each orbit at most once, so after finitely
many steps it must reach a minimal point. $\blacksquare$
