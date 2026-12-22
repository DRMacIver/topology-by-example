---
name: Compact-domain maps into nonempty ultraconnected Alexandrov spaces are nullhomotopic
kind: general
concerns:
  properties: [alexandrov, ultraconnected, compact, weakly-contractible]
status: lean
lean: TopologyByExample.LocalHomotopy.nullhomotopic_ultraconnected
---
## Statement

Let $X$ be a nonempty [ultraconnected](../properties/ultraconnected.md)
[Alexandrov](../properties/alexandrov.md) space. Every continuous map
$f:Y\to X$ from a [compact](../properties/compact.md) space is
nullhomotopic.

## Proof

In the specialisation preorder on $X$, any two points have a common
lower bound, since their closures meet. By induction the same is true
of every finite set, using nonemptiness in the empty case.

The principal upper sets are open and cover $X$. Finitely many
$\uparrow x_i$ cover the compact image of $f$. Choose a common lower
bound $p$ of the $x_i$. Then every point of the image lies above $p$.

Leave $f$ unchanged up to the final instant and at that instant switch
to the constant map with value $p$. This gives a continuous homotopy
because any open set containing $p$ also contains the whole image of
$f$. $\blacksquare$
