---
property: simply-connected
value: true
status: lean
lean: TopologyByExample.BlowUp.CP.simplyConnected
lean_proof: TopologyByExample.BlowUp.CP.simplyConnected n
---
Start with the point $\mathbb{CP}^0$. For $n>0$, write coordinates
as $[a:v]$ with $v\in\mathbb C^n$. The complement of $[1:0]$
deformation retracts onto $\mathbb{CP}^{n-1}$ by multiplying $a$
by $1-t$. The remaining open set $a\ne0$ is a contractible
[affine chart](manifold.md), and its intersection with the complement
is $\mathbb C^n\setminus\{0\}$, path connected. The assertion follows
by induction and van Kampen's theorem. $\blacksquare$
