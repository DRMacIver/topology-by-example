---
name: Rigid clopen refinement of Baire space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidTraces.Full
  module: TopologyByExample.Spaces.RigidTraces.Full
forms:
  subject: the rigid clopen refinement of Baire space
---
## Definition

Let $P=\mathbb N^{\mathbb N}$ be ordinary
[Baire space](../baire-space/index.md).
For each $x\in P$ let $H_n(x)$ consist of the points whose first
difference from $x$ is in coordinate $n$, starting at $0$.

For every $x$ and free ultrafilter $r$ on $\mathbb N$, fix a
[candidate ultrafilter](../../theorems/branch-shell-ultrafilters.md)
$q(x,r)$ on $P$ satisfying the following conditions.

* It contains all residual sets.
* It contains $\bigcup_{n\in a}H_n(x)$ for every $a\in r$.
* For each dense open $D$, it contains an open $V$ whose ordinary
  closure is contained in $D\cup\{x\}$.

A *record* is a sequence $(a_j,b_j)_{j\in\mathbb N}$ of pairs of points
of $P$. Write $B(U)=\{b_j:a_j\in U\}$. The record is *compatible* from an
ultrafilter $p$ to an ultrafilter $q$ on $P$ if $B(U)$ is somewhere dense
for every open $U\in p$, and for every open $V\in q$ some open $U\in p$
satisfies $B(U)\subseteq\overline V$.

Choose a free ultrafilter $r_x$ for each $x$ and put $p_x=q(x,r_x)$, so
that for distinct $x,y$ there are not both a record compatible from $p_x$
to $p_y$ and a record compatible from $p_y$ to $p_x$. Such a choice can be
made along a well order of $P$. At each point, an earlier point and a record
[exclude at most one ultrafilter](../../theorems/branch-rigidity-codes.md).
There are at most $\mathfrak c$ such pairs and $2^{\mathfrak c}$ free
ultrafilters on $\mathbb N$.

Give the same set of branches the topology with basis
$$
U^*=\{x:U\in p_x\},\qquad U\text{ open in }P.
$$
Write $X$ for this space and $\pi:X\to P$ for the identity on
branches. The [clopen trace theorem](../../theorems/clopen-traces-open-sets.md)
shows these sets form a base and $\pi$ is continuous.

## Description

Every homeomorphism between open pieces of dense subspaces
[fixes each branch in its domain](../../theorems/rigid-clopen-traces.md). In particular $X$ is [rigid](rigid.md).
It is [strongly Choquet](strongly-choquet.md) and
[extremally disconnected](extremally-disconnected.md).
Its [countable π-base](countable-pi-weight.md) coexists with
[a closed discrete set of size $\mathfrak c$](results/open-pieces.md)
inside every nonempty open set.

The two topologies have [the same meagre sets](results/meagre-sets.md).
The [refined Borel sets](results/borel-sets.md) are precisely the
ordinary sets with the property of Baire. The
[strongly Choquet subspaces](results/choquet-subspaces.md) are
exactly the refined $G_\delta$ sets, and among them
[only discrete subspaces are normal](results/normal-subspaces.md).

An uncountable Lindelöf subspace exists
[exactly when a Luzin set exists](results/lindelof-subspaces.md).
No additional set-theoretic assumption is needed for $X$ itself.
