---
name: '$[0, \omega_1]$ with its endpoint doubled'
aliases: ['$\omega_1 + 1$ with its endpoint doubled']
cross_ids:
  pi-base: S000037
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OmegaOnePlusOneDoubledEndpoint"
  module: TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
forms:
  subject: 'the space $[0, \omega_1]$ with its endpoint doubled'
---
## Definition

Let $[0, \omega_1]$ be the [closed ordinal space](../omega-one-plus-one/index.md) of ordinals at most
the first uncountable ordinal $\omega_1$. Take two copies $[0, \omega_1] \times \{0\}$ and
$[0, \omega_1] \times \{1\}$, give their union the topology of the disjoint sum, and identify
$(\alpha, 0)$ with $(\alpha, 1)$ whenever $\alpha < \omega_1$. The space $X$ is the quotient. Write
$[\alpha, k]$ for the class of $(\alpha, k)$. A countable ordinal $\alpha$ gives a single point
$\alpha$ of $X$, and $\omega_1$ gives the two *top points* $\omega_1 = [\omega_1, 0]$ and
$\omega_1' = [\omega_1, 1]$.

For $k \in \{0, 1\}$ write $\varphi_k(\alpha) = [\alpha, k]$. A set $U \subseteq X$ is open exactly
when $\varphi_0^{-1}(U)$ and $\varphi_1^{-1}(U)$ are open in $[0, \omega_1]$. Equivalently, the
countable ordinals have their usual neighbourhoods in $[0, \omega_1]$, and the sets
$$\{\omega_1\} \cup \{s : \beta < s < \omega_1\}, \qquad \{\omega_1'\} \cup \{s : \beta < s < \omega_1\},
\qquad \beta < \omega_1,$$
form neighbourhood bases at the two top points, since the tails $\{s : \beta < s \le \omega_1\}$ form
a neighbourhood base at $\omega_1$ in $[0, \omega_1]$.

Each map $\varphi_k$ is a homeomorphism of $[0, \omega_1]$ onto the open set obtained from $X$ by
removing the other top point. It is injective, with that set as its image, and continuous, being the
composite of the inclusion of a copy in the disjoint sum and the quotient map. It maps open sets to
open sets: for $V$ open in $[0, \omega_1]$, the preimage of $\varphi_k(V)$ under $\varphi_k$ is $V$,
and under the other map it is $V \setminus \{\omega_1\}$, open since points of $[0, \omega_1]$ are
closed. In particular its image $\varphi_k([0, \omega_1])$ is open.

## Description

The space $X$ is two copies of $[0, \omega_1]$ glued along the countable ordinals. It is [compact](compact.md), [T₁](t1.md), [scattered](scattered.md) and
[sequentially compact](sequentially-compact.md). The two top points have the same punctured
neighbourhoods, so by the theorem on
[points with the same punctured neighbourhoods](../../theorems/twin-points.md) and
[its consequences](../../theorems/closure-neighbourhood-regular-open.md) they have no disjoint
neighbourhoods, and the space is [not semiregular](semiregular.md). Like [$[0, \omega_1]$](../omega-one-plus-one/index.md) it is
[not sequential](sequential.md), it does
[not satisfy the countable chain condition](countable-chain-condition.md), and it is
[not extremally disconnected](extremally-disconnected.md).
