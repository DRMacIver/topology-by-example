---
value: true
status: lean
lean: TopologyByExample.LongRationalRay.homeomorphismFixedPointProperty
---
Let $h$ be a homeomorphism of the ray. Write $e(\alpha)=(\alpha,0)$.
Starting at $\alpha_0=0$, construct a strictly increasing sequence of
countable ordinals $\alpha_n$ so that $h$ and $h^{-1}$ both send the open
initial ray below $x_n=e(\alpha_n)$ into the one below $x_{n+1}$.
This is possible since each such initial ray is
[countable](locally-countable.md) and each countable subset is
[bounded](separable.md).

The points $x_n$ converge to $p=e(\sup_n\alpha_n)$ by continuity of
[the embedding $e$](sigma-locally-finite-network.md). Both maps send the
open initial ray below $p$ into itself, since it is the union of the rays
below the $x_n$. By continuity $h(p)\le p$. Strict inequality would give
$h^{-1}(h(p))<p$, so $h(p)=p$. $\blacksquare$
