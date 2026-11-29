---
name: A linear order whose countable sets are bounded above is ω-bounded if its closed intervals are compact
kind: general
status: lean
lean: TopologyByExample.omegaBounded_of_countable_bddAbove
concerns:
  properties: [omega-bounded, linearly-orderable]
---
## Statement

Let $X$ be a linearly ordered set with a least element $0$. Give $X$ a topology
in which every ray $\{s : s \le b\}$ is closed and every closed interval
$[a, b] = \{s : a \le s \le b\}$ is compact. If every countable subset of $X$ is
bounded above, then $X$ is [ω-bounded](../properties/omega-bounded.md).

## Proof

Let $A \subseteq X$ be countable, and let $b$ be an upper bound of $A$. The ray
$\{s : s \le b\}$ is closed and contains $A$, so it contains $\overline{A}$. This
ray is the closed interval $[0, b]$, which is compact. Hence $\overline{A}$ is a
closed subset of a compact set, and so is compact. $\blacksquare$
