---
name: Relative homotopies fixing every beat point
kind: general
concerns:
  properties: [finite, t0, pointed-contractions]
status: lean
lean: TopologyByExample.FinitePoset.eq_id_of_homotopicRel
---
## Statement

Let $X$ be a [finite](../properties/finite.md)
[$T_0$ space](../properties/t0.md), ordered by $x \leq y$ when
$x \in \overline{\{y\}}$. Call $x$ a *beat point* if the set of
points strictly above $x$ has a least element or the set of points
strictly below $x$ has a greatest element.

If a self-map of $X$ is homotopic to the identity by a homotopy fixing
every beat point throughout, then it is the identity.

## Proof

The least open neighbourhood of $x$ is $\{y \mid x \leq y\}$, so
continuous maps preserve the order. Suppose that a continuous self-map
$g$ fixes every beat point and lies pointwise above the identity.
If $g$ moves any point, choose a maximal moved point $x$. Then $g(x)>x$,
and for all $y>x$ we have $g(x) \leq g(y)=y$. Thus $g(x)$ is the least
point strictly above $x$, making $x$ a beat point. This contradicts
the choice of $x$. Dually, a map below the identity fixing every beat
point must also be the identity, by considering a minimal moved point.

Write $H_t(x)=H(t,x)$ for the given homotopy, starting at the identity.
For each $t$, all sufficiently close $s$ satisfy $H_t \leq H_s$
pointwise. Indeed, $H_s(x)$ must lie in the least open neighbourhood
of $H_t(x)$ for $s$ near $t$, and there are only finitely many $x$.

It follows that the set of times $t$ with $H_t=\mathrm{id}$ is open,
since then $H_s \geq \mathrm{id}$ forces $H_s=\mathrm{id}$ nearby.
Its complement is also open, since a nearby $H_s=\mathrm{id}$ would
give $H_t \leq \mathrm{id}$, forcing $H_t=\mathrm{id}$. Connectedness
of the interval now gives $H_1=\mathrm{id}$. $\blacksquare$
