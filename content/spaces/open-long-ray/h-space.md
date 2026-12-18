---
value: true
status: lean
lean: TopologyByExample.LongRecognition.openLongRay_hspace
---
Use the continuous multiplication $\mu(x,y)=\max\{x,y\}$ and choose
any point $e$ of the open long ray $M$. In the
[long ray](../long-ray/path-connected.md) take a path $p$ from $e$
to the omitted endpoint $0$. Put
$$
H(t,x)=\max\{x,\min\{e,p(t)\}\}.
$$
This map is continuous and takes values in $M$ since $H(t,x)\ge x>0$.
It fixes $e$ throughout and deforms both unit translations
$x\mapsto\max\{e,x\}$ to the identity. $\blacksquare$

Since the ray is [path connected](path-connected.md), its
[fundamental group is abelian](../../theorems/path-connected-h-space-implies-abelian-fundamental-group.md).
