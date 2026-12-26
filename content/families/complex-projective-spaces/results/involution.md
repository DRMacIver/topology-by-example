---
name: A fixed-point-free involution in odd complex dimension
when: [odd]
status: lean
lean: TopologyByExample.BlowUp.CP.exists_involution
order: 5
---
## Statement

If $n$ is odd then $\mathbb{CP}^n$ admits a fixed-point-free
homeomorphism whose square is the identity.

## Proof

Write $n=2m+1$ and split the coordinates into two blocks
$u,v\in\mathbb C^{m+1}$. Put
$$
J(u,v)=(-\overline v,\overline u).
$$
The map is continuous and conjugate-linear, so it descends to a
continuous map on lines. Since $J^2=-I$, the induced map is its own
inverse. A fixed line would give a nonzero $z$ and a scalar $c$
with $Jz=cz$. Applying $J$ gives $-z=|c|^2z$, impossible. $\blacksquare$
