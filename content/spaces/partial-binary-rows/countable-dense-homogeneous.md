---
value: false
status: lean
lean: TopologyByExample.SeparableLevels.not_countableDenseHomogeneousSpace
---
## Proof

Let $D$ be the set of ordinary points of level $(0,0)$. It is countable and dense. Every point
of $D$ has a countable open neighbourhood, by the argument that the space is
[not homogeneous](homogeneous.md). Let $z$ be an ordinary point at level $(1,0)$ and put
$D'=D\cup\{z\}$, which is countable and dense. A homeomorphism $h$ with $h(D)=D'$ would map some
point $d\in D$ to $z$, and then $h$ would carry a countable open neighbourhood of $d$ onto a
countable neighbourhood of $z$. By the same argument no such neighbourhood exists. $\blacksquare$
