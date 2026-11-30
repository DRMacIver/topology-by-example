---
name: Countably paracompact hyperconnected spaces are countably compact
kind: implication
hypotheses: [countably-paracompact, hyperconnected]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
cross_ids:
  pi-base: [T000670]
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[hyperconnected](../properties/hyperconnected.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Let $X$ be countably paracompact and hyperconnected, so that any two nonempty
open subsets of $X$ meet. If $X$ is empty, every cover of it has the empty
subcover; otherwise fix a point $x \in X$.

*A locally finite family $\mathcal{V}$ of open sets has only finitely many
nonempty members.* The point $x$ has a neighbourhood $N$ meeting only finitely
many members of $\mathcal{V}$. The interior of $N$ is a nonempty open set, as it
contains $x$, so every nonempty member of $\mathcal{V}$ meets it, hence meets
$N$. So there are only finitely many nonempty members.

*Countable compactness.* Let $\mathcal{U}$ be a countable open cover of $X$, and
let $\mathcal{V}$ be a locally finite open refinement of it covering $X$. Only
finitely many members $V_1, \dots, V_k$ of $\mathcal{V}$ are nonempty, and they
cover $X$. Choose $U_i \in \mathcal{U}$ with $V_i \subseteq U_i$. Then
$U_1, \dots, U_k$ is a finite subcover of $\mathcal{U}$. $\blacksquare$
