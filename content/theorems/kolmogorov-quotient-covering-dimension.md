---
name: "Covering dimension of the Kolmogorov quotient"
kind: general
concerns: {operators: [kolmogorov-quotient], properties: [dim-at-most-one, finite-dimensional]}
status: lean
lean: TopologyByExample.KolmogorovQuotient.coveringDimLe_iff
---
## Statement

For each $n\geq 0$, a space has [covering dimension](../properties/finite-dimensional.md)
at most $n$ if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
does.

## Proof

Every open set is a union of fibres. Taking inverse images therefore
gives a bijection from the opens of the quotient to those of the space,
preserving inclusions and unions in both directions. It transports a
finite open cover and each open shrinking to a cover and shrinking on
the other side. The number of members containing a point equals the
number containing its image. $\blacksquare$
