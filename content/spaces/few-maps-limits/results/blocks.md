---
name: Maps between the hyperconnected blocks
status: lean
lean: TopologyByExample.FewMapsLimits.classify_blocks
order: 1
---
## Statement

For the blocks of the [two-limit space](../index.md), every continuous
map $f:B_i\to B_j$ is constant, except for the identity when $i=j$.

## Proof

Each block is hyperconnected. Two nonempty relatively open sets are
both large at all but finitely many points. At any such common point
the two sets of letters in the respective ultrafilter intersect.

Suppose $x$ maps to $y$ with $(i,x)\ne(j,y)$. We claim that
$u_{i,x}$-many children of $x$ map to $y$. Send each letter $d$ to the
letter of $f(c(x,d))$, using the unique representation as a child.
For this function choose a [single set of letters](../../../theorems/simultaneous-ultrafilter-separation.md)
$A$ belonging to every other ultrafilter but with small preimage
in $u_{i,x}$.

In $B_j$ take the points with letter in $A$. If $i=j$, remove $x$
and all its children. Finally include $y$. The result is open, since
it is large at every point except possibly $x$ when $i=j$, and then
$x$ is excluded. By continuity $u_{i,x}$-many children of $x$ map
into this neighbourhood. Among these, $u_{i,x}$-many have image
letter outside $A$, so must map to $y$.

Thus infinitely many points map to $y$. At all but possibly one of
these points the same argument applies, making the fibre large at
infinitely many points. Its complement is open by the
[$T_1$ property](../t1.md). If nonempty it would be large at all but
finitely many points, an impossibility. $\blacksquare$
