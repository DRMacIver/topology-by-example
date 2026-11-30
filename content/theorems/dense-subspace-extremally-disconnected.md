---
name: A dense subspace of an extremally disconnected space is extremally disconnected
kind: general
status: lean
lean: TopologyByExample.ExtremallyDisconnected.of_dense
concerns:
  properties: [extremally-disconnected]
---
## Statement

Let $D$ be a dense subset of an
[extremally disconnected](../properties/extremally-disconnected.md) space $X$. Then $D$, with
the subspace topology, is extremally disconnected.

## Proof

Let $U$ be open in $D$, so $U = V \cap D$ for some open set $V$ of $X$. The closure of $U$ in $D$
is $\overline{U} \cap D$, where $\overline{U}$ is the closure in $X$. We show that
$\overline{U} = \overline{V}$. Since $U \subseteq V$, $\overline{U} \subseteq \overline{V}$.
Conversely, every point $x \in V$ lies in $\overline{V \cap D}$: a neighbourhood $W$ of $x$ meets
$V$ in a nonempty open set, which meets the dense set $D$. So $V \subseteq \overline{U}$, and
$\overline{V} \subseteq \overline{U}$.

Since $X$ is extremally disconnected, $\overline{V}$ is open in $X$, so
$\overline{U} \cap D = \overline{V} \cap D$ is open in $D$. $\blacksquare$
