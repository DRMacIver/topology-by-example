---
name: Weakly locally compact quasi-regular spaces are Baire
kind: implication
hypotheses: [weakly-locally-compact, quasi-regular]
conclusion: baire
status: lean
lean: TopologyByExample.QuasiRegularSpace.baire_of_weaklyLocallyCompact
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[quasi-regular](../properties/quasi-regular.md) space is a
[Baire space](../properties/baire.md).

## Proof

Let $D_0,D_1,\ldots$ be dense open sets. In any nonempty open set $U$,
choose a point $x$ and a compact neighbourhood $K$ of $x$. Start the
[nested open set construction](quasi-regular-compact-neighbourhood-implies-second-category.md)
with $U_0=U\cap\operatorname{int} K$, which contains $x$. It gives a
point of $U_0$ in every $D_n$. Thus $\bigcap_n D_n$ meets every
nonempty open set. $\blacksquare$
