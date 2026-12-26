---
name: Sequences at the ultrafilter points
order: 4
status: lean
lean: TopologyByExample.UltrafilterIntervals.eventually_tip
---
## Statement

Every sequence in $Y$ converging to $(x,s,p)$ is eventually equal to
$(x,s,p)$.

## Proof

The free ultrafilter $p$ contains one residue class $C$ modulo three.
For $n\in C$ the bands $B_n^s(x)$ have pairwise disjoint projections.
Indeed, if $m\geq n+3$, then $r_m<r_{n+2}$.

Define $g:Y\to\beta\mathbb{N}$ by sending $(x,s,q)$ to $q$ and
each point of $B_n^s(x)$ for $n\in C$ to the principal ultrafilter at
$n$. Send all remaining points to the principal ultrafilter at zero.
This map is continuous at $(x,s,p)$. For $A\in p$, the inverse image
of the basic clopen $\widehat A=\{q:A\in q\}$ contains
$W(x,s,A\cap C)$.

The space $\beta\mathbb{N}$ is
[extremally disconnected](../../../spaces/stone-cech-naturals/extremally-disconnected.md)
and [Hausdorff](../../../spaces/stone-cech-naturals/t2.md), hence
[sequentially discrete](../../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md).
The image sequence therefore equals $p$ eventually. Only $(x,s,p)$ maps
to $p$. $\blacksquare$
