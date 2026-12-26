---
name: Prescribed boundary values after removing a point
kind: general
concerns:
  properties: [contractible, simply-connected, weakly-contractible]
status: lean
lean: TopologyByExample.UnstablePoint.AvoidsOnCylinder.bijective
---
## Statement

Let $a\in X$ and put $P=X\setminus\{a\}$. Suppose every map
$Y\times I\to X$ admits a homotopy missing $a$ at each positive
time. Let $S\subseteq Y$ be a zero set and prescribe values
$b:S\to P$. Inclusion induces a bijection
$$
[Y,P]_{S,b}\ \longrightarrow\ [Y,X]_{S,b}
$$
between homotopy classes of extensions of $b$, where each homotopy
fixes the values on $S$ throughout.

## Proof

Choose a continuous $u:Y\to I$ with $u^{-1}(0)=S$. For a map
$F:Y\times I\to X$ let $G_F(y,t,s)$ be a deformation starting at
$F$ and avoiding $a$ when $s>0$.

Given an extension $f:Y\to X$, apply this to $F(y,t)=f(y)$.
Then $G_F(y,0,su(y))$ deforms $f$ relative to $S$ to a map into $P$.
This proves surjectivity.

Now take $F$ to be a homotopy relative to $S$ between two extensions
into $P$. Put
$$
H(y,t)=G_F(y,t,t(1-t)u(y)).
$$
Where the last argument is zero, $H$ retains the prescribed values
or the original end maps. Everywhere else it misses $a$ by construction.
Thus $H$ gives the required homotopy in $P$. $\blacksquare$

## Examples

The empty set gives free homotopy classes. Taking a singleton zero
set gives based classes. For a [homotopically unstable point](unstable-point-localization.md)
of a metric space the hypothesis holds for
[Menger sources](unstable-point-menger-cylinder.md) and for
[sources mapping properly to normal paracompact spaces with property $C$](unstable-point-proper-cylinder.md).
