---
name: The tips cannot be deformed into the core
status: lean
lean: TopologyByExample.SpokedCircle.not_homotopic_tips
order: 9
---
## Statement

Let $T=\{o\}\cup\{\alpha_q(1):q\in J\cap\mathbb Q\}$.
No continuous map $T\to X$ with image in $j(A)$ is
[homotopic](../../../glossary/homotopy-and-retract.md) in $X$ to the
inclusion $T\hookrightarrow X$.

## Proof

Suppose $H\colon I\times T\to X$ has $H(\{0\}\times T)\subseteq j(A)$ and
$H(1,x)=x$ for every $x\in T$. We show that the angular paths of these
points would have to realise uncountably many different local extremal
values.

*Lifting the paths.* The set $T$ is compact, since it is the image of
the [compact parameter space](../compact.md) $D$ under
$d\mapsto\Phi(d,1)$. The map $h(t,x)=\pi(H(t,x))$ has $h(1,x)=[0]$.
It has a continuous real lift $L$ with $L(1,x)=0$. Indeed, uniform
continuity gives a subdivision of $I$ such that for any $s,t$ in one
piece every difference $h(t,x)-h(s,x)$ belongs to the arc represented
by $(-1/2,1/2)$. Working backwards on successive pieces $[a,b]$, set
$L(t,x)$ equal to $L(b,x)$ plus the unique representative there of
$h(t,x)-h(b,x)$. This gives continuous functions agreeing at the joins.

*Each rational height occurs.* Fix $q\in J\cap\mathbb Q$ and write
$x=\alpha_q(1)$. The function $m(t)=m_q(H(t,x))$ starts at zero and
ends at one. Let $a$ be its last zero. For $a<t\le 1$ the point
$H(t,x)$ lies on the marked arc and equals $\alpha_q(m(t))$.
Consequently $L(t,x)-E_q(m(t))$ is integer-valued there. It vanishes
at $1$ and is continuous, so it vanishes throughout $[a,1]$.
As $m$ runs through all of $I$, the path $L(\cdot,x)$ has value zero
at both endpoints of $[a,1]$ and maximum $q$ on that interval.

*Closedness forces all heights.* Consider the set of $r\in J$ for
which some $x\in T$ and $0\le a\le u\le 1$ satisfy

$$
L(a,x)=0,\qquad L(u,x)=r,\qquad
\forall t\in I,\quad t\le a\ \text{or}\ L(t,x)\le r.
$$

This is the projection to $J$ of a closed subset of the compact
product $J\times T\times I^2$, since each fixed $t$ gives a closed
condition. It is closed and contains every rational in $J$, so it is
all of $J$. As $r>0$, the maximum occurs strictly inside $[a,1]$.
Thus $r$ is a local maximum value of $L(\cdot,x)$. There are only
countably many $x\in T$ and each such path has
[only countably many local extremal values](../../../theorems/countable-local-extremal-values.md).
This contradicts uncountability of $J$. $\blacksquare$
