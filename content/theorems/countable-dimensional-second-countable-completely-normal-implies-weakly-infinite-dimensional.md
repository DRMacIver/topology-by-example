---
name: Second countable completely normal countable-dimensional spaces are weakly infinite-dimensional
kind: implication
hypotheses:
- second-countable
- completely-normal
- countable-dimensional
conclusion: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
---
## Statement

Every [second countable](../properties/second-countable.md) [completely normal](../properties/completely-normal.md) [countable-dimensional](../properties/countable-dimensional.md) space is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

Write $X = \bigcup_{n \in \mathbb{N}} Z_n$ with each $Z_n$ zero-dimensional. For each pair $(A_n, B_n)$ of disjoint closed sets, normality yields open neighbourhoods $U_1 \supseteq A_n$ and $V_1 \supseteq B_n$ with disjoint closures. Because $Z_n$ is Lindelöf and zero-dimensional, $Z_n \cap \overline{U_1}$ and $Z_n \cap \overline{V_1}$ are separated by a clopen partition $Z_n = P \cup Q$. Then $A_n \cup P$ and $B_n \cup Q$ are separated in $X$, so complete normality gives disjoint open sets $U \supseteq A_n \cup P$ and $V \supseteq B_n \cup Q$. Setting $L_n = X \setminus (U \cup V)$ produces a partition between $A_n$ and $B_n$ disjoint from $Z_n$, hence $\bigcap_{n \in \mathbb{N}} L_n = \varnothing$. $\blacksquare$
