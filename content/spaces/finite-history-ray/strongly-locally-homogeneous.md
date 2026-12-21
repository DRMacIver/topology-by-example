---
value: true
status: lean
lean: TopologyByExample.FiniteHistoryRay.rational_slh
---
Fix $p,q$ in a cone $C(x)$ and let $a$ be the height of $x$. An
increasing bijection of $\mathbb Q$ fixing $(-\infty,a]$ can take the
height of $p$ to that of $q$. For example, dilate the upper ray about $a$
by the ratio of their distances from $a$. Transporting both heights and
history coordinates by this bijection gives an order automorphism
fixing $x$. Let $p'$ be the image of $p$.

Subtract the history of $p'$ from that of $q$ to obtain a finitely
supported function $d$ vanishing below $a$. At each point of height $t$,
add $d$ to the history below $t$. This preserves initial agreement in
both directions, fixes $x$ and carries $p'$ to $q$.

The composite preserves $C(x)$. Keep it on this cone and fix every
point outside it. This still gives an order automorphism, since each
member of the cone has precisely the points at or below $x$ as its
predecessors outside the cone. Order automorphisms permute the basic
cones and hence are homeomorphisms. $\blacksquare$
