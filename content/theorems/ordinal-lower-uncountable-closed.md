---
name: Uncountable closed sets in the lower set topology on an ordinal
kind: general
concerns: {properties: [artinian, hereditarily-connected, t0, countable]}
status: lean
lean: TopologyByExample.LowerOrdinal.uncountableClosed_iff
---
## Statement

In the [lower set topology](ordinal-lower-topology-sizes-and-covers.md)
on an ordinal $\alpha$, every nonempty closed set is uncountable if and
only if $\xi+\omega_1\leq\alpha$ for every $\xi<\alpha$.

## Proof

A closed set containing $\xi$ contains the final interval
$[\xi,\alpha)$, itself closed in the space. Write $\beta$ for its order type. Splitting
the ordinal at $\xi$ gives $\alpha=\xi+\beta$. This interval is
uncountable precisely when $\omega_1\leq\beta$, or equivalently
$\xi+\omega_1\leq\alpha$, since addition on the left by a fixed ordinal
is strictly increasing. $\blacksquare$
