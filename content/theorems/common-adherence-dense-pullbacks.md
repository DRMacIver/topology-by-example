---
name: Preimages of countably many dense sets under a surjection of a compact space have a common adherent point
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
compact, hence closed, so it is $Y$. Thus every $Z_n$ maps onto $Y$ and
is nonempty. By compactness the $Z_n$ have a common point. It belongs to
$Z_{n+1}\subseteq\overline{f^{-1}(D_n)}$ for every $n$. $\blacksquare$
