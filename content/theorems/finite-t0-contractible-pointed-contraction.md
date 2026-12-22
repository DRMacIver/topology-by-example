---
name: A basepoint for a contraction of a finite $T_0$ space
kind: general
concerns:
  properties: [finite, t0, contractible, pointed-contractions]
status: lean
lean: TopologyByExample.PointedContractions.exists_of_finite_t0
---
## Statement

Every [contractible](../properties/contractible.md)
[finite](../properties/finite.md) [$T_0$ space](../properties/t0.md)
admits a [pointed contraction](../properties/pointed-contractions.md)
at some point.

## Proof

Write $x \leq y$ if $x \in \overline{\{y\}}$. A finite $T_0$ space is
a partially ordered set in which the open sets are the upward closed
sets. Indeed, the intersection of the finitely many open neighbourhoods
of $x$ is exactly $\{y \mid x \leq y\}$. Thus continuous self-maps are
precisely the order-preserving self-maps.

We argue by induction on the size of the space $X$. Contractibility
implies nonemptiness. A one-point space has the required contraction,
so suppose $X$ has more than one point.

*Finding a point to remove.* Some continuous self-map different from
the identity lies pointwise above or below the identity. To see this,
take a contraction $H$ and write $H_t(x)=H(t,x)$. For each $t$ all
nearby $s$ satisfy $H_t \leq H_s$ pointwise. This follows by continuity
into the least open neighbourhood of each $H_t(x)$ and finiteness of
$X$. If no other continuous map were comparable to the identity, the
times with $H_t=\mathrm{id}$ would form a clopen subset of $[0,1]$.
Near any such time, $H_s \geq \mathrm{id}$ would force equality.
Near any other time, $H_s=\mathrm{id}$ would imply
$H_t \leq \mathrm{id}$, again forcing equality. This contradicts
connectedness since $H_0$ is the identity and $H_1$ is constant.

If $f \geq \mathrm{id}$ is such a nonidentity map, choose a maximal
point $a$ moved by $f$. Then $f(a)>a$ and for every $b>a$ we have
$f(a) \leq f(b)=b$. Thus the strict upper set of $a$ has a least element.
If $f \leq \mathrm{id}$, a minimal moved point has a greatest element
in its strict lower set by the order-reversed argument. A point of
either kind is called a *beat point*.

*Removing a beat point.* Moving $a$ to that least or greatest element
and fixing all other points gives an order-preserving retraction onto
$X \setminus \{a\}$. As a self-map it is pointwise comparable to the
identity. For maps $u \leq v$, using $v$ until the last instant and
$u$ at that instant gives a homotopy. The inverse image of any open
$U$ is
$([0,1) \times v^{-1}(U)) \cup ([0,1] \times u^{-1}(U))$.
Thus the retraction is homotopic to the identity while fixing its image.

The retract is contractible, by restricting a contraction of $X$ and
following it with the retraction. By induction it admits a contraction
fixing some point $e$. First deform $X$ onto the retract as above,
then apply this contraction to the retracted points. The resulting
contraction of $X$ fixes $e$ throughout. $\blacksquare$
