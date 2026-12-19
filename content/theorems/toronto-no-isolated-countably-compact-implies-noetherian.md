---
name: Countably compact Toronto spaces without isolated points are Noetherian
kind: implication
hypotheses: [toronto, ~has-isolated-point, countably-compact]
conclusion: noetherian
status: lean
lean: TopologyByExample.TorontoSpace.noetherian
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[Toronto space](../properties/toronto.md) without
[isolated points](../properties/has-isolated-point.md) is
[Noetherian](../properties/noetherian.md).

## Proof

Finite spaces are Noetherian. In the infinite case, every nonempty open
subspace is [homeomorphic to the whole space](toronto-interior-homeomorphic.md)
and hence countably compact.

Consider an increasing sequence of open sets $U_0\subseteq U_1\subseteq\cdots$.
If their union is empty they all coincide. Otherwise they form a countable
open cover of their union, so finitely many suffice. The last of these
equals the union, and the sequence stabilises. $\blacksquare$
