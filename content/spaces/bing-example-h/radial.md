---
value: false
status: lean
lean: TopologyByExample.BingSupport.h_not_radial
---
## Proof

Use the [set $A$](countable-tightness.md) witnessing the failure of countable
tightness at $x_0$. Suppose a well-ordered net in $A$ converges to $x_0$.
Calling $F(y)$ the support of $y$, each coordinate $q$ containing zero belongs to the support of every term
beyond some threshold, including the threshold itself.

Choose countably infinitely many such coordinates and a threshold for each.
The terms at those thresholds together have only countably many coordinates
in their supports. Choose a further coordinate containing zero outside this union.
Its threshold must be strictly later than all the chosen thresholds. Its term
would have infinite support, a contradiction. $\blacksquare$
