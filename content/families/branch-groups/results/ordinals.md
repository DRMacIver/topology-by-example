---
name: 'A thin family without lists'
order: 15
status: lean
lean: TopologyByExample.ThinBranch.ordinal_case
---
## Statement

On $I=\omega_1$ choose for each nonzero countable ordinal $\alpha$
a sequence $b_\alpha$ with range $\alpha$. The family of these
sequences is thin and does not admit lists.

## Proof

Each countable set of ordinals is bounded in $\omega_1$. It therefore
contains the ranges of only countably many $b_\alpha$.

Given countable lists at all nodes, start with $S_0=\{0\}$. At
each step adjoin every $\alpha$ for which $b_\alpha$ appears on a
list at a node over the current set. The union $S$ after countably
many steps is countable, since distinct $\alpha$ give distinct
sequences. Let $\alpha$ be the least ordinal outside $S$.
All prefixes of $b_\alpha$ lie over $S$ and each uses only finitely
many letters. If the list at any such prefix contained $b_\alpha$, then $\alpha$ would already
have entered $S$ at a finite stage. $\blacksquare$
