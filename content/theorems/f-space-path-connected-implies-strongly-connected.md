---
name: Path-connected F-spaces are strongly connected
kind: implication
hypotheses:
- f-space
- path-connected
conclusion: strongly-connected
status: lean
lean: TopologyByExample.SatH.stronglyConnected_of_fSpace
---
## Statement

Every [path-connected](../properties/path-connected.md) [F-space](../properties/f-space.md) is
[strongly connected](../properties/strongly-connected.md). More precisely, in an F-space every
continuous real function takes the same value at any two points joined by a path.

## Proof

Let $f$ be continuous, let $\gamma : [0,1] \to X$ be a path with $f(\gamma(0)) < f(\gamma(1))$, and
put $s = f\circ\gamma$ and $a = \tfrac12\bigl(s(0)+s(1)\bigr)$. The set $\{t : s(t) \le a\}$ is closed and
contains $0$; let $t^*$ be its largest element. Then $s(t^*) \le a$, $t^* < 1$, and $s > a$ on
$(t^*, 1]$. Given $\delta > 0$, choose $t_1 \in (t^*, 1]$ so close to $t^*$ that $\gamma(t_1)$ lies in a
prescribed neighbourhood of $\gamma(t^*)$ and put $b = s(t_1) > a$. By the intermediate value theorem
$s$ takes every value in $(a, b)$ on $[t^*, t_1]$. Hence every neighbourhood of $\gamma(t^*)$ contains
points $z$ with $f(z) \in (a, a+\delta)$, for every $\delta > 0$.

Let $w(u) = m\sin(1/m)$ with $m = \max(u - a, 0)$ (and $w = 0$ for $u \le a$). Since
$|w(u)| \le \max(u-a,0)$, the function $w$ is continuous. Moreover $w$ takes both positive and negative
values in every interval $(a, a+\delta)$: at $u = a + 1/r$ one has $w(u) = \sin(r)/r$, which is positive
for $r = \pi/2 + 2\pi n$ and negative for $r = -\pi/2 + 2\pi n$, with $n$ large. Put
$g_1 = \max(w\circ f, 0)$ and $g_2 = \max(-w\circ f, 0)$. These are continuous, and their cozero sets
$\{w\circ f > 0\}$ and $\{w\circ f < 0\}$ are disjoint. By the previous paragraph, $\gamma(t^*)$ lies in the
closure of both. This contradicts the F-space property, which requires disjoint cozero sets to have disjoint
closures. So $f\circ\gamma$ is constant, and as any two points are joined by a path, $f$ is constant.
$\blacksquare$
