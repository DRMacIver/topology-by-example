---
name: Ordinal space built from a Hausdorff gap
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GapSpace.Space
  module: TopologyByExample.Spaces.GapSpace
forms:
  subject: the ordinal space built from a Hausdorff gap
---
## Definition

Take the disjoint union of a set $E=\{e_\alpha:\alpha<\omega_1\}$
indexed by the [countable ordinals](../omega-one/index.md) and two
copies of $\mathbb N$, together denoted by $D=\{p_n,q_n:n\in\mathbb N\}$.

Fix a [Hausdorff gap](../../theorems/hausdorff-gap.md)
$(A_\alpha,B_\alpha)_{\alpha<\omega_1}$. Thus $A_\alpha,B_\alpha$
are disjoint subsets of $\mathbb N$. For $\beta<\alpha$ both
$A_\beta\setminus A_\alpha$ and $B_\beta\setminus B_\alpha$ are
finite, and $A_\alpha\setminus A_\beta$ is infinite. No set
$L\subseteq\mathbb N$ contains all but finitely many points of
each $A_\alpha$ while meeting every $B_\alpha$ in a finite set.
Write
$$
D_\alpha=\{p_n:n\in A_\alpha\}\cup\{q_n:n\in B_\alpha\}.
$$

Isolate the points of $D$ and the point $e_0$. A set $U$ is open
if for every $e_\alpha\in U$ with $\alpha>0$ there are $\beta<\alpha$
and a finite $F\subseteq D$ such that
$$
N(\beta,\alpha,F)=\{e_\xi:\beta<\xi\le\alpha\}
\cup\bigl((D_\alpha\setminus D_\beta)\setminus F\bigr)\subseteq U.
$$
This condition holds for the empty set and the whole space and
passes to arbitrary unions. In an intersection, for two lower
endpoints $\beta\le\gamma$ take the larger $\gamma$, and add the
finite set $D_\beta\setminus D_\gamma$ to the union of the two
finite exceptions. The sets $N(\beta,\alpha,F)$ are themselves
[clopen](zero-dimensional.md).

## Description

The space is [separable](separable.md), hence satisfies the
[countable chain condition](../../theorems/separable-implies-countable-chain-condition.md).
It is [$T_1$](t1.md), [zero-dimensional](zero-dimensional.md) and
[collectionwise normal](collectionwise-normal.md). Yet a relation
omitting the matched pairs $(p_n,q_n)$ shows that it is
[not strongly collectionwise normal](strongly-collectionwise-normal.md).
