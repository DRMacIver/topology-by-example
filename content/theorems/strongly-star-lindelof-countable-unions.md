---
name: 'Strong star-Lindelöfness of countable unions of continuous images'
kind: general
concerns:
  properties: [strongly-star-lindelof]
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_images
---
## Statement

Let $Y=E\cup\bigcup_{i\in I}f_i[X_i]$, where $E$ and $I$ are
countable, the maps $f_i:X_i\to Y$ are continuous and all $X_i$ are
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).
Then $Y$ is strongly star-Lindelöf.

## Proof

Given an open cover of $Y$, for each $i$ pull the cover back along
$f_i$ and take a countable set $A_i$ with full star in $X_i$.
Each $f_i(x)$ lies in a cover member meeting $f_i[A_i]$ since the
corresponding preimage contains $x$ and meets $A_i$. Thus the
countable set $E\cup\bigcup_i f_i[A_i]$ has full star in $Y$. $\blacksquare$
