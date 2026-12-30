---
name: Star-finite refinements on fences with a common point at infinity
kind: general
concerns: {properties: [strongly-paracompact]}
status: lean
lean: TopologyByExample.FenceArms.stronglyParacompact
---
## Statement

The [space of fences with a common point at infinity](ultrafilter-fence-arms.md)
is [strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Take a member $U$ of an open cover containing $p$.
Write $B=A\setminus U$ and choose a large $C$ with
$B\cap N_r C$ finite for every $r$. Let
$$
W=\{a\in A:d(a,C)\le d(a,B)\},
$$
using infinite distance to the empty set. The following estimates
control the boundary between $U$ and the rest of the cover.

* $(A\setminus W)\cap N_r C\subseteq N_r(B\cap N_{2r}C)$.
  A point on the left is within $r$ of $C$ and even closer to $B$.
  In particular $A\setminus W$ is small.
* $B\cap N_r W\subseteq B\cap N_{2r} C$. A point of $W$
  within $r$ of $B$ lies within $r$ of $C$ as well.

Each arm meets $W$, since a small set cannot contain a whole arm.
Grade its points by their distance from $W$. At each grade $n$,
take the union of the principal opens of points in $U$ of that
grade, adding $p$ at grade zero. These sets lie in $U$ and are
open, since the grade-zero set omits only points of
$(A\setminus W)\cup B$.

The remaining points at grade $n$ lie in the finite set
$B\cap N_n W$. Include their principal opens individually.
Each refines a cover member containing its centre. This gives a
cover with finitely many members per grade. Intersecting members
have grades differing by at most two since each principal open
lies within distance one of its centre. The refinement is star-finite. $\blacksquare$
