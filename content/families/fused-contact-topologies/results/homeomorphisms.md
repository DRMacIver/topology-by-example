---
name: 'Homeomorphisms are the elements of the group'
order: 2
status: lean
lean: TopologyByExample.ContactRigid.FusedContact.realises
---
## Statement

For each $g\in G$ the map $x\mapsto gx$ is continuous, and every
homeomorphism $e$ of the space has the form $e(x)=gx$ for some $g\in G$.

## Proof

We check the assumptions of the theorem on
[realising a group by a marked ultrafilter](../../../theorems/realising-group-actions-by-marked-ultrafilters.md)
for the relation $R$. Topological terms refer to the coarse topology. The
set $D$ meets its requirements by the
[facts about $R$](relation.md).

*Separation.* Let $x\ne y$, and take $g\in G$ with $t(gx)=0$ and
$t(gy)\ne0$, where $t(gy)=1$ if $x$ and $y$ are not related. Let
$U=\{t(g\,\cdot)=0\}$ and $V=\{t(g\,\cdot)=1\}$. These are disjoint open sets
and $x\in U$. If $x$ and $y$ are not related, then $y\in V$. In any case
$y\notin\operatorname{int}\overline U$. To see this, let $N$ be a
neighbourhood of $y$. It contains all $v$ with $t(hv)=t(hy)$ for all $h$ in
some finite $J\subseteq G$ with $t(hy)\ne2$. Since $c$ is rich there is $v$
with $t(gv)=1$, and with $t(hv)=t(hy)$ for all $h\in J\setminus\{g\}$. As
$t(gy)$ is $1$ or $2$, we have $v\in N$. Also $v\in V$, which is disjoint from
$\overline U$.

*The ultrafilters.* The properties required of $p$ alone are those of a
[marked ultrafilter](../../../theorems/rich-colouring-marked-ultrafilter.md).
The set $F$ contains $p$, and $G$ preserves it since $g_*q_{a,x}=q_{ga,x}$.
The map $n\mapsto au_nx$ is injective from some index on, so $q_{a,x}$ is
free and is not an image of $p$ under any map $X\to X$. Thus a member of $F$
that is such an image is $g_*p$ for some $g\in G$. Each $g_*p$ converges to
$gz$. Since $u_nx\to x$ and $a$ acts continuously, $q_{a,x}$ converges to
$ax$. If $g\ne1$ then $g_*p$ contains $\{m=0\}$ by the choice of $p$. The same
holds for $q_{a,x}$, since $m(au_nx)=0$ for all large $n$. $\blacksquare$
