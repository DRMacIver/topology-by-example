---
value: true
status: lean
lean: instance
---
For this formula set $x_n=0$ whenever $h(x)\le r_n$. Map the tree into
the metrizable product $\mathbb R\times\mathbb R^{\mathbb N}$ by
$$
x\longmapsto \bigl(h(x),(s_n(x))_{n\in\mathbb N}\bigr),
\qquad
s_n(x)=(2x_n-1)(h(x)-r_n).
$$
The [height function is continuous](has-countable-dispersion-set.md).
Above $r_n$ the bit $x_n$ is locally constant, since a box with lower
bound $r_n$ fixes it. Below $r_n$ it is zero. At height $r_n$ continuity
of $s_n$ follows from $|s_n(x)|=|h(x)-r_n|$.
This continuous map is injective because the sign of $s_n(x)$ recovers
$x_n$ whenever $h(x)>r_n$. $\blacksquare$
