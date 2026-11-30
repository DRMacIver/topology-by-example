---
value: false
status: lean
lean: TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace
---
We show that $p$ has no connected neighbourhood at all; then $X$ is not
[locally connected](../../properties/locally-connected.md).

Let $N$ be a neighbourhood of $p$. It contains an open set containing $p$, which contains all but
countably many elements of $\omega_1$, so $N$ contains some $a \in \omega_1$. The set $\{a\}$ is
open, and closed, since its complement contains $p$, $q$ and all of $\omega_1$ but $a$, and so is
open. If $N$ were connected, then since $N$ meets the clopen set $\{a\}$, it would lie in it, by the
theorem that [a preconnected set meeting a clopen set lies in it](../../theorems/preconnected-subset-clopen.md).
But $p \in N$ and $p \ne a$. So $N$ is not connected. $\blacksquare$
