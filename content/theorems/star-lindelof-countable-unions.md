---
name: 'Star-Lindelöfness of countable unions of continuous images'
kind: general
concerns:
  properties: [star-lindelof]
status: lean
lean: TopologyByExample.StarCover.StarLindelof.of_images
---
## Statement

Let $Y=E\cup\bigcup_{i\in I}f_i[X_i]$, where $E$ and $I$ are
countable, the maps $f_i:X_i\to Y$ are continuous and all $X_i$ are
[star-Lindelöf](../properties/star-lindelof.md).
Then $Y$ is star-Lindelöf.

## Proof

Pull an open cover of $Y$ back along each $f_i$. Select a countable
subfamily of the pulled-back cover whose union has full star. Take the
corresponding members in the original cover. Each $f_i(x)$ lies in
the star of their union, since $f_i$ sends any point of intersection
in $X_i$ to a point of intersection in $Y$. Combine the selections for
all $i$ and add one cover member through each point of $E$. $\blacksquare$
