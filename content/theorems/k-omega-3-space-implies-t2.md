---
name: 'Every $k_{\omega,3}$-space is Hausdorff'
kind: implication
hypotheses: [k-omega-3-space]
conclusion: t2
status: lean
lean: TopologyByExample.SatA.omega_t2
---
## Statement

Every $k_{\omega,3}$-space is Hausdorff.

## Proof

Let $X$ be a $k_{\omega,3}$-space. A singleton meets each compact Hausdorff stage in a finite set, which
is closed there, so every point of $X$ is closed. Every $k_{\omega,3}$-space is normal, so two distinct
points have disjoint open neighbourhoods, obtained by separating the closed sets formed by the two
points. $\blacksquare$
