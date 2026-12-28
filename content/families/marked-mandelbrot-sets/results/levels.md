---
name: 'Nested compact escape tests'
status: lean
lean: TopologyByExample.iInter_markedParameterLevel
order: 1
---
## Statement

For $n\ge0$ put $E_n(z)=\{c:|f_c^{n+2}(z)|\le\max(2,|c|)\}$.
Then $\bigcap_n E_n(z)=M_z$.

## Proof

As soon as the modulus exceeds $\max(2,|c|)$, the orbit grows without
bound by the [escape estimate](../../../theorems/polynomial-locus-leading-coefficients.md).
This gives nesting and the intersection formula. Continuity gives closedness.

Write $R=|c|$. If $R>\max(8,2|z|^2)$, then $|f_c(z)|>R/2$ and
$|f_c^2(z)|>R^2/4-R>R$. Thus even $E_0(z)$ is bounded.
In particular all the sets in this decreasing sequence are compact. $\blacksquare$
