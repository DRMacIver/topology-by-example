---
property: omega-menger
value: false
when: [full-pair]
status: lean
lean: TopologyByExample.MichaelModification.not_omegaMenger
---
The inclusion $M(D,L)\to X$ is continuous. Composing with $f$
gives a continuous map from $M(D,L)$ to $\mathbb Z^{\mathbb N}$ whose
image has full sumset, since already $f[L]+f[L]=\mathbb Z^{\mathbb N}$.
Apply the [full sumset obstruction](../../../theorems/omega-menger-integer-sums.md). $\blacksquare$
