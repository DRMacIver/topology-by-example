---
name: 'Compactness of $\omega$-bounded spaces without uncountable free sequences'
kind: general
concerns:
  properties: [omega-bounded, compact]
status: lean
lean: TopologyByExample.OrdinalContraction.compact_of_no_free
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md) space with no
[free $\omega_1$-sequence](countably-compact-no-free-implies-countable-tightness.md)
is [compact](../properties/compact.md).

## Proof

Suppose $\mathcal U$ is an open cover of $X$ without a finite subcover.
There is no countable subcover either, since $X$ is
[countably compact](omega-bounded-implies-countably-compact.md).

Recursively choose points $x_\alpha$ and finite subfamilies
$\mathcal V_\alpha\subseteq\mathcal U$ for $\alpha<\omega_1$.
The earlier points form a countable set, so their closure is compact.
Choose $\mathcal V_\alpha$ to cover this closure. Then choose $x_\alpha$
outside every member of every $\mathcal V_\beta$ with $\beta\le\alpha$.
Only countably many members of $\mathcal U$ are involved.

At each cut $\alpha$ the earlier points have closure contained in the
open set $\bigcup\mathcal V_\alpha$. All points from $\alpha$ onwards
lie in its closed complement. This makes the sequence free, a contradiction.
$\blacksquare$
