---
value: true
status: lean
lean: TopologyByExample.KModifiedHewittCorkscrew.t25Space
---
With the coarser topology $\tau_0$, the space $(X, \tau_0)$ is T₁ and regular by the same expansion argument as for [Hewitt's condensed Bernstein–Niemytzki corkscrew](../hewitt-condensed-bernstein-niemytzki/regular.md) (which does not depend on the choice of attachment map $\Gamma$). Since [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [T₁ spaces are T₀](../../theorems/t1-implies-t0.md), $(X, \tau_0)$ is Urysohn.

Because $\tau_K$ is finer than $\tau_0$, the identity map $(X, \tau_K) \to (X, \tau_0)$ is continuous. For any distinct $x, y \in X$, choose disjoint $\tau_0$-closed $\tau_0$-neighbourhoods $F_x, F_y$ of $x$ and $y$; they remain $\tau_K$-closed $\tau_K$-neighbourhoods of $x$ and $y$, so $(X, \tau_K)$ is Urysohn. $\blacksquare$
