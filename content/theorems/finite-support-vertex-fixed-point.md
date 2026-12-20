---
name: Fixed points on the finite-support cube with an added vertex
kind: general
status: lean
lean: TopologyByExample.PilotTail.fixedPointProperty
concerns:
  properties: [fixed-point-property]
---
## Statement

Let $Y$ be the subspace of $[0,1]^{\mathbb N}$ consisting of points with only
finitely many nonzero coordinates. Put
$$E_n=\{x\in Y\mid x_i=0\text{ for all } i\ge n\}.$$
Adjoin a point $v$ to form $T$. Keep $Y$ open with its original topology
and take the sets $T\setminus E_n$ as a neighbourhood base at $v$.

Then $T$ has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Every neighbourhood of $v$ is dense. Indeed, given $x\in Y$, changing its
$n$th coordinate to $1$ gives a sequence which converges both to $x$ and
to $v$ as $n$ tends to infinity. In particular $T$ is connected.

Let $f\colon T\to T$ be continuous. If $f(v)=v$ there is a fixed point.
Otherwise put $y=f(v)\in Y$. No other point of $Y$ can lie in the image.
Two distinct points of $Y$ have disjoint open neighbourhoods in $T$, and
their inverse images would separate a neighbourhood of $v$ from a
nonempty open set.

Thus $f(T)\subseteq\{v,y\}$. This two-point subspace is discrete since $Y$
is open and $y\in E_n$ for some $n$. By connectedness $f$ is constant
with value $y$, so $f(y)=y$. $\blacksquare$
