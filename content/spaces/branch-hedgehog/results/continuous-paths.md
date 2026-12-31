---
name: 'Continuous maps into the hedgehog are homotopic relative to any set where they agree'
status: lean
lean: TopologyByExample.BranchHedgehog.relative
---
## Statement

Let $X$ be [the hedgehog](../index.md) and let $f,g:Y\to X$ be continuous
maps from any space $Y$. If $f$ and $g$ agree on a set $S\subseteq Y$, they
are [homotopic](../../../glossary/homotopy-and-retract.md) relative to $S$,
by a homotopy that is constant in time at each point of $S$.

## Proof

Write $p_w(y)$ for the height coordinate on arm $w$.
For $x=a_w(t)$ move $x$ towards $y$ by the formula
$$
H_s(x,y)=a_w\bigl(\min\{t,\max\{1-s,p_w(y)\}\}\bigr).
$$
At the root this gives the root independently of the arm.
At $s=0$ it gives $x$. At $s=1$ it gives the lower point
on a common arm, or the root for points on distinct arms.
In particular $H_1(x,y)=H_1(y,x)$. Also $H_s(x,x)=x$.

This motion is continuous where $x$ is off the root, because
there its arm is locally fixed. At the root each coordinate of
the moving point lies between zero and the corresponding
coordinate of $x$. This follows from monotonicity along each
arm and proves continuity there, jointly in the time and
both endpoints.

Follow $H_s(f(z),g(z))$ and then follow $H_s(g(z),f(z))$
backwards. The two motions agree at the joining time and fix
each point of coincidence. $\blacksquare$

Take $Y=X\times X$ with the two projections and let $S$ be the diagonal.
This gives a path between any two points of $X$ that varies continuously
with both endpoints and is constant when they coincide.
