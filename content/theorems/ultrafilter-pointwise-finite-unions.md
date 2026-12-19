---
name: Covering a finite set by one block union does not suffice for the Reznichenko property
kind: general
concerns:
  properties: [omega-choose-groupable, reznichenko, second-countable, metrizable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.ReznichenkoUltrafilter.regression
---
## Statement

There is a second countable metrizable space $X$ passing the
[finite-union test](omega-covers-finite-union-test.md) for open
$\omega$-covers, yet failing the
[groupable ω-subcover property](../properties/omega-choose-groupable.md),
such that $C_p(X)$ fails the [Reznichenko property](../properties/reznichenko.md).

## Proof

Take [a free ultrafilter in Cantor space](../spaces/free-ultrafilter-in-cantor-space/index.md).
Its finite powers are second countable and hence Lindelöf, so the
[finite-power criterion](omega-lindelof-finite-powers.md) gives
$\omega$-Lindelöfness. This suffices for the finite-union test.
But the [coordinate cover](ultrafilter-omega-cover-grouping.md) has
no groupable $\omega$-subcover, and the corresponding
[two-valued functions](ultrafilter-pointwise-reznichenko.md) with
values $0,1$ witness failure of the Reznichenko property. $\blacksquare$
