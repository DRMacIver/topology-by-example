---
value: true
status: lean
lean: instance
---
The trace of $[V]$ on $L_\ast$ is $V\times\{\ast\}$.
Thus $L_\ast$ is a copy of $C$ and meets every nonempty basic
open set.

For a dense open set $G\subseteq X$ put
$G^\ast=\{x\in C:(x,\ast)\in G\}$. This set is open in $C$.
Given a nonempty open $V\subseteq C$, choose $(x,r)\in[V]\cap G$.
Every basic neighbourhood of $(x,r)$ contains $(x,\ast)$, so
$x\in V\cap G^\ast$. Hence $G^\ast$ is dense.

The compact Hausdorff cube $C$ is
[Baire](../../theorems/countably-compact-regular-implies-baire.md).
For dense open $G_0,G_1,\dots$ in $X$, every nonempty open $V$
in $C$ contains a point $x$ of $\bigcap_n G_n^\ast$.
Then $(x,\ast)\in[V]\cap\bigcap_n G_n$, proving density of the
intersection in $X$. $\blacksquare$

In particular this nonempty space is
[of second category](../../theorems/baire-nonempty-implies-second-category.md).
