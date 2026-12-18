---
name: "Asymmetric suspensions are compact"
kind: transfer
operator: asymmetric-suspension
clauses:
  - [result.compact]
status: lean
lean: TopologyByExample.OrdinalSumLeft.compact
---
## Statement

Every [asymmetric suspension](../operators/asymmetric-suspension.md) is [compact](../properties/compact.md).

## Proof

Given an open cover of $S_{\mathrm{asym}}(X)$, choose one member containing $p$ and one containing
$q_0$. Because every open set containing $p$ contains $X \cup \{p\}$ and every open
set containing $q_0$ contains $X$ together with all adjoined points above $q_0$, those
two members cover $S_{\mathrm{asym}}(X)$. $\blacksquare$
