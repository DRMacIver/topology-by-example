---
name: 'The least size of a real set that cannot split finite blocks'
kind: general
concerns:
  properties: [omega-menger]
status: lean
lean: TopologyByExample.PolarizedCovers.critical_splits
---
## Statement

The least size of a set of reals that fails to
[split finite blocks](polarized-omega-covers.md) is $\mathfrak u$,
the least size of a base for a free ultrafilter on $\mathbb N$.

## Proof

[Smaller spaces split finite blocks](polarized-small-splitting.md).
For a witness of size $\mathfrak u$, take a base of this size and
represent its members by their characteristic functions in
$\{0,1\}^{\mathbb N}$. The coordinate membership tests are clopen,
so [the base fails to split finite blocks](polarized-ultrafilter-base.md).
Identify $\{0,1\}^{\mathbb N}$ with the real Cantor set by using
ternary digits $0,2$ in place of the bits $0,1$. This homeomorphism
preserves the open membership tests. $\blacksquare$
