---
value: false
status: lean
lean: TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_sequentialSpace
---
Let $\pi : X \to [0, \omega_1]$ send $[\alpha, k]$ to $\alpha$, a continuous map, and let $C$ be the
set of countable ordinals in $[0, \omega_1]$. We show that $\pi^{-1}(C)$, the set of points other
than the two top points, is sequentially closed but not closed.

A sequence of countable ordinals is bounded by a countable ordinal $\beta$, so it lies in the
compact, hence closed, set $[0, \beta]$ of the Hausdorff space $[0, \omega_1]$, and so does every
limit of it. So $C$ is sequentially closed, and so is its preimage under the continuous map $\pi$.

If $\pi^{-1}(C)$ were closed, so would be $\varphi_0^{-1}(\pi^{-1}(C)) = C$. But $C$ is not closed:
every neighbourhood of $\omega_1$ in $[0, \omega_1]$ contains a tail of countable ordinals.
$\blacksquare$
