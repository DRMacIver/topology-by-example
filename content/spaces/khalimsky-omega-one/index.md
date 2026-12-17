---
name: 'Khalimsky topology on $\omega_1 + 1$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KhalimskyOmegaOne
  module: TopologyByExample.Spaces.KhalimskyOmegaOne
forms:
  subject: 'the Khalimsky topology on $\omega_1 + 1$'
---
## Definition

Let $\omega_1$ be the set of countable ordinals with its well-order $<$, and let $X = \omega_1 + 1 = \omega_1 \cup \{\omega_1\}$ with $\alpha < \omega_1$ for all $\alpha \in \omega_1$. Every countable ordinal $\alpha \in \omega_1$ writes uniquely as $\alpha = 2 \cdot \gamma + r$ with $r \in \{0, 1\}$; call $\alpha$ *odd* if $r = 1$ and *even* if $r = 0$. In particular $0$ and every limit ordinal are even, and $\alpha + 1$ has the opposite parity to $\alpha$.

The **Khalimsky topology on $\omega_1 + 1$** is the topology on $X$ in which a subset $U \subseteq X$ is open if and only if:

1. if $\omega_1 \in U$, then there is $\beta \in \omega_1$ such that $\{\gamma \in \omega_1 : \beta < \gamma\} \subseteq U$; and
2. for every even $\alpha \in \omega_1$ with $\alpha \in U$,
   - $\alpha + 1 \in U$,
   - if $\alpha = \beta + 1$ is a successor ordinal, then $\beta \in U$, and
   - if $\alpha$ is a nonzero limit ordinal, then there is $\beta < \alpha$ such that $\{\gamma \in \omega_1 : \beta < \gamma < \alpha\} \subseteq U$.

No condition is imposed at odd ordinals, so $\{\alpha\}$ is open for every odd $\alpha \in \omega_1$. This family contains $\emptyset$ and $X$, is closed under arbitrary unions (witnesses pass from a member containing the point), and is closed under finite intersections (taking the maximum of the witnesses $\beta_1, \beta_2$ at $\omega_1$ and at limit ordinals), so it is a topology on $X$.

For $\alpha \in \omega_1$, write $S(\alpha) = \{\gamma \in \omega_1 : \gamma \le \alpha\}$, $T(\alpha) = \{\gamma \in \omega_1 : \alpha < \gamma\} \cup \{\omega_1\}$, and, for $\beta < \alpha$, $(\beta, \alpha] = \{\gamma \in \omega_1 : \beta < \gamma \le \alpha\}$. By the definition above, $S(\alpha)$ is open whenever $\alpha$ is odd, $T(\beta)$ is open whenever $\beta$ is even, and $\{\alpha\}$ is closed whenever $\alpha$ is even or $\alpha = \omega_1$.

## Description

The Khalimsky topology on $\omega_1 + 1$ is [connected](connected.md), [locally connected](locally-connected.md), [scattered](scattered.md), and [countably compact](countably-compact.md), yet [not normal](normal.md), [not path connected](path-connected.md), [not biconnected](biconnected.md), and [not totally path disconnected](totally-path-disconnected.md).

Since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md), it is T₀. Since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md) and $X$ is connected with more than one point, it is not T₁ (hence neither Hausdorff nor regular). Because [connected, locally connected, scattered spaces are strongly connected](../../theorems/connected-locally-connected-scattered-implies-strongly-connected.md), it is strongly connected. Because $X$ is connected and not path connected, it is not locally path connected (since [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md)), hence not injectively path connected or locally injectively path connected. Since [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), it is countably metacompact.
