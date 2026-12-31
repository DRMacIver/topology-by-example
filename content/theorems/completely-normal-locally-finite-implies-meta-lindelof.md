---
name: Completely normal locally finite spaces are meta-Lindelöf
kind: implication
hypotheses: [completely-normal, locally-finite]
conclusion: meta-lindelof
status: lean
lean: TopologyByExample.metaLindelof_of_completelyNormal_of_locallyFinite
---
## Statement

Every [completely normal](../properties/completely-normal.md) [locally finite](../properties/locally-finite.md) space is [meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

Because the space is locally finite, each point $x$ has a finite neighbourhood, whose interior $F_x$ is a finite open neighbourhood of $x$. The family of open subsets of $F_x$ containing $x$ is nonempty (it contains $F_x$) and finite (as a subset of the power set of $F_x$), so its intersection $M_x$ is a finite open neighbourhood of $x$. For any open neighbourhood $U$ of $x$, the set $U \cap F_x$ belongs to this family, so $M_x \subseteq U \cap F_x \subseteq U$; thus $M_x$ is the smallest open neighbourhood of $x$.

Given any open cover $\mathcal{U}$, each $M_x$ is contained in some member of $\mathcal{U}$, so $\mathcal{V} = \{M_x : x \in X\}$ is an open refinement of $\mathcal{U}$. Fix any point $y \in X$. For any two points $x_1, x_2$ with $y \in M_{x_1} \cap M_{x_2}$, the sets $M_{x_1}$ and $M_{x_2}$ must be comparable by inclusion: otherwise $x_1 \notin M_{x_2}$ and $x_2 \notin M_{x_1}$, so $\overline{\{x_1\}} \cap \{x_2\} = \emptyset$ and $\{x_1\} \cap \overline{\{x_2\}} = \emptyset$. By complete normality, $\{x_1\}$ and $\{x_2\}$ have disjoint open neighbourhoods $W_1$ and $W_2$; by minimality $y \in M_{x_1} \subseteq W_1$ and $y \in M_{x_2} \subseteq W_2$, a contradiction. Thus the finite sets in $\mathcal{V}$ containing $y$ form a chain under inclusion, so cardinality injects them into $\mathbb{N}$. Therefore $\mathcal{V}$ is point-countable. $\blacksquare$
