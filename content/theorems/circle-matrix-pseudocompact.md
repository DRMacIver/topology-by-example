---
name: Countable prescriptions give pseudocompactness in a product of circles
kind: general
concerns:
  properties: [pseudocompact]
status: lean
lean: TopologyByExample.Alpha.Torus.Full.pseudocompact
---
## Statement

Every [full subset](circle-matrix-connected-rows.md) of $K\times K$
is [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $S$ be full. It is dense, since a basic open neighbourhood
restricts only finitely many coordinates. Suppose a continuous
$f:S\to\mathbb R$ is unbounded above. For each $n\in\mathbb N$ choose
$x_n\in S$ with $f(x_n)>n$ and an ambient basic open neighbourhood
$U_n$ of $x_n$ on whose trace on $S$ we have $f>n$. Collect the
coordinates used by all $U_n$ into a countable set $J\subseteq I$.

Compactness of $K\times K$ gives a cluster point $x$ of $(x_n)$.
Choose $y\in S$ agreeing with $x$ on $J$ in both factors. The
translated sequence $x_n+y-x$ clusters at $y$, and each translated
term still belongs to $U_n$.

Take an integer $N>f(y)$ and an ambient open neighbourhood $V$ of
$y$ with $f<N$ on $V\cap S$. For some $n\ge N$ the translated term
belongs to $V$. Thus $U_n\cap V$ is nonempty and open, so it meets
$S$. This contradicts $f>n$ and $f<N$ there. Applying the same
argument to $-f$ gives the lower bound. $\blacksquare$
