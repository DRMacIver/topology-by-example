---
name: "A retract of Boolean functions on Cantor space"
kind: general
concerns:
  spaces: [oscillating-supports, cp-bool-cantor]
  properties: [k1-space, pseudoradial]
status: lean
lean: TopologyByExample.OscillatingSupports.function_retract
---
## Statement

The [pointwise space of Boolean functions on Cantor space](../spaces/cp-bool-cantor/index.md)
is a retract of the [space of oscillating supports](../spaces/oscillating-supports/index.md).

## Proof

Let $C=2^{\mathbb N}$ and let $Q$ be the space of codes. Define
$p:Q\to C$ by $p(q)(n)=q(n,0,0)$ and $s:C\to Q$ by
$s(u)(n,b,m)=u(n)$. Both maps are continuous and $ps$ is the identity.

All codes at rank zero are admitted, and at this rank the values
of any row $x$ are locally constant in the code. Hence
$u\mapsto x(0,s(u))$ is a continuous Boolean function on $C$.
This map from rows to functions is continuous by pointwise evaluation.

For the section, fix a positive countable rank $\alpha$. Keep
$b_\alpha$ on admitted labels of earlier positive rank, and at rank zero
use $q\mapsto f(p(q))$ for the prescribed function $f$. The row is
admissible by the [coding condition](../spaces/oscillating-supports/index.md),
since only one earlier rank has changed and the replacement is
continuous. The row vanishes off $D_\alpha$. Each
coordinate of the row is constant in $f$ or an evaluation of $f$,
so this section is continuous. Restricting it back gives $f$. $\blacksquare$
