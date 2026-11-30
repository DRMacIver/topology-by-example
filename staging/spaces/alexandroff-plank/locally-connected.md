---
value: false
status: lean
lean: TopologyByExample.AlexandroffPlank.not_locallyConnectedSpace
---
In a locally connected space the components are open. We show that the component $C$ of the point
$z = (\omega_1, 1)$ is not open.

The space $[0, \omega_1]$ is totally separated, by the theorem that
[a well-ordered set with its order topology is totally separated](../../theorems/well-order-totally-separated.md),
since [it carries the order topology of the ordinals up to $\omega_1$](../omega-one-plus-one/results/ordinal-space.md).
So its connected subsets have at most one point. The image of $C$ under the continuous first
projection is connected and contains $\omega_1$, so it is $\{\omega_1\}$: every point of $C$ has
first coordinate $\omega_1$.

Suppose $C$ is open. The map $s \mapsto (s, 1)$ from $[0, \omega_1]$ to $X$ is continuous, since
its image avoids $c$ and it is continuous into $P$. So the set of $s$ with $(s, 1) \in C$ is a
neighbourhood of $\omega_1$ in $[0, \omega_1]$, and it contains a countable ordinal $s$, since
every neighbourhood of $\omega_1$ contains all countable ordinals above some countable ordinal.
Then $(s, 1) \in C$ has first coordinate $s \ne \omega_1$, a contradiction. So $X$ is not locally
connected. $\blacksquare$
