---
name: Under $\diamondsuit_{\mathrm{stat}}$, countably paracompact submetacompact spaces of countable tightness and density at most $\mathfrak c$ are meta-Lindelöf
kind: implication
hypotheses: [countably-paracompact, submetacompact, countable-tightness, density-at-most-c]
conclusion: meta-lindelof
axioms: [diamond-for-stationary-systems]
status: lean
lean: TopologyByExample.DiamondCovers.meta_of_tight
---
## Statement

Assume [diamond for stationary systems](../axioms/diamond-for-stationary-systems.md).
Every [countably paracompact](../properties/countably-paracompact.md),
[submetacompact](../properties/submetacompact.md) space of
[countable tightness](../properties/countable-tightness.md) and
[density at most the continuum](../properties/density-at-most-c.md)
is [meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

The empty space satisfies the conclusion. Otherwise, since diamond
[implies GCH](diamond-stat-implies-gch.md), choose a dense family
$(d_\beta)_{\beta<\omega_1}$, allowing repetitions. Put
$D_\delta=\{d_\beta:\beta<\delta\}$. By countable tightness each point
lies in $\overline{D_\delta}$ for some $\delta<\omega_1$, since a
countable subset of $\omega_1$ is bounded.

Apply the [expansion argument for countable $\pi$-character](gch-diamond-stat-countably-paracompact-submetacompact-implies-meta-lindelof.md).
In that proof the size bound for discrete closed families and the
construction of open expansions $W_\alpha$ point-countable on the
dense family precede the use of $\pi$-character. For $x\in\overline{D_\delta}$,
each $W_\alpha$ containing $x$ meets $D_\delta$. Each member of this
countable set belongs to only countably many $W_\alpha$. Thus the
expansions are point-countable on all of $X$. Applying them successively
to the closed sets of points of bounded order in each refining cover,
as in the same argument, gives a point-countable open refinement. $\blacksquare$
