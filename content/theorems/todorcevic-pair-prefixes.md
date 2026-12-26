---
name: Countably many restrictions of the coherent functions
kind: general
status: lean
lean: TopologyByExample.TodorcevicStrongS.countable_coherentRestrictions
concerns:
  spaces: [omega-one, todorcevic-left, todorcevic-right]
---
## Statement

Let $(e_\alpha:\alpha\to\mathbb N)_{\alpha<\omega_1}$ be the [coherent sequence on the countable ordinals](../spaces/omega-one/results/coherent-sequence.md). For each $\eta<\omega_1$ the set
$$
 \{e_\alpha\mathbin{\upharpoonright}\eta:\eta\le\alpha<\omega_1\}
$$
is countable.

## Proof

Each restriction agrees with $e_\eta$ outside a finite subset of $\eta$, by coherence. It is determined by the finite set of pairs $(\xi,e_\alpha(\xi))$ for $\xi<\eta$ where it differs from $e_\eta$. There are only countably many finite subsets of the countable set $\eta\times\mathbb N$. $\blacksquare$
