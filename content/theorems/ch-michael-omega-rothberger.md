---
name: An ω-Rothberger subspace of the Michael line with uncountable spread
kind: general
concerns:
  spaces: [michael-line]
  properties: [omega-rothberger, gdelta-diagonal, countable-spread]
axioms: [ch]
status: lean
lean: TopologyByExample.MichaelLine.exists_omegaRothberger_subspace_of_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). The
[Michael line](../spaces/michael-line/index.md) has an
[ω-Rothberger](../properties/omega-rothberger.md) subspace with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) and an
uncountable [discrete](../properties/discrete.md) subspace.

## Proof

Use the [construction of two sequences with prescribed sums](ch-borel-omega-sumset.md)
in the additive group $\mathbb R$. The recursion uses only the
following facts, which hold for $\mathbb R$. The group is a second
countable Baire space, so its finite powers have countable bases. Under
the continuum hypothesis its points, and the closed nowhere dense subsets
of each finite power, can be listed in order type $\omega_1$. For every
prescribed sum $r$ the map $x\mapsto r-x$ is a homeomorphism. Thus the countably many residual requirements on
the two terms at a stage can be met simultaneously by intersecting the
requirements on the first term with the reflected requirements on the
second. This yields two sequences indexed by $\omega_1$ whose ranges
sum to $\mathbb R$ and whose sufficiently late increasing tuples belong
to each prescribed residual set of the corresponding finite power.

At least one range is uncountable, since the sum of two countable sets
is countable. Adjoin the rationals to that range and take the subspace
topology from the Michael line. This subspace is
[ω-Rothberger](michael-omega-rothberger.md). The identity into the
ordinary real line is a continuous injection, so the diagonal is the
inverse image of the ordinary $G_\delta$ diagonal under the product map.
The irrational points form an uncountable discrete subspace since each
is isolated. $\blacksquare$
