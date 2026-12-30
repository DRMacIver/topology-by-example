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

Well order $P$. At each $x$, take $p_x=q(x,r)$ so that none of the
[compatibility tests](../../theorems/branch-rigidity-codes.md) from
an earlier $p_y$ to $p_x$ succeeds for any countable record.
The [simultaneous rigidity theorem](../../theorems/rigid-clopen-traces.md)
shows that such a choice is always possible.

Give the same set of branches the topology with basis
$$
U^*=\{x:U\in p_x\},\qquad U\text{ open in }P.
$$
Write $X$ for this space and $\pi:X\to P$ for the identity on
branches. The [clopen trace theorem](../../theorems/clopen-traces-open-sets.md)
shows these sets form a base and $\pi$ is continuous.

## Description

Every homeomorphism between open pieces of dense subspaces fixes
each branch in its domain. In particular $X$ is [rigid](rigid.md).
It is [strongly Choquet](strongly-choquet.md) and
[extremally disconnected](extremally-disconnected.md).
Its [countable π-base](countable-pi-weight.md) coexists with
[a closed discrete set of size $\mathfrak c$](closed-discrete-continuum.md)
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
