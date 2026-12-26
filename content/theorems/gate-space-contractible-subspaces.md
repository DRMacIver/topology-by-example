---
name: Contractible neighbourhoods in a punctured gate space
kind: general
concerns:
  properties: [contractible, compact, weakly-locally-contractible]
  spaces: [punctured-gate-space]
status: lean
lean: TopologyByExample.GateSpace.contractible_neighbourhood_of_bounded
---
## Statement

In the [gate space](../spaces/gate-space/index.md) $X(B,p)$ remove
the apex. Every subset of the resulting space whose radius is bounded
away from zero has a [contractible](../properties/contractible.md)
neighbourhood in that space. This applies in particular to every
compact subset.

## Proof

Write $x=p(b)$. For a natural number $K$ let $D_K$ consist of the
points of positive radius satisfying two further conditions.

* Below the trunk require $x_0<K$.
* At intermediate height require every active label $i$ different
  from $K$ to satisfy $i<K$ and $x_i<K$.

The open set $rK>1$ lies in $D_K$ by the radius bounds. For a subset
whose radii are bounded below by $\delta>0$, choose $K>1/\delta$.
Such a lower bound exists on every nonempty compact subset since
the radius is continuous and positive.

We contract $D_K$ to the trunk point of radius one. The five operations
of the [small deformation](gate-space-small-deformations.md) now run
in time. Let $A,C,D,E,F$ rise linearly from zero to one on successive
fifths of the time interval, with each function zero before its fifth
and one afterwards. Set
$$
\begin{aligned}
q&=\min\{1,(1+A)h+E\},\\
d&=\min\{r,(1+K+x_K)^{-1}\},\\
z&=A\min\{1,2-2h\},\\
\rho&=(1-F)((1-z)r+zd)+F,\\
\mu_i&=\max\{(1-D)\lambda_i,C\mathbf 1_{\{i=K\}}\}.
\end{aligned}
$$
Take radius $\rho$, height $q$, base $b$ and labels $\mu_i$.
The radius remains positive. While $q<1$ it is at most $r$,
and if $C>0$ it equals $d$, since then $A=1$ and $h<1/2$.
Thus there is room for $K$ when it is inserted. Every old label
surviving at an intermediate output height came from an intermediate
input height. All such labels are compatible with $K$ by the defining
conditions of $D_K$, which remain true throughout. A label of value
one persists until $K$ itself has value one.

The term $zd$ tends to zero at the trunk. At intermediate output
heights the old labels have coefficient $1-D$, and whenever this is
positive the original height is intermediate. Boundedness gives
continuity as the coefficient vanishes. Together with the coordinate
scalings at the endpoint heights these facts give a continuous
homotopy. It starts at the identity and ends at the required point.
$\blacksquare$
