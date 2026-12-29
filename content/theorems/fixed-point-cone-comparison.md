---
name: Removing fixed points in a ball by comparing radial segments
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Cone.remove
---
## Statement

Let $B$ be the closed unit ball in a finite-dimensional real normed
space $V$, and $e\colon V\to X$ an open embedding into a metric
space. For $x\in B$ put
$$
 L(x)=
 \begin{cases}
 \{0\},&\|x\|<1,\\
 [0,x],&\|x\|=1.
 \end{cases}
$$
Write $f\colon X\to X$ for a continuous map. Suppose a continuous
$\Phi\colon V\to V$ can be approximated uniformly on $B$ by
homeomorphisms of $V$ fixing the complement of the open unit ball,
and suppose
$$
 x,y\in B,\qquad f(e(x))=e(y)
 \quad\Longrightarrow\quad
 \Phi(L(x))\cap L(y)=\varnothing.
$$
Then there is an isotopy $J_t$ of $X$ from the identity, stationary
outside $e(\operatorname{int} B)$, such that
$$
 \operatorname{Fix}(J_1 f)=\operatorname{Fix}(f)\setminus e(B).
$$
In particular $J_1$ is the identity near every remaining fixed point.

## Proof

For a return $f(e(x))=e(y)$ with $x,y\in B$ and any $s,t\in[0,1]$
consider the maximum of
$$
 (1-\|x\|)t,\qquad (1-\|y\|)s,\qquad \|\Phi(tx)-sy\|.
$$
If the first two terms vanish then $tx\in L(x)$ and $sy\in L(y)$,
so the third is positive. The parameter set is compact, so there is
an $\varepsilon>0$ strictly below this maximum for all the parameters.

Use the radial homeomorphism
$$
 R(x)=\frac{\varepsilon}{\varepsilon+\max(0,1-\|x\|)}x,
 \qquad
 R^{-1}(x)=\frac{1+\varepsilon}{\varepsilon+\min(\|x\|,1)}x.
$$
Choose a homeomorphism $H$ as in the hypothesis with error less
than $\varepsilon$. If $R(x)=tx$ and $R(y)=sy$ with the indicated
coefficients, the first two terms of the maximum are at most
$\varepsilon$. Thus $H(R(x))\ne R(y)$ for every return. It follows
that $K=R^{-1}HR$ satisfies $f(e(x))\ne e(K(x))$ for $x\in B$.

Take the Alexander isotopy to $K^{-1}$, conjugating $K^{-1}$ by
the homotheties of ratios $t>0$ and taking the identity at $t=0$.
It fixes the exterior and boundary of $B$. Carry it through $e$
and extend by the identity to get $J_t$. The comparison excludes
fixed points of $J_1 f$ on $e(B)$. At any exterior point $z$,
$J_1 f(z)=z$ is equivalent to $f(z)=z$ since $J_1$ fixes $z$.
$\blacksquare$
