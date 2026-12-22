---
value: true
status: lean
lean: TopologyByExample.KannanRamp.contractible
---
For $0\le s\le 1$ increase the height by $s$, retaining the label
until the next integer height and using $o$ thereafter. On the
$n$th copy the formula for a point $(d,t)$ is $(d,t+s)$ in that
copy when $t+s\le 1$, and $(o,t+s-1)$ in copy $n+1$ when $t+s\ge 1$.
These formulas agree at $t+s=1$ by the identification. They give a
continuous homotopy by gluing on two closed sets, and its values
agree on the identified endpoints of consecutive copies. The
homotopy descends continuously since the product of a quotient
map with the identity of the compact interval is a quotient map.

At time one the point $(h,d)$ has become $(h+1,o)$. Now send this
point to $((1-s)(h+1),o)$ for $0\le s\le 1$. This is continuous
since height is continuous and the map $u\mapsto (u,o)$ is continuous
on each closed unit interval with integer endpoints, which form a
locally finite cover of $\mathbb R$. The final map is constant.
$\blacksquare$
