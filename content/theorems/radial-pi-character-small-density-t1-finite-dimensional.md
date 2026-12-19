---
name: Cardinality of radial spaces with small density and finite dimension under $T_1$
kind: implication
hypotheses: [radial, countable-pi-character, t1, finite-dimensional, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RadialDense.dimension
---
## Statement

Suppose a [radial](../properties/radial.md) space has
[countable $\pi$-character](../properties/countable-pi-character.md)
and [density at most the continuum](../properties/density-at-most-c.md).
If it has the [$T_1$ property](../properties/t1.md) and
[finite covering dimension](../properties/finite-dimensional.md),
it has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Fix a dense set $D$ of size at most $\mathfrak c$. At any point $x$,
choose a point of $D$ in each member of a countable local $\pi$-base.
The resulting countable set has $x$ in its closure. By radiality a
nonempty subset of it admits a well-order along which it converges
to $x$. This subset is still countable. Enumerate it, repeating if
necessary, and take the running maxima in the well-order. The resulting
sequence is eventually at least any given element, so it converges
to $x$.

Fix a covering dimension bound $n$. Each sequence has at most $n+1$
limits. Indeed, if $x_0,\ldots,x_{n+1}$ were distinct limits, let $U_i$
be the complement of the other $n+1$ points. These form an open cover
by the $T_1$ property. Every shrinking that still covers the space must
contain $x_i$ in its $i$th member. The sequence must eventually be in
all members of any open shrinking, contradicting the dimension bound.

There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ sequences from
$D$, each with only finitely many limits. Every point occurs as a limit,
giving the bound. $\blacksquare$
