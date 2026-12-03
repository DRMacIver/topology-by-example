---
name: Dense subspaces inherit extremal disconnectedness
kind: general
status: lean
lean: TopologyByExample.extremallyDisconnected_of_isDenseInducing
---
## Statement

If $f : X \to Y$ is a continuous map with dense image that induces the topology
on $X$ (in particular, if $X$ is a dense subspace of $Y$) and $Y$ is
[extremally disconnected](../properties/extremally-disconnected.md), then $X$
is extremally disconnected.

## Proof

Let $U \subseteq X$ be open. Because $f$ induces the topology on $X$, we may
write $U = f^{-1}(V)$ for an open set $V \subseteq Y$. For every open set
$W \subseteq Y$ meeting $V$, the nonempty open set $W \cap V$ meets the dense
image $f(X)$, so $W$ meets $f(f^{-1}(V)) = f(U)$. Hence
$V \subseteq \overline{f(U)}^{\,Y}$, which yields
$\overline{f(U)}^{\,Y} = \overline{V}^{\,Y}$. Again because $f$ induces the
topology on $X$,
$$
\overline{U}^{\,X} = f^{-1}\!\bigl(\overline{f(U)}^{\,Y}\bigr) = f^{-1}\!\bigl(\overline{V}^{\,Y}\bigr).
$$
Since $Y$ is extremally disconnected, $\overline{V}^{\,Y}$ is open in $Y$, and
continuity of $f$ makes $\overline{U}^{\,X}$ open in $X$. $\blacksquare$
