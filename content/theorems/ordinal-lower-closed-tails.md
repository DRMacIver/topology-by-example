---
name: Closed sets after appending a final segment to an initial ordinal
kind: general
concerns: {properties: [artinian, hereditarily-connected, t0, countable]}
status: lean
lean: TopologyByExample.LowerOrdinal.closed_tests
---
## Statement

Identify an infinite cardinal $\kappa$ with its initial ordinal. Give
each of the following ordinals the
[lower set topology](ordinal-lower-topology-sizes-and-covers.md).

* On $\kappa$ every nonempty closed set is uncountable exactly when
  $\kappa$ is uncountable.
* On $\kappa+1$ and $\kappa+\omega$ there is a nonempty countable
  closed set.
* On $\kappa+\omega_1$ every nonempty closed set is uncountable.

## Proof

Every nonempty closed set contains a final interval. On $\kappa$ the
complement of a nonempty final interval has size less than $\kappa$,
so each such interval has size $\kappa$. In the next two cases the
appended segment itself is a nonempty countable closed set. In the
last case every nonempty final interval contains a nonempty final
interval of the appended copy of $\omega_1$, hence is uncountable.
$\blacksquare$
