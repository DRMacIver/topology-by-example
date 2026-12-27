---
name: Continuous maps to T₁ spaces of countable pseudocharacter are constant
status: lean
lean: TopologyByExample.BardylaOsipov.countable_apply_eq_apply
order: 1
references:
  - {source: bardyla-osipov-2020, locator: "Theorem 3", note: 'The case $\kappa=\aleph_0$.'}
---
## Statement

Let $R$ be a [T₁](../../../properties/t1.md) space of countable pseudocharacter, so each singleton is a countable intersection of open sets. For every continuous $f:B\to R$ and every $x,y\in B$ we have $f(x)=f(y)$.

## Proof

Apply the [constancy theorem for the Bardyla–Osipov spaces](../../../theorems/bardyla-osipov-constant-maps.md) with $\kappa=\aleph_0$. The two successor cardinals used for the plank in that theorem are then $\aleph_2$ and $\aleph_3$, with least ordinals $\omega_2$ and $\omega_3$. Thus the chain and list space there are precisely $J$ and $H$, and the extension is $B=W_{\aleph_0}(H)$. The hypothesis on $R$ is exactly the required bound. $\blacksquare$
