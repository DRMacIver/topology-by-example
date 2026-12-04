---
value: true
status: lean
lean: TopologyByExample.KModifiedHewittBernsteinTPD.t25Space
---
With the coarser topology $\tau_0$, the space $(X, \tau_0)$ is T₁ and regular by the same expansion argument as for [Hewitt's condensed Bernstein TPD corkscrew](../hewitt-bernstein-tpd/regular.md), which does not depend on the choice of attachment map $\Gamma$. Since [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [T₁ spaces are T₀](../../theorems/t1-implies-t0.md), $(X, \tau_0)$ is Urysohn.

The identity map $(X, \tau_K) \to (X, \tau_0)$ is continuous because every $\tau_0$-open set $V = V \cup (\emptyset \setminus A)$ is $\tau_K$-open. Given distinct points $x, y \in X$, choose $\tau_0$-open neighbourhoods $U$ of $x$ and $V$ of $y$ whose $\tau_0$-closures are disjoint. Both $U$ and $V$ remain $\tau_K$-open neighbourhoods of $x$ and $y$, and their $\tau_K$-closures are contained in their $\tau_0$-closures, hence are disjoint. Thus $(X, \tau_K)$ is Urysohn. $\blacksquare$
