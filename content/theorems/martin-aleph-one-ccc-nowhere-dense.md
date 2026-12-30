---
name: 'Uncountable nowhere dense sets in a Hausdorff ccc space of size aleph one'
kind: general
concerns:
  properties: [countable-chain-condition, t2]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.small
---
## Statement

Assume [Martin's axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
In a Hausdorff space of cardinality $\aleph_1$ satisfying the
countable chain condition, some nowhere dense set is uncountable.

## Proof

Otherwise there is a
[nonempty open set](ccc-countable-nowhere-dense-open-parts.md)
$R$ where every nonempty open subset is uncountable. For each
ordered pair of distinct points choose an open set containing
the first point and missing the second even in its closure.
This uses Hausdorffness. Enumerate these tests as $U_\beta$,
$\beta<\omega_1$.

There are [pairwise intersecting open sets](martin-ccc-open-decisions.md)
$W_\alpha\subseteq R$ deciding all tests through stage $\alpha$.
By the [countable chain condition](ccc-coherent-open-decisions.md),
one of these nonempty open sets $W$ decides every test. No distinct
$x,y$ belong to $W$, since the test containing $x$ and missing $y$
in its closure meets $W$ and its closure fails to contain $W$.
This contradicts the choice of $R$. $\blacksquare$
