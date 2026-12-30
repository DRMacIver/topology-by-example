---
name: Luzin Boolean group
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.LuzinBoolean.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.LuzinBoolean.Space required_pos_ch
  module: TopologyByExample.Spaces.LuzinBooleanHurewicz
forms:
  subject: the Luzin Boolean group
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let
$K=(\mathbb Z/2\mathbb Z)^{\omega_1}$ with the product topology and
coordinatewise addition. A *pattern* prescribes finitely many bits,
allowing contradictory requirements. The associated cylinder consists of
the points satisfying them all.

A *code* $q$ is a sequence of patterns. Write $U(q)$ for the union of
its cylinders and $S(q)$ for the countable set of coordinates mentioned.
Choose a list $(q_\alpha)_{\alpha<\omega_1}$ in which every code occurs
cofinally often.

Choose rows $r_\alpha\in K$ with the following properties, writing
$G_\alpha$ for the group of finite sums of rows with indices below
$\alpha$.

1. For $i>\alpha$, the bit $r_\alpha(i)$ equals $1$ exactly when
   $\alpha\in S(q_i)$.
2. If $S(q_\alpha)\subseteq\alpha+1$ and the first cylinder of
   $q_\alpha$ is nonempty, then $r_\alpha$ belongs to that cylinder.
3. If $i\leq\alpha$, $U(q_i)$ is dense and $S(q_i)\subseteq\alpha+1$,
   then $r_\alpha+G_\alpha\subseteq U(q_i)$.
4. For every $n\in\mathbb N$ and dense open $D\subseteq K^n\times K$
   there are $b<\omega_1$ and a meagre $E\subseteq K^n$ such that
   $$
   (G_\alpha^n\setminus E)\times(r_\alpha+G_\alpha)\subseteq D
   \qquad(\alpha>b).
   $$

The [construction](results/construction.md) gives such a list and
rows simultaneously. Fix a choice. The **Luzin Boolean group** $G$
is the subgroup of $K$ consisting of all finite sums of rows,
including the empty sum, with its subspace topology.

## Description

This [Baire](baire.md) [topological group](admits-topological-group-structure.md)
is [nonseparable](separable.md) and
[hereditarily Lindelöf](hereditarily-lindelof.md). It is
[Hausdorff](t2.md) and [zero-dimensional](zero-dimensional.md), hence
[perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md)
by hereditary Lindelöfness. It has [no isolated points](has-isolated-point.md).
Every convergent sequence is [eventually constant](sequentially-discrete.md),
and the set of rows witnesses [uncountable tightness](countable-tightness.md). Consequently
the space is [not sequential](../../theorems/sequential-implies-countable-tightness.md).

The fourth condition is useful in products. Every finite power is
[Baire](results/baire-powers.md) and
[hereditarily Rothberger](results/rothberger-powers.md), and even the
countable power is [hereditarily Lindelöf](results/countable-power.md).
The group itself is [ω-Rothberger](omega-rothberger.md) and
[fails the Hurewicz property](hurewicz.md).
