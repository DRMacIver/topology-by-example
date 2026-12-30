---
name: Simultaneous adherence to the preimages of dense sets
kind: general
concerns: {properties: [compact, t2]}
status: lean
lean: TopologyByExample.SpreadClosure.common_adherent
---
## Statement

Let $f:X\to Y$ be a continuous surjection from a
[compact](../properties/compact.md) space onto a nonempty
[Hausdorff](../properties/t2.md) space. For any sequence of
dense sets $D_n\subseteq Y$ there is a point of $X$ belonging to
the closure of every $f^{-1}(D_n)$.

## Proof

Put $Z_0=X$ and
$$Z_{n+1}=\overline{Z_n\cap f^{-1}(D_n)}.$$
These form a decreasing sequence of closed sets. If $Z_n$ maps
onto $Y$, then the image of $Z_{n+1}$ contains $D_n$ and is
compact, hence closed. Thus every $Z_n$ maps onto $Y$. Compactness
now supplies a point in the intersection, which has the required
property. $\blacksquare$
