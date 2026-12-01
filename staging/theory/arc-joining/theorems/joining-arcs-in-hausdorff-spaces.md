---
name: Joining arcs in Hausdorff spaces
kind: general
concerns: {properties: [arc-connected, t2]}
status: lean
lean: TopologyByExample.ArcJoined.trans
---
## Statement

Suppose $x,y,z$ lie in a [Hausdorff](../properties/t2.md) space. If $x$ can be
joined to $y$ and $y$ to $z$ by arcs, then $x$ can be joined to $z$ by an arc
whenever $x\ne z$.

## Proof

We may suppose $y$ differs from both endpoints. Let $p$ be an arc from $x$ to
$y$ and $q$ an arc from $y$ to $z$. The image of $q$ is compact and therefore
closed. Its inverse image under $p$ is a closed subset of $[0,1]$ containing
$1$, so it has a least element $a$. Write $p(a)=q(b)$.

Follow $p$ from time $0$ to $a$, then $q$ from time $b$ to $1$, omitting any
piece with equal endpoints. The two pieces meet only at their common endpoint:
$p(t)$ is outside the image of $q$ for $t<a$, and $q$ is injective.
Reparametrizing the pieces linearly gives an injective path from $x$ to $z$.
$\blacksquare$
