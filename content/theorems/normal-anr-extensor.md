---
name: Neighbourhood retracts and extensors for normal spaces
kind: general
concerns: {properties: [normal, t1]}
status: lean
lean: TopologyByExample.normalANR_iff_normalANE
---
## Statement

Let $Y$ be a nonempty [normal](../properties/normal.md)
[T₁](../properties/t1.md) space. The following are equivalent.

1. Whenever $Y$ is embedded as a closed subspace of a normal T₁
   space, some open neighbourhood retracts onto this copy of $Y$.
2. For every closed subspace $A$ of a normal T₁ space $X$, every
   continuous map $f:A\to Y$ extends continuously to some open
   neighbourhood of $A$ in $X$.

Such a space $Y$ is called an **absolute neighbourhood retract for
normal spaces**, or $\operatorname{ANR}(\mathrm{normal})$.

## Proof

Assume the retraction property. Identify each $a\in A$ in
$X\sqcup Y$ with $f(a)$ in $Y$, giving a quotient $W$. The copy
of $Y$ in $W$ is closed and embedded. Indeed, for any closed
$F\subseteq Y$ its full preimage in the sum is $f^{-1}(F)\sqcup F$,
which is closed. Points of $W$ outside $Y$ have singleton preimages,
so $W$ is T₁.

For disjoint closed sets $S,T$ in $W$, separate their traces on $Y$
by a continuous function $u:Y\to[0,1]$ taking values $0$ and $1$
respectively. On $A$ prescribe $u\circ f$, and on the preimages of
$S,T$ in $X$ prescribe the constants $0,1$. These functions agree on
overlaps and their domains are closed. Extend the resulting function
to $X$ by Tietze's theorem. Together with $u$ this induces a continuous
real-valued separator on $W$, so $W$ is normal.

A neighbourhood retraction onto $Y$ now pulls back along $X\to W$
to the required extension. Conversely, apply the extension property
to the inverse of the embedding on a closed copy of $Y$.
$\blacksquare$
