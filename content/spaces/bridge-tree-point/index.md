---
name: Ultrafilter bridge tree over a point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BridgeProfiles.Point
  module: TopologyByExample.Spaces.BiconnectedBridgeProfiles
forms:
  subject: the ultrafilter bridge tree over a point
---
## Definition

Let $Z$ be the [punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md).
On one leg over an endpoint of a deleted Cantor interval, mark the foot $p$ and the point $q$
at height $1/4$. Fix a free ultrafilter $\mathcal U$ on $\mathbb N$. Give $P=\mathbb N\cup\{\infty\}$
isolated natural numbers and basic neighbourhoods $\{\infty\}\cup D$ at infinity for $D\in\mathcal U$.
The **bridge** is the subspace
$$H=(Z\times\mathbb N)\cup\{(p,\infty)\}\subseteq Z\times P.$$
Write $e=(p,\infty)$ and $r_n=(q,n)$.

The marked points form a closed discrete subset of $H$. Their set is the inverse image of
$\{q\}$ under the projection onto $Z$, and each open copy of $Z$ contains just one of them.
Every subspace of $H$ is the union of a possible singleton at infinity and countably many
subspaces of the second-countable space $Z$, so it is Lindelöf. The space $P$ has a clopen
base and is Hausdorff. Thus $H$ is regular as a subspace of $Z\times P$, and it is
[perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md).

Given a space $S$, begin with its disjoint union with a countable set of points $a_n$. At each
point $w$ of this first stage attach a copy of $H$, identifying $e$ with $w$ and every $r_n$
with $a_n$. Repeat the attachment once at each newly introduced point, through all finite
stages. All other points of each copy are distinct. When $w=a_n$, the points $e$ and $r_n$ of
that copy have the same image. Give the resulting set the final topology for the inclusion of $S$
and all the attaching maps from $H$. The **bridge tree over a point** uses the one-point space for $S$.
