---
name: Ultraconnected spaces with a countable dispersion set are σ-compact
kind: implication
hypotheses: [ultraconnected, has-countable-dispersion-set]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.UltraconnectedSpace.sigmaCompact_of_countableDispersion
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md) is
[σ-compact](../properties/sigma-compact.md).

## Proof

Let $D \subseteq X$ be a countable dispersion set. For any point $d \in X$, the
set $G_d = \{x \in X : d \in \overline{\{x\}}\}$ is compact, because any open
set containing $d$ contains all of $G_d$. If every $x \in X$ satisfies
$d \in \overline{\{x\}}$ for some $d \in D$, then $X = \bigcup_{d \in D} G_d$
is a countable union of compact sets. Otherwise, choose $x \in X$ whose closure
$\overline{\{x\}}$ is disjoint from $D$. Because $\overline{\{x\}}$ is
connected and lies in $X \setminus D$, it is a singleton $\{x\}$. For every
$y \in X$, ultraconnectedness gives a point in
$\overline{\{x\}} \cap \overline{\{y\}}$, which must be $x$, so $X = G_x$ is
compact and in particular σ-compact. $\blacksquare$
