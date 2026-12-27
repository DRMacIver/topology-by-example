---
name: 'When a contraction exists'
status: lean
lean: TopologyByExample.HomogeneousSigma.contractions
order: 12
---
## Statement

The following conditions are equivalent.

* $X$ admits a [pointed contraction](../../../properties/pointed-contractions.md)
  to each point.
* $S(X,I)$ admits a pointed contraction to each point.
* $S(X,I)$ is contractible.
* $S(X,I)$ is [semilocally contractible](../../../properties/semilocally-contractible.md).

## Proof

*From pointed contractions of the factor.* Fix a target $z\in S(X,I)$.
At coordinate $j$ contract $X$ to $z(j)$, keeping $z(j)$ fixed
throughout. Apply these contractions simultaneously. For an initial
tuple $u$, the support at each time lies in
$\operatorname{supp}_b(u)\cup\operatorname{supp}_b(z)$,
since both entries agree with the base off this set. This is a
pointed contraction to $z$, continuous by its coordinates.
Contractibility follows, and gives semilocal contractibility by
taking the entire space as a neighbourhood.

*From semilocal contractibility of the product.* Take a neighbourhood
$V$ of $b$ whose inclusion contracts in $S(X,I)$ by a homotopy $H$.
The path $t\mapsto H(t,b)$ lies in a
[countable sector](separable-images.md) on some $C$. There is a
finite $F\subseteq A$ such that every tuple agreeing with $b$
on $F$ is in $V$.

Fix $a\in X$. Choose $j=(a,i)$ outside $C\cup F$. The
[coordinate line](lines.md) $\ell_{b,j}$ lies in $V$. The formula
$$
(t,y)\longmapsto \pi_j H(t,\ell_{b,j}(y))
$$
starts at $y$ and ends at a constant. At $y=a$ the line gives $b$,
so the path stays at $a$ by the choice of $j$. The final constant
must therefore be $a$. $\blacksquare$
