---
name: "Khalimsky topology on $\\omega_1$"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KhalimskyOmegaOneOpen
  module: TopologyByExample.Spaces.KhalimskyOmegaOneOpen
forms:
  subject: 'the Khalimsky topology on $\omega_1$'
---
## Definition

Call a countable ordinal $\alpha$ *odd* if $\alpha = 2\cdot\gamma + 1$ for some ordinal $\gamma$, and *even* otherwise. So $0$ and all limit ordinals are even, and $\alpha + 1$ has the opposite parity to $\alpha$. The **Khalimsky topology on $\omega_1$** is the topology on the set $\omega_1$ of countable ordinals in which a set $U$ is open if and only if every even $\alpha \in U$ satisfies

- $\alpha + 1 \in U$,
- $\beta \in U$ whenever $\alpha = \beta + 1$, and
- $(\beta, \alpha) \subseteq U$ for some $\beta < \alpha$, if $\alpha$ is a nonzero limit ordinal.

No condition is imposed at odd ordinals, so every odd ordinal is an isolated point. This is the open subspace $\omega_1 = (\omega_1 + 1) \setminus \{\omega_1\}$ of the [Khalimsky topology on $\omega_1 + 1$](../khalimsky-omega-one/index.md).

## Description

The least neighbourhood of an odd ordinal is the point itself, that of an even successor $\beta + 1$ is $\{\beta, \beta + 1, \beta + 2\}$, and that of $0$ is $\{0, 1\}$. The neighbourhoods of a limit ordinal $\lambda$ are the sets containing $(\beta, \lambda] \cup \{\lambda + 1\}$ for some even $\beta < \lambda$. Countably many of these form a neighbourhood base, so the space is [first countable](first-countable.md).

The topology is coarser than the order topology of $\omega_1$, because every successor ordinal is isolated in the order topology. So the space is a continuous image of $\omega_1$. Hence it is [countably compact](countably-compact.md), and every initial segment $[0, \alpha]$ is compact. An initial segment $[0, \alpha]$ is open when $\alpha$ is odd and closed when $\alpha$ is even, so every point has a compact closed neighbourhood and the space is [locally relatively compact](locally-relatively-compact.md). The initial segments $[0, \alpha]$ with $\alpha$ odd form an open cover with no countable subcover, since a countable set of countable ordinals is bounded. So the space is [not Lindelöf](lindelof.md).

The space is [connected](connected.md): it is the union of the connected initial segments $[0, \alpha]$, all containing $0$. It is also [locally connected](locally-connected.md) and [scattered](scattered.md). Since [connected, locally connected, scattered spaces are strongly connected](../../theorems/connected-locally-connected-scattered-implies-strongly-connected.md), it is strongly connected. Since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md), it is T₀. The point $1$ is isolated, and every open set containing $0$ contains $1$. So $0$ lies in the closure of $\{1\}$ but $1$ does not lie in the closure of $\{0\}$, and the space is [not R₀](r0.md).
