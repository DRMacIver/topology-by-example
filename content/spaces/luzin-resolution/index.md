---
name: Luzin resolution of a prism
aliases: []
construction: base
requires: [exists-luzin-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.LuzinResolution.nontrivial
    lean_proof: TopologyByExample.LuzinResolution.nontrivial required_pos_exists_2d_luzin_2d_set
lean:
  type: TopologyByExample.LuzinResolution.Example required_pos_exists_2d_luzin_2d_set
  module: TopologyByExample.Spaces.LuzinResolution.Example
forms:
  subject: the Luzin resolution of a prism
references:
  - {source: encyclopedia-general-topology, locator: "Article b-11, p. 72", note: "Filippov’s related construction replacing points of a Luzin set with circles"}
  - {source: kunen-2008-locally-connected-hl, locator: "Section 2, pp. 2–3", note: "Filippov’s construction, and when the resulting space is hereditarily separable and hereditarily Lindelöf"}
---
## Definition

Assume the [existence of a Luzin set](../../axioms/exists-luzin-set.md).
Choose an uncountable [set of sites](../../theorems/luzin-resolution-sites.md)
$E\subseteq[-1,1]$ meeting every nowhere dense subset of the line
in a countable set. Start with the triangular prism

$$
B=\{(t,u,v)\in\mathbb R^3: |t|\le 1,\ |u|\le v\le 1\}.
$$

In $B\times[-1,1]^E$, keep the points satisfying

$$
(v+|t-x|)z_x=u+g_x(t) \qquad(x\in E),
$$

where $g_x(x)=0$ and $g_x(t)=|t-x|\sin(1/(t-x))$ for $t\ne x$.
Use the subspace topology. The projection to $B$ replaces
each $(x,0,0)$ for $x\in E$ by an interval. Elsewhere the equations
determine every coordinate.

Specify the choice of $E$ further as follows. Let $L$ consist of
the points of the resulting space with no second countable neighbourhood. Require the points
forming singleton components of $L$ to give a copy of the
[countable ordinal interval of infinite rank](../countable-infinite-rank-ordinal/index.md).
Such a [choice is possible](../../theorems/luzin-resolution-orbits.md)
and gives [infinitely many orbits](finitely-many-orbits.md).

## Description

This [compact](compact.md) [Hausdorff](t2.md) space is
[hereditarily separable](hereditarily-separable.md) and
[perfectly normal](perfectly-normal.md). It has a
[basis of weakly contractible open sets](../../theorems/resolved-prism-weak-neighbourhoods.md)
but is [not locally second countable](locally-second-countable.md).

A continuous map to this space from any
[pseudocompact space](../../properties/pseudocompact.md)
is [nullhomotopic exactly when its image is metrizable](../../theorems/resolved-prism-nullhomotopy.md).
[All but countably many](../../theorems/resolved-prism-condensation.md)
of the inserted intervals consist of points left fixed by every
[homotopy starting at the identity](../../theorems/resolved-prism-fixed-points-of-homotopies.md).
The space is
[weakly contractible](weakly-contractible.md) and fails
[semilocal contractibility](semilocally-contractible.md).

Every subspace has [dimension at most three](../../theorems/resolved-prism-subspace-dimension.md).
All products of copies of the space have the
[fixed-point property](../../theorems/resolved-prism-products-fixed.md).
