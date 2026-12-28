---
name: 'The property of Baire in the ambient cube'
order: 19
status: lean
lean: TopologyByExample.Canjar.not_baire_measurable_power
references:
  - source: medini-milovich-2012-ultrafilters
    locator: '§2, p. 3'
    note: 'The one-factor case.'
---
## Statement

As a subset of $2^{J\times\mathbb N}$ the power $p^J$ does not
have the property of Baire. That is, it does not differ from
an open set by a meagre set.

## Proof

Write $X=p^J$. Reversing every bit gives a homeomorphic copy $Y$
disjoint from $X$, since a member of $p$ and its complement cannot
both belong to $p$. Both copies are dense in the cube, since any
finite prescription can be completed by filling the remaining
positions with ones for $X$ and with zeros for $Y$.

Each dense open set of the cube meets both copies in relatively
open dense sets. Hence any residual set, meaning a set containing
a countable intersection of dense open sets, meets each copy
densely by [Baireness of the power](../values/baire.md).

Suppose $X$ agrees with an open set $U$ on a residual set $R$.
Then $R\cap X$ makes $U$ nonempty. But $R\cap Y$ is dense in the
cube and must meet $U$, contradicting agreement there. $\blacksquare$
