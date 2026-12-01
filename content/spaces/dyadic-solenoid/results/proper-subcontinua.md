---
name: Proper subcontinua are arcs
status: lean
lean: TopologyByExample.DyadicSolenoid.proper_subcontinuum_is_arc
---
## Statement

Every proper nondegenerate subcontinuum of $\Sigma_2$ is homeomorphic to
$[0,1]$.

## Proof

Let $K\subsetneq\Sigma_2$ be a subcontinuum and put $J_n=\pi_n(K)$.
The [compact-subset criterion](../../../theorems/compact-subsets-inverse-limit-projections.md)
gives an $n$ with $J_n\ne\mathbb T$. All later images are also proper,
since squaring maps each $J_{m+1}$ onto $J_m$.

For $m\ge n$, choose a point omitted by $J_m$ and its antipodal square
roots $u,-u$. The connected set $J_{m+1}$ lies in one of the two open
semicircles determined by those roots. Squaring is injective there:
two distinct points with equal squares are antipodal, and cannot lie
in the same open semicircle. Hence agreement in coordinate $n$ forces
agreement in every later coordinate, while the bonding equations give
agreement in every earlier coordinate. Thus $\pi_n$ is injective on $K$.

Choose $a\notin J_n$. The rotated set $J_n/(-a)$ avoids $-1$, so its
principal argument is continuous and injective. Composing this argument
with the rotated projection gives a continuous injection $K\to\mathbb R$.
The [real-line criterion](../../../theorems/real-embedded-continuum-is-arc.md)
now makes $K$ an arc. $\blacksquare$
