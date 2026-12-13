---
value: true
status: lean
lean: TopologyByExample.CompleteErdosInfinity.collapsed_fixedPointProperty
---
## Proof

Suppose a continuous self-map $f$ of $Y$ moves the collapsed point $q$.
The composite $f\circ\pi$ takes $p$ to $f(q)\ne q$. Since $Y$ is
$T_1$ and $Y\setminus\{q\}$ is totally disconnected, the
[fixed-point argument for the complete Erdős dispersion space](../complete-erdos-dispersion-space/fixed-point-property.md)
makes $f\circ\pi$ constant. Surjectivity of $\pi$ makes $f$ constant
as well, with fixed point $f(q)$.
