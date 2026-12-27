---
name: 'Path connectedness after deleting a point'
status: lean
lean: TopologyByExample.RealJuliaStrip.isPathConnected_compl_iff
order: 10
---
## Statement

For $L>0$ and $p=(b,x)\in S_L$, the space $S_L\setminus\{p\}$
is path connected if and only if $b=-2-L$.

## Proof

The [cylinder](cylinder.md) has totally disconnected sign space
and nondegenerate interval base. The [path deletion criterion](../../../theorems/cylinder-path-deletion.md)
therefore says precisely that the deleted point has height one.
This is the fibre $b=-2-L$. $\blacksquare$
