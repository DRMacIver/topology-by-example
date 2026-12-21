---
value: true
status: lean
lean: TopologyByExample.StepInduced.sigmaCompact
---
For $a\in W$ let $P(a,t)$ have value $a$ on $[0,t)$ and the identity
elsewhere. Every step function is a product of such functions.
Indeed, at the last cut $t$ before the function becomes identically
one, allowing $t=1$, take the label $a$ just to the left of $t$.
Right multiplication by $P(a,t)^{-1}$ eliminates this cut.
Repeat until the function is constant one.

For fixed labels a product varies continuously in the endpoints,
since $d(P(a,t),P(a,s))\le |t-s|$. Thus each finite list of labels
gives a compact image of a cube in $E$. There are
[countably many](second-countable.md) lists, and the images of
these compact sets under $p$ cover $X$. $\blacksquare$
