---
name: Completely normal spaces are coherent
kind: implication
hypotheses: [completely-normal]
conclusion: coherent
status: lean
lean: TopologyByExample.CompletelyNormalSpace.coherentSpace
---
## Statement

Every [completely normal](../properties/completely-normal.md) space is [coherent](../properties/coherent.md). No separation axiom is assumed.

## Proof

Write $x \le y$ if $x \in \overline{\{y\}}$. A set is saturated exactly when it is an up-set for this preorder. If $x$ and $y$ are incomparable, then neither lies in the closure of the other, so $\{x\}$ and $\{y\}$ are separated sets and complete normality gives them disjoint neighbourhoods. Hence any two points without disjoint neighbourhoods are comparable.

Let $K_1$ and $K_2$ be compact saturated sets and let $\mathcal{F}$ be an ultrafilter on $K_1 \cap K_2$. By compactness $\mathcal{F}$ converges to some $a \in K_1$ and some $b \in K_2$. Two limits of one ultrafilter have no disjoint neighbourhoods, so $a$ and $b$ are comparable, say $b \le a$. Since $K_2$ is an up-set, $a \in K_1 \cap K_2$, and $\mathcal{F}$ converges to $a$. Thus every ultrafilter on $K_1 \cap K_2$ converges in $K_1 \cap K_2$, so this set is compact. $\blacksquare$
