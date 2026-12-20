---
name: Fixed points after adjoining isolated points and a unit
kind: general
concerns: {properties: [t1, fixed-point-property]}
status: lean
lean: TopologyByExample.UnitTips.fixedPoint
---
## Statement

For every [$T_1$ space](../properties/t1.md) $C$ and $p\in C$, the
[space $X(C,p)$](unit-tips-h-space.md) has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $f$ be a continuous self-map. If $f(p)=p$ there is a fixed point.
If $f(p)=t_\beta$, the open set $f^{-1}(\{t_\beta\})$ contains $p$,
so contains all of $T$. In particular $f(t_\beta)=t_\beta$.

Otherwise put $z=f(p)\in(C\setminus\{p\})\cup\{e\}$.
Every neighbourhood of $z$ contains $f(T)$, because its inverse
image is a neighbourhood of $p$. The intersection of all these
neighbourhoods is $\{z\}$. Indeed, if $z=e$, the neighbourhoods
consisting of $e$ and a tail of $T$ suffice. If $z\in C\setminus\{p\}$,
one may use any open neighbourhood of $z$ in $C$ avoiding $p$,
together with any tail of $T$.

Thus $f(T)=\{z\}$. This singleton is closed because its complement
has open trace on $C$ and contains $T$. Since every nonempty open
set meets $T$, the closed set $f^{-1}(\{z\})$ is the entire space.
Hence $f(z)=z$. $\blacksquare$
