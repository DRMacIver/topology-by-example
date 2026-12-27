---
name: 'One real function for all Bernstein sets'
order: 8
status: lean
lean: TopologyByExample.CDHBernstein.universal_image
---
## Statement

On every nonempty Polish space $V$ without isolated points there is a
continuous function $f:V\to\mathbb R$ such that $[0,1]\subseteq f[X]$
for every Bernstein set $X$ in $V$.

## Proof

By [Baireness](../../../theorems/completely-metrizable-implies-baire.md)
the space $V$ is uncountable. On a [Cantor square](two-cantor.md)
inside $V$, project onto the first coordinate and take a
[continuous surjection](../../../theorems/hausdorff-alexandroff.md) onto $[0,1]$.
The square is compact and closed, so the Tietze extension theorem extends
this map to a continuous real function $f$ on $V$.
For each $t\in[0,1]$ the level set $f^{-1}(t)$ contains a vertical
Cantor set and is closed, hence meets every Bernstein set. $\blacksquare$
