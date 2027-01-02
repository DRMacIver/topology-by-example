---
value: false
status: lean
lean: TopologyByExample.TranscendentalSplitTorus.not_cdh
---
*Claim: a homeomorphism $f$ of $X$ maps the two sides of a point $z\in T$ to an upper side and a lower side.* By the theorem on the [two sides](results/two-sides.md) the points $f(z,+)$ and $f(z,-)$ lie over the same leaf. If they were on the same side, then $f^{-1}$ would map them to points on the same side, by the theorem on
[leaves](results/leaves.md). But $(z,+)$ and $(z,-)$ are on different sides.

Let $K$ be a countable dense subset of $T$. Let $D$ be the set of the upper sides of the points of $K$, and let $D'$ be the set of both sides of these points. Every nonempty open set in $X$ contains both sides of all points of a nonempty open subset of $T$. So $D$ and $D'$ are dense. If a homeomorphism $f$
maps $D'$ onto $D$, then it maps the two sides of a point of $K$ to two upper sides. This contradicts the claim. $\blacksquare$
