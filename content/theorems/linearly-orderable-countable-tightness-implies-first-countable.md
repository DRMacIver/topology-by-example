---
name: Every countably tight linearly orderable space is first countable
kind: implication
hypotheses: [linearly-orderable, countable-tightness]
conclusion: first-countable
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.linearlyOrderable_countablyTight_firstCountable
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space with
[countable tightness](../properties/countable-tightness.md) is
[first countable](../properties/first-countable.md).

## Proof

Fix a linear order generating the topology of $X$ and a point $x \in X$. If $x$ lies in the closure
of $\{y \in X : y < x\}$, countable tightness yields a countable subset $A \subseteq \{y : y < x\}$
with $x \in \overline{A}$, so the rays $(a, \infty)$ for $a \in A$ are cofinal among all left open
rays containing $x$. Otherwise $[x, \infty)$ is already a neighbourhood of $x$. Doing the same on
the right gives countable families $\mathcal{L}$ and $\mathcal{R}$ of one-sided neighbourhoods of
$x$ (including $X$ itself) whose pairwise intersections $L \cap R$ form a countable neighbourhood
base at $x$. $\blacksquare$
