---
name: Retracting a product with two collapsed fibres onto a two-pole extension
kind: general
concerns:
  properties: [artinian, has-closed-point, ultraconnected, contractible, pointed-contractions]
  operators: [two-pole-extension]
status: lean
lean: TopologyByExample.TipProduct.homotopy
---
## Statement

Let $Y$ be [Artinian](../properties/artinian.md) with just two
[closed points](../properties/has-closed-point.md), called tips.
Write $D$ for the subspace of nonclosed points and $u\le v$ for
$v\in\overline{\{u\}}$. Put
$$
C=\{y\in D:y\le t\text{ for both tips }t\}.
$$
Suppose $C$ is nonempty and [ultraconnected](../properties/ultraconnected.md),
and each $d\in D$ has a greatest predecessor in $C$, allowing
$d$ itself.

For any space $F$ take $E$ to consist of $F\times D$ and a single
point for each tip. A subset is open when its intersection with
$F\times D$ is open in the product and, for each tip $t$ it contains,
it contains all $(x,d)$ with $d\le t$.

The [two-pole extension](../operators/two-pole-extension.md) of $F$
is a retract of $E$ by a homotopy equivalence.

## Proof

Send $(x,d)$ to $x$ and each tip to the corresponding pole. For a
section choose $c\in C$, send $x$ to $(x,c)$ and carry each pole
back to its tip. Both maps are continuous by the open set descriptions.

Write $r(d)$ for the greatest predecessor of $d$ in $C$. This is
order preserving, hence continuous on the
[Alexandrov](artinian-well-quasi-order.md) space $D$. Moving
$(x,d)$ to $(x,r(d))$ and fixing the tips gives a continuous map
below the identity, so the two maps are homotopic. Indeed one can
use the identity at time zero and the lower map at all positive
times.

Now [contract](artinian-ultraconnected-pointed-contractions.md)
$C$ to $c$. Apply the contraction to $r(d)$ in the second
coordinate of each $(x,r(d))$, still fixing the tips. This is
continuous on the open product. For an open set containing a tip
$t$, every input below $t$ stays in that open set throughout,
which gives continuity there as well. The final map is the
retraction followed by the section. $\blacksquare$
