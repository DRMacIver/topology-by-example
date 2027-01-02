---
name: 'Homeomorphisms are the elements of the group'
order: 1
status: lean
lean: TopologyByExample.ContactRigid.EscapingContact.realises
---
## Statement

For each $g\in G$ the map $x\mapsto gx$ is continuous, and every
homeomorphism $e$ of the space has the form $e(x)=gx$ for some $g\in G$.

## Proof

We check the assumptions of the theorem on
[realising a group by a marked ultrafilter](../../../theorems/realising-group-actions-by-marked-ultrafilters.md),
with equality as the relation $R$. Topological terms refer to the coarse
topology. It is [Hausdorff](../values/hausdorff.md), since $c$ is separating,
so both separation assumptions hold. The properties required of $p$ alone are
those of a
[marked ultrafilter](../../../theorems/rich-colouring-marked-ultrafilter.md).

The set $F$ contains $p$, and $G$ preserves it since $g_*q_{a,x}=q_{ga,x}$.
The map $n\mapsto au_nx$ is injective from some index on, so $q_{a,x}$ is
free and is not an image of $p$ under any map $X\to X$. Thus a member of $F$
that is such an image is $g_*p$ for some $g\in G$.

Each $g_*p$ converges to $gz$. Since $u_nx\to x$ and $a$ acts continuously,
$q_{a,x}$ converges to $ax$.

If $g\ne1$ then $g_*p$ contains $\{m=0\}$ by the choice of $p$. The same
holds for $q_{a,x}$, since $m(au_nx)=0$ for all large $n$. So $p$ is the only
member of $F$ that need not contain $\{m=0\}$. $\blacksquare$
