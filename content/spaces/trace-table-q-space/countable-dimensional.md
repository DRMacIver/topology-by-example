---
value: false
status: lean
lean: TopologyByExample.TraceQSpace.not_countableDimensional
---
## Proof

In this T₁ space each zero-dimensional subspace is Hausdorff, since
a clopen neighbourhood of one point missing the other separates
the pair. We show that even a cover by countably many Hausdorff
subspaces is impossible.

Suppose such a cover exists. Colour each point by the index $f(x)$ of
a member containing it. For each ordered pair $p=(x,y)$ of distinct
points of the same colour, choose basic open neighbourhoods $U_p$ of
$x$ and $V_p$ of $y$ in $X$ whose intersection misses that colour.
For other pairs put $U_p=V_p=X$.

Apply the [countable representative construction](sigma-discrete.md)
to $I=X^2$, colouring $(x,y)$ by the two colours $f(x),f(y)$ and the
truth value of $x=y$. Record all the tests for both $U_p$ and $V_p$,
including the smaller bounds as before. For each recorded set $C$
put **both** inverse images under the two projections in $\mathcal E_p$.
Call $C$ a root set if both inverse images belong to $\mathcal M$.
Again no nonroot set is recorded at two distinct representatives,
since it has an inverse image outside $\mathcal M$.

Prescribe values above the bounds for all nonroot exclusions of subset
columns at the representatives, possible by the same smaller-bound
argument. Prescribe a positive value in every point column used there.
There are more than $\mathfrak c$ rows satisfying these prescriptions
and avoiding all countable deletions at the representatives and all
first coordinates of exceptional pairs.

Choose two distinct such rows $u,v$ of the same colour which agree
on membership in every $V_a$ for $a\in R$. There are only
$\mathfrak c$ possible patterns, including the colour. Take a
representative $a=(x,y)$ matching $(u,v)$. Then $x\ne y$ and
$f(x)=f(y)=f(u)$. Agreement on root tests and the prescribed values
for the remaining tests give $u\in U_a$ and $v\in V_a$. Thus also
$u\in V_a$ by choice of the pair $u,v$, contradicting the separation
of $x,y$ in their colour. $\blacksquare$
