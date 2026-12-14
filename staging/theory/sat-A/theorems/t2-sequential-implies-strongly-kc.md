---
name: 'Hausdorff sequential spaces are strongly KC'
kind: implication
hypotheses: [t2, sequential]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.SatA.t2_sequential_stronglyKC
---
## Statement

Every Hausdorff sequential space is strongly KC: each countably compact subset is closed.

## Proof

Let $X$ be Hausdorff and sequential, and let $C \subseteq X$ be countably compact. Since $X$ is
sequential, it suffices to show that $C$ is sequentially closed. Let $c_n \in C$ with $c_n \to z$. As
$C$ is countably compact, the sequence $(c_n)$ has a cluster point $c \in C$. In a Hausdorff space a
convergent sequence has only its limit as a cluster point, so $c = z$ and $z \in C$. $\blacksquare$
