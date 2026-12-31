---
name: Making an isotopy stationary near a source and a sink
kind: general
concerns: {properties: [compact, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.collars
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space,
$e\colon\mathbb R^3\to X$ an open embedding and $f$ a homeomorphism
of $X$. Suppose that the only fixed points of $f$ in an open
set $O$ are $a=e(0)$ and $b=e(1,0,0)$. In coordinates centred
at these points suppose $f$ is doubling near $a$ and halving
near $b$.

Let $G_t$ be an isotopy from the identity, fixed outside $O$
and fixing $a,b$ throughout. Suppose $G_1$ is the identity on
neighbourhoods of both points. There are isotopies $D_t,K_t$
from the identity, fixed outside $O$, with the following properties.

* $D_1 f$ and $f$ have the same fixed points, and $D_1$ is
  the identity near each of them.
* $K_t$ is the identity on a common open neighbourhood of
  $\{a,b\}$ for every $t$.
* $K_1D_1=G_1$.

## Proof

Choose disjoint open neighbourhoods $U,V$ of $a,b$ with closures
inside $O$. At $b$ use the [sink correction](sink-correction.md)
in a sufficiently small coordinate ball. This gives an isotopy
$B_t$ supported in $V$ that agrees with $G_t$ near $b$ for all
times and preserves the fixed set upon postcomposition of $f$
by $B_1$.

At $a$ apply the same argument to $f^{-1}$ and the isotopy
$$
 H_t=f^{-1}G_t^{-1}f.
$$
It fixes $a$ throughout and ends at the identity near $a$.
Take the correction $P_t$ supported in $f^{-1}(U)$ and put
$A_t=fP_t^{-1}f^{-1}$. Then $A_t$ is supported in $U$ and
agrees with $G_t$ on a common neighbourhood of $a$. Indeed,
if $P_t$ and $H_t$ agree on a neighbourhood of $a$, the
inverses agree on a smaller common neighbourhood by continuity
of $(t,x)\mapsto H_t^{-1}(x)$ and compactness of the time
interval. Also
$$
 (A_1 f)^{-1}=P_1 f^{-1},
$$
so $A_1 f$ has the same fixed points as $f$.

Put $D_t=B_t A_t$. Each of $U,V$ is preserved by every map
in the two isotopies. Thus at each point $D_1 f$ agrees with
$A_1 f$ or $B_1 f$, according to which region contains its
image under $f$, and agrees with $f$ if that image lies in
neither. This proves equality of the fixed sets. Near $a,b$
the correction $D_t$ agrees with $G_t$ for every $t$, so $D_1$
is the identity there. Near every other fixed point $D_t$ is
the identity since $\overline U\cup\overline V\subseteq O$.

Finally put $K_t=G_tD_t^{-1}$. The same compactness argument
for the inverses gives a neighbourhood of both ends fixed
pointwise throughout. $\blacksquare$
