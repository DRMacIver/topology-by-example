---
name: The apex of a layered blade fan
kind: transfer
operator: layered-blade-fan
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [~result.strongly-connected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.dispersion
lean_proof: "⟨fun h ↦ by let := h; exact TopologyByExample.BladeFan.dispersion (X := X) (k := some true), TopologyByExample.BladeFan.not_stronglyConnected (X := X) (k := some true)⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered blade fan](../operators/layered-blade-fan.md) $\Phi_{1}^{\ast}(X)$ is not [strongly connected](../properties/strongly-connected.md). If $X$ is [totally disconnected](../properties/totally-disconnected.md), then $\Phi_{1}^{\ast}(X)$ has a [dispersion point](../properties/has-dispersion-point.md).

## Proof

By the fourth fact in the [description of the fan](../operators/layered-blade-fan.md), $\Phi_{1}^{\ast}(X)$ has the same clopen sets as the cone $K$, which is [path connected](uniform-cone-path-connected.md). So $\Phi_{1}^{\ast}(X)$ is connected. The function that is $0$ at the apex and $t$ at $(y,t)$ is continuous and not constant. So $\Phi_{1}^{\ast}(X)$ is not strongly connected.

Let $X$ be totally disconnected, and let $T$ be a connected subset of $\Phi_{1}^{\ast}(X)$ that does not contain the apex. We show that $T$ has at most one point. The map $(y,t)\mapsto y$ is continuous on the complement of the apex, and $X\times C$ is totally disconnected. So $T$ is contained in one blade $\{y\}\times(0,1]$. Let $z=(y,t)$ be a point of $T$. The set $E$ of all points $(y,s)\ne z$ with $s\ge t/2$ is in $\mathcal J$. So the points of $\Phi_{1}^{\ast}(X)$ of height greater than $t/2$ that are not in $E$ form a neighbourhood of $z$, and it meets $T$ only in $z$. The set $\{z\}$ is also closed. So $T=\{z\}$, because $T$ is connected. $\blacksquare$
