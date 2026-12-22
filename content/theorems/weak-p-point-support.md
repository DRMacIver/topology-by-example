---
name: Weak P-points on an infinite subset
kind: general
concerns:
  properties: []
  spaces: [stone-cech-remainder]
status: lean
lean: TopologyByExample.Watson.enough
---
## Statement

For every infinite subset $D$ of a discrete set $X$, there are at
least $2^{\mathfrak c}$ [weak $P$-points](weak-p-point-projection.md) of the remainder of $X$
whose ultrafilters contain $D$.

## Proof

Choose an injection of the naturals into $D$. The
[pushforward preserves weak $P$-points](weak-p-point-injection.md)
and is injective by a left inverse. Apply the
[count on the naturals](weak-p-point-cardinality.md). $\blacksquare$
