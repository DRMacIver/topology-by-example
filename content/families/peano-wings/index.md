---
name: Two open half-lines over a space traversed by a proper curve
parameters: 'a nontrivial locally compact, locally connected, second countable Hausdorff space $X$ of finite covering dimension, semilocally contractible and weakly locally simply connected, and a proper continuous surjection $q\colon[0,\infty)\to X$'
conditions:
  - id: simple
    statement: '$X$ is simply connected'
    lean: '(SimplyConnectedSpace (TopologyByExample.DoubleRay.Walk.carrier A))'
  - id: group-tf
    statement: '$\pi_1(X)$ is torsion-free'
    lean: '(TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.DoubleRay.Walk.carrier A))'
  - id: group-infinite
    statement: '$\pi_1(X)$ is not finitely generated'
    lean: '¬TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.DoubleRay.Walk.carrier A)'
  - id: acyclic
    statement: '$X$ is acyclic'
    lean: '(TopologyByExample.AcyclicSpace (TopologyByExample.DoubleRay.Walk.carrier A))'
  - id: euler
    statement: '$X$ has vanishing Euler characteristic'
    lean: '(TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.DoubleRay.Walk.carrier A))'
  - id: homology-tf
    statement: 'the integral homology of $X$ is torsion-free'
    lean: '(TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.DoubleRay.Walk.carrier A))'
  - id: homology-infinite
    statement: 'the integral homology of $X$ is not finitely generated'
    lean: '¬TopologyByExample.FinitelyGeneratedHomologySpace (TopologyByExample.DoubleRay.Walk.carrier A)'
lean:
  binders: '(A : TopologyByExample.DoubleRay.Walk)'
  space: TopologyByExample.DoubleRay.Walk.space A
  module: TopologyByExample.Spaces.DoubleRay.WalkProfile
forms:
  subject: a space with two open half-lines over a proper curve
---
## Definition

Write $R=[0,\infty)$. To $X$ adjoin two copies $W_0,W_1$ of $R$
and two pairs of poles $P_0,P_1$. Write $b(x)$ for the original point
over $x$, $w_i(t)$ for the point at $t$ on the $i$th half-line and
$C_i=W_i\cup P_i$ for the corresponding cap.

Declare a set open if and only if it has open trace on $X$ and on
each half-line and satisfies both of the following conditions.

* If it contains $b(x)$ it contains both $w_i(t)$ for every $t$ with $q(t)=x$.
* If it contains either pole of $P_i$ it contains $C_i$.

These conditions are preserved by arbitrary unions and finite intersections.

For any $U\subseteq X$ define the band
$$
D(U)=b(U)\cup w_0(q^{-1}(U))\cup w_1(q^{-1}(U)).
$$
If $U$ is open, so is $D(U)$ by continuity of $q$.
The open bands form a neighbourhood base along
$b(X)$, which is closed. Each half-line is open and each pole has its
cap as least neighbourhood.

## Description

Every continuous real function is [constant](values/strongly-connected.md),
although the construction retains the fundamental group and integral
homology of $X$. Indeed $D(X)$ retracts onto $b(X)$ by projecting each
wing point $w_i(t)$ to $b(q(t))$. The projection is continuous by the
definition of a band. Every neighbourhood of the image of a point
contains the point itself. Hence the map equal to this retraction at
time zero and to the identity at all positive times is a homotopy.

Each cap contracts to either of its poles by the same argument.
Adjoin the caps to $D(X)$ one at a time. Each is open and meets the
previous open set in a contractible half-line. The fundamental group
is unchanged by van Kampen. In Mayer–Vietoris the map from the homology
of the intersection to that of the cap is an isomorphism, even in
degree zero. Exactness therefore gives isomorphisms from the homology
of the previous open set to that of the union, with either integral or
rational coefficients.
