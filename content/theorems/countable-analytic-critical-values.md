---
name: 'Countably many critical values on an arbitrary set'
kind: general
status: lean
lean: TopologyByExample.JonesAdditive.Critical.countable
---
## Statement

Let $S$ be a subset of a finite-dimensional real normed space $E$.
For $x\in S$ let $T_xS$ consist of all vectors $v\in E$ satisfying
$Da(x)v=0$ for every $a\colon E\to\mathbb R$ analytic near $x$ and
vanishing on $S$. Call these the *analytic tangent vectors* to $S$
at $x$. One may use equations defined and vanishing on $S$ only
locally, by extending the function by zero outside its neighbourhood.

Let $g\colon E\to\mathbb R$ be real analytic near each point of $S$.
Suppose that $Dg(x)$ vanishes on $T_xS$ at every $x\in S$.
Then $g[S]$ is countable.

## Proof

Induct on the dimension of $E$, the zero-dimensional case being
immediate. If $B\subseteq S$ then $T_xB\subseteq T_xS$ for $x\in B$,
so the hypothesis passes to subsets.

*Reduction along a regular equation.* Suppose $a$ is analytic near
$x\in B$, vanishes on $B$ and has $\ell=Da(x)\ne0$. Choose $w$
with $\ell(w)=1$. The map
$$
\Phi(y)=y+(a(y)-\ell(y))w
$$
has derivative the identity at $x$ and takes $B$ into $\ker\ell$.
By the analytic inverse function theorem, $\Phi$ has an analytic
local inverse. Restrict that inverse to the hyperplane and denote
the restriction by $\psi$. The nearby part of $B$ is $\psi[C]$
for a subset $C$ of the hyperplane.

By the chain rule $D\psi(u)$ takes $T_uC$ into $T_{\psi(u)}B$.
Indeed compose each equation on $B$ with $\psi$. Thus $g\circ\psi$
satisfies the hypothesis on $C$. Induction shows that $g$ has
countable image on this part of $B$. Whenever such a reduction
works at every point of $B$, second countability gives a countable
subcover of $B$, so $g[B]$ is countable.

*Points with nonzero differential.* If $Dg(x)\ne0$, then some
analytic equation vanishing on $S$ has nonzero differential at $x$.
Otherwise $T_xS=E$. Apply the reduction to the set of all such
points.

*Higher derivatives.* For each $k\ge2$, take the set of points of
$S$ where $D^{k-1}g$ vanishes and $D^kg$ does not. Near each such
point evaluate $D^{k-1}g$ on $k-1$ fixed directions chosen so that
the resulting analytic function has nonzero differential there.
It vanishes on this set, so the reduction applies again.

*Flat points.* At all remaining points every derivative of positive
order vanishes. The convergent Taylor series makes $g$ locally
constant there. A countable subcover again suffices. These countably
many sets exhaust $S$. $\blacksquare$
