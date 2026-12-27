---
name: 'Real factorization by countable column projections'
order: 10
status: lean
lean: TopologyByExample.Leptin.factor
references:
  - source: reznichenko-sipacheva-2025-weird
    locator: 'p. 1'
    note: 'For the definition of real factorization.'
---
## Statement

With the [Boolean group law](../values/group.md), $Y$ is
$\mathbb R$-factorizable. Every continuous $f:Y\to\mathbb R$
factors through a continuous homomorphism onto a second countable
Hausdorff group.

## Proof

Apply the [column bound](columns.md) with a singleton partner,
using [Lindelöfness](../values/lindelof.md). Take the resulting
countable set $A$ and project every row by $x_j\mapsto x_j\cap A$.
This commutes with symmetric difference and is continuous, since
testing any countable set in the range amounts to testing its
intersection with $A$.

The range in one row is countable and discrete, since a single
test of $A$ determines every entry. The countable product of these
groups is second countable and Hausdorff. Projection maps onto it
and has a continuous section by padding with zeros. Composing $f$
with this section gives the required continuous real function on
the range. $\blacksquare$
