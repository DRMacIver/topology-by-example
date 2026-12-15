---
value: true
status: lean
lean: TopologyByExample.BabelCube.not_isMeagre_univ
---
The argument works for any product $\prod_i Z_i$ of nonempty finite spaces. Call a set a *box* if
it has the form $\prod_i W_i$ with each $W_i$ open and all but finitely many equal to $Z_i$. Every
nonempty open set contains a nonempty box.

Let $D_0, D_1, \dots$ be dense open sets (a finite family may be listed with repetitions, and
for the empty family there is nothing to prove). Choose nonempty boxes $W^0 \supseteq W^1 \supseteq \cdots$
with $W^{n+1} \subseteq W^n \cap D_n$; this is possible because $W^n \cap D_n$ is a nonempty open
set, as $D_n$ is dense. For each $i$ the sets $W^0_i \supseteq W^1_i \supseteq \cdots$ are nonempty
subsets of the finite set $Z_i$, so they are eventually constant and have a common point $z_i$.
The point $z = (z_i)_i$ lies in every box $W^n$, hence in every $D_n$. So the intersection of
countably many dense open sets is never empty, and the space, being nonempty, is not meagre in
itself. $\blacksquare$
