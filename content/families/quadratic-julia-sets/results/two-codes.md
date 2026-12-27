---
name: 'The double points of the sign coding'
status: lean
lean: TopologyByExample.existsUnique_other_realJuliaCode_iff
order: 52
---
## Statement

Let $b\le-2$ and $x=\pi_b(s)$ for the [sign coding](sign-coding.md).
There is exactly one other code for $x$ if and only if some iterate
of $x$ equals $0$.

## Proof

*Necessity.* Where an iterate is nonzero its sign is forced. Zero can occur
at most once. Indeed $0$ escapes for $b<-2$, and for $b=-2$ its orbit
is $0,-2,2,2,\ldots$.

*Sufficiency.* If zero occurs, changing just that sign gives
the unique other code, since either weak sign holds at zero and
the point with any prescribed signs is unique. $\blacksquare$
