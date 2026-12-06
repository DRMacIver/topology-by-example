---
name: Hereditarily paracompact compact linearly orderable spaces are first countable
kind: implication
hypotheses:
- compact
- linearly-orderable
- hereditarily-paracompact
conclusion: first-countable
status: lean
lean: TopologyByExample.CompactHausdorff.compact_linearlyOrderable_hereditarilyParacompact_firstCountable
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md) [compact](../properties/compact.md) [linearly orderable](../properties/linearly-orderable.md) space is [first countable](../properties/first-countable.md).

## Proof

Fix a linear order on $X$ generating its topology and let $x \in X$. Consider the open left ray $L = \{y \in X : y < x\}$. Suppose $L$ is nonempty and has no greatest element. We claim $L$ contains a countable cofinal subset. Otherwise, every countable subset $C \subseteq L$ has a strict upper bound $b \in L$, so $\overline{C} \subseteq \{y \in X : y \le b\} \subseteq L$ is a compact subset of $L$; hence $L$ is $\omega$-bounded and in particular countably compact. Since $X$ is hereditarily paracompact, the subspace $L$ is paracompact. Every countably compact paracompact space is compact, so the open cover $\{\{y \in L : y < z\} : z \in L\}$ of $L$ must admit a finite subcover, which would give a greatest element of $L$, a contradiction.

Thus either $L$ is empty, $L$ has a greatest element, or $L$ has a countable cofinal subset; in every case, $\{y \in X : a < y\}$ for countably many $a < x$ (or $X$ itself) generate all open rays from below containing $x$. Applying the exact same argument to the reversed linear order handles the right ray $\{y \in X : x < y\}$. Taking finite intersections produces a countable open neighbourhood base at $x$, so $X$ is first countable. $\blacksquare$
