---
name: Approximating an interval coordinate by a walk
kind: general
concerns: {properties: [compact, metrizable]}
status: lean
lean: TopologyByExample.OpenProblems.Resolved.Walks.exists_walk_chart
---
## Statement

A **walk** $w:[0,M]\to[0,N]$ has positive integer lengths $M,N$,
starts at $0$, ends at $N$ and takes values strictly between $0$
and $N$ at interior points. On every unit interval between successive
integers it is linear of slope $1$ or $-1$.

Let $K$ be a compact metric space, $u:K\to[0,1]$ continuous with
$u(a)=0$ and $u(b)=1$, and $n\ge2$ an integer. There is an
$\eta>0$ such that for every continuous surjection
$\psi:K\to[0,1]$ with the same values at $a,b$ and fibres of
diameter less than $\eta$, there is a walk $w:[0,M]\to[0,2n]$ with
$$
|w(M\psi(x))-2nu(x)|\le10\qquad(x\in K).
$$

## Proof

Choose $\eta$ so that $nu$ varies by less than $1/2$ between
points at distance less than $\eta$. For a given $\psi$ choose an
integer $m\ge2$ so large that $|\psi(x)-\psi(y)|\le1/m$ forces
$d(x,y)<\eta$. Indeed the absolute difference has a positive
minimum on the compact set where $d(x,y)\ge\eta$, if nonempty.

Choose $x_j$ with $\psi(x_j)=j/m$, using $a,b$ at the ends. Round
$nu(x_j)$ down to an integer and, for $0<j<m$, clamp that integer
to $[1,n-1]$. The resulting integers $c_j$ run from $0$ to $n$ in
steps of size at most one. This follows from the bound $1/2$ on
successive differences before rounding, including the steps at the
two ends. Also $|c_j-nu(x_j)|\le1$.

Set $M=2m$ and $w(2j)=2c_j$. Join successive prescribed values by
two unit steps, using an up step and a down step if the values are
equal. Equal neighbours can occur only at interior heights, where
there is room for this detour. For $j/m\le\psi(x)\le(j+1)/m$,
$w(M\psi(x))$ differs from $2c_j$ by at most two, while $2nu(x)$
differs from $2nu(x_j)$ by less than one. Together with the
rounding error this gives the claimed bound. $\blacksquare$
