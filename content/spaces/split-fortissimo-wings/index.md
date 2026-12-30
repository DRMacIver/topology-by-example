---
name: Fortissimo space with two tips and private sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitFortissimoWings.Space
  module: TopologyByExample.Spaces.SplitFortissimoWings
forms:
  subject: the Fortissimo space with two tips and private sequences
---
## Definition

Start with the discrete set $D=\mathcal P(\mathcal P(\mathbb R))$.
For each $i\in\{0,1\}$ add a point $p_i$ and a sequence of isolated
points $S_i=\{s_{i,n}:n\in\mathbb N\}$. All these points are distinct
and outside $D$. A neighbourhood base at $p_i$ consists of the sets
$$
\{p_i\}\cup(D\setminus C)\cup\{s_{i,n}:n\ge k\},
\qquad C\subseteq D\text{ countable},\quad k\in\mathbb N.
$$

## Description

The two tips cannot have disjoint neighbourhoods, since both
neighbourhoods contain all but countably many points of $D$.
The separate sequences let [regular open sets distinguish the
tips](semi-hausdorff.md). The space is also
[locally Hausdorff](locally-hausdorff.md), and its
[square is KC](kc-square.md).

The pair $(p_0,p_1)$ makes the [deleted square Lindelöf](lindelof-deleted-square.md)
even though the space has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md).
For a [Hausdorff space](../../theorems/lindelof-deleted-square-t2-imply-cardinality-at-most-c.md)
a Lindelöf deleted square would bound the size by $\mathfrak c$.
