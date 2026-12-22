---
property: fixed-point-property
value: false
when: [gap]
status: lean
lean: TopologyByExample.WordSum.not_fixedPointProperty
---
Let $I$ and $J$ be consecutive blocks such that $I$ has no greatest element and $J$ has no least
element. Let $C$ be the set of points in $I$ or an earlier block, and $D$ the set of remaining
points. Then $C$ has no greatest element and $D$ has no least element, and every element of $C$ is
less than every element of $D$.

Choose sequences $c_0<c_1<\cdots$ in $I$ and $d_0>d_1>\cdots$ in $J$ that are eventually above
every element of $C$ and eventually below every element of $D$. Let $f$ map $x\in C$ to the first
$c_n$ with $c_n>x$, and $x\in D$ to the first $d_n$ with $d_n<x$. Then $f$ is monotone, hence
continuous, and has no fixed point. $\blacksquare$
