---
name: 'Removing a finite linear obstruction by varying the axis'
order: 45
status: lean
lean: TopologyByExample.JonesAdditive.Schema.advance
---
## Statement

Let $f$ solve a [system of laws](linear-laws.md) $A$. Mark a finite
set $P$ of inputs. Let $H=(h,b)$ be a motion a
[step](analytic-increments.md) of size $c$ from the identity with
$$
f(h(x))=h'(x)f(x)+b(x)\qquad(x\in P).
$$
Take $d>0$ with $c+d\le1/2$. For any one
[bounded test](compact-tests.md) for adjoining a motion to $A$,
there is a motion $G$ one step of size $d$ from $H$ agreeing with
it on the marked verticals, and a number $\delta>0$ such that
every motion a step of size $\delta$ from $G$ passes the test.

## Proof

*Selecting the parameter.* Let $n$ be the length of a coordinate
tuple and $N$ the bound in the test. Take the
[interpolating functions](finite-variation.md) $\psi_j$ for
$P,n,N$. Put
$$
Q_t=\sum_j t_j\psi_j,\qquad h_t=h+Q_t.
$$
For $t$ near zero the bound on $Q_t$ is at most $d$, since one may
sum the bounds on $\psi_j$ weighted by $|t_j|$. Hence $(h_t,b)$
is a [motion](analytic-increments.md) agreeing with $H$ on the
marked verticals.

Let $S\subseteq\mathbb R^n\times\mathbb R^n$ consist of all $(z,t)$
satisfying the old coordinate conditions and the additional
conditions $z_j=h_t(z_i)$ wherever the schema uses the new law.
Take $t$ sufficiently near zero that the step bound holds, with
the [lifting property](../../../theorems/analytic-tangent-projection.md)
for $S$. Use $G=(h_t,b)$.

*Correcting the heights.* For any tuple $z$ in the test with
$(z,t)\in S$, put
$$
r(x)=h_t'(x)f(x)+b(x)-f(h_t(x)).
$$
It vanishes on $P$. Choose $u$ with $Q_u(z_i)=r(z_i)$ for every
$i$ by [finite interpolation](finite-variation.md), then lift it
to an analytic tangent vector $(v,u)$ to $S$ at $(z,t)$.

Every coordinate equation is analytic in $(z,t)$. The old ones
give homogeneous equations on $v$ equal to the linear parts of
the old residuals. Thus the heights $f(z_i)+v_i$ still satisfy
all old equations of the schema. Each new coordinate equation
gives
$$
v_j-h_t'(z_i)v_i=Q_u(z_i)=r(z_i).
$$
This cancels exactly the residual of the new law at the original
heights. All residuals now vanish together, so there can be no
obstruction. [Stability](compact-tests.md) supplies $\delta$.
$\blacksquare$
