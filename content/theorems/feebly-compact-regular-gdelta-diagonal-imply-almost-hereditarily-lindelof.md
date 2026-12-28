---
name: Covering an open union by countably many closures
kind: implication
hypotheses: [feebly-compact, regular-gdelta-diagonal]
conclusion: almost-hereditarily-lindelof
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.almostHereditarilyLindelof
---
## Statement

Every [feebly compact](../properties/feebly-compact.md) space with a
[regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
is [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md).

## Proof

For a family of open sets $U_i$ in $X$, let
$V_i=\operatorname{int}\overline{U_i}$. Each $V_i$ is open in the
[compact metrizable semiregularization](feebly-compact-regular-gdelta-diagonal-imply-submetrizable.md)
of $X$. This coarser topology is second countable, hence
[hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md).
Countably many $V_i$ therefore cover $\bigcup_i V_i$. Since
$U_i\subseteq V_i\subseteq\overline{U_i}$, the corresponding closures
$\overline{U_i}$ cover $\bigcup_i U_i$. $\blacksquare$
