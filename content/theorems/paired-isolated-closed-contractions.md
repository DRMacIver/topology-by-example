---
name: Lifting pointed contractions to paired isolated and closed points
kind: general
concerns:
  properties: [pointed-contractions, has-closed-point, has-isolated-point]
status: lean
lean: TopologyByExample.TipPair.pointed
---
## Statement

Use the [paired extension](paired-isolated-closed-actions.md) $C(X)$.
For $z\in C(X)$ put $p(z)=z$ on $X$ and $p(u_i)=p(t_i)=i$.
A [pointed contraction](../properties/pointed-contractions.md) of $X$
to $p(z)$ gives a pointed contraction of $C(X)$ to $z$.

## Proof

Order points by $x\le y$ when $y\in\overline{\{x\}}$. Pointwise
comparable continuous maps $f\le g$ are homotopic relative to
their coincidence set, by using $f$ until the last instant and
then $g$.

First move each $u_i$ down to $i$ unless $u_i=z$, leaving all other
points fixed. Contract $X$ to $p(z)$, moving the collapsed points
with their images in $X$ and fixing all $t_i$ and any retained
$u_i$. The retained point still lies above its mark, since this
mark is then the base point of the contraction of $X$.

For continuity, view the homotopy as a map to the space of paths
with the compact-open topology. Its restriction to $X$ is continuous.
Specialisation of paths is pointwise, so the map preserves all the
new specialisations. These conditions suffice by the definition
of the open sets. All stages fix $z$.

The final map $g$ has $p(z)\le g(x)$ for every $x$. Define a map
equal to $z$ on the closed set $g^{-1}(\overline{\{z\}})$ and to
$p(z)$ elsewhere. It is continuous since $p(z)\le z$, and lies
below both $g$ and the constant map at $z$. All three maps agree
at $z$, giving the required relative homotopy. $\blacksquare$
