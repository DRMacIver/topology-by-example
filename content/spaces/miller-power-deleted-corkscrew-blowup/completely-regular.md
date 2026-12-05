---
value: false
status: lean
lean: TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_completelyRegularSpace
lean_proof: TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_completelyRegularSpace required_pos_ch
---
## Proof

Choose disjoint open neighbourhoods $U^-$ and $U^+$ of the two ends in $K$. If $K^\circ$ were completely regular, there would be a continuous function $f:K^\circ\to[0,1]$ equal to $0$ at $a^+$ and to $1$ outside $U^+$. Setting $f(a^-)=1$ extends $f$ continuously to $K$, since it is constant on $U^-$. This contradicts the [equality of the values at the two ends](../miller-power-corkscrew-blowup/functionally-hausdorff.md) for every continuous real function on $K$. Since $K^\circ$ embeds in the closed fibre of $X(D)$ and complete regularity passes to subspaces, $X(D)$ is not completely regular. $\blacksquare$
