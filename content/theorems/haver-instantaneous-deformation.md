---
name: Instantaneous deformation of maps off an unstable point by property C
kind: general
concerns:
  properties: [metrizable, paracompact, normal, compact]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.instantOn_of_proper_propertyC
---
## Statement

Let $a$ be a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$. Suppose there is a continuous closed map
$p:Y\to Z$ with compact fibres, where $Z$ is normal, paracompact and
has [Haver's property $C$](haver-compatible-indices.md).

For any continuous $f:Y\to X$ and any neighbourhood $U$ of $a$, there is
a homotopy $G$ starting at $f$ with $G(y,t)\ne a$ for every $y\in Y$
and $t>0$. It fixes all values of $f$ outside $U$ throughout.

## Proof

Put $r_i=1/(i+1)$. Choose deformations $H_i$ of the identity on $X$
[supported in](unstable-point-local-invariance.md) $U\cap B(a,r_i)$
and missing $a$ at time one. To track every possible choice of times,
let $Q=[0,1]^{\mathbb N}$ and define continuous maps on $Y\times Q$ by
$$
\begin{aligned}
R_0(y,v)&=f(y),\\
R_{i+1}(y,v)&=H_i(R_i(y,v),v_i),\\
S_i(y,v)&=H_i(R_i(y,v),1).
\end{aligned}
$$
For each $i$ the sets $E_{ij}=\{(y,v):d(S_i(y,v),a)>r_j\}$ increase
with $j$ and cover $Y\times Q$. Apply the
[choice of compatible indices on fibres](haver-proper-indices.md)
to $(y,v)\mapsto p(y)$, which is closed with compact fibres by
compactness of $Q$. Pull the resulting functions back along $p$ to
obtain $u_i:Y\to[0,1]$. Each $y$ has $u_i(y)=1$ arbitrarily late.
Whenever $i<j$ and $u_i(y),u_j(y)>0$, the deformation $H_j$ fixes
$S_i(y,v)$ for every $v$.

Now use the times
$$
v_i(y,t)=u_i(y)\min(1,t/r_i).
$$
For $t>0$ there is an $i$ with $v_i(y,t)=1$. At this step the value
becomes $S_i(y,v(y,t))\ne a$. Every later step either runs for zero
time or fixes this value by compatibility. At $t=0$ the value stays
$f(y)$, as it does at every time if $f(y)\notin U$.

Take $G(y,t)$ to be the eventual value. After step $n$ every change
starts and ends in $B(a,r_n)$. Thus $R_n(y,v(y,t))$ differs from
$G(y,t)$ by at most $2r_n$. Uniform convergence proves continuity.
$\blacksquare$
