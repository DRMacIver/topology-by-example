---
name: Countable unions of images and Lindelöf $G_\delta$ modifications
kind: general
concerns: {properties: [lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_images
---
## Statement

Suppose countably many continuous maps $f_i:X_i\to X$ have images
covering $X$. If each $X_i$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md), then so does $X$.

## Proof

Pull a cover of $X$ by $G_\delta$ sets back along each map.
By the [cover criterion](lindelof-gdelta-modification-covers.md),
countably many members suffice on each domain. Combining the
corresponding families gives a countable subcover of $X$. $\blacksquare$
