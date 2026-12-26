---
name: A full sumset obstructs Menger in the square
order: 12
when: [full-pair]
status: lean
lean: TopologyByExample.MichaelModification.square_not_menger
---
## Statement

Suppose a continuous map $f:X\to\mathbb Z^{\mathbb N}$ satisfies
$f[L]+f[L]=\mathbb Z^{\mathbb N}$. Then $M(D,L)^2$ is not
[Menger](../../../properties/menger.md).

## Proof

The inclusion into $X$ is continuous, and so is addition of integer
sequences. Thus $(x,y)\mapsto f(x)+f(y)$ is a continuous map on
$M(D,L)^2$. It is already surjective on $L^2$, so the
[integer sequence image obstruction](../../../theorems/menger-integer-power-image.md)
applies. $\blacksquare$
