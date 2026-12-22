---
name: Locally compact regular metacompact $G_\delta$ spaces are paracompact
kind: implication
hypotheses: [locally-compact, regular, gdelta-space, metacompact]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_locallyCompact_gdelta_metacompact
---
## Statement

Every [locally compact](../properties/locally-compact.md), [regular](../properties/regular.md), [metacompact](../properties/metacompact.md) [$G_\delta$ space](../properties/gdelta-space.md) is [paracompact](../properties/paracompact.md).

## Proof

The open sets of a space and of its Kolmogorov quotient correspond, with their unions, intersections and inclusions. All the properties in the statement therefore pass between a space and its quotient. A regular $T_0$ space is Hausdorff, so it suffices to treat a Hausdorff space $X$.

Every point has an open neighbourhood with compact closure. A compact $G_\delta$ space is [hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md), so such a neighbourhood and all its open subsets are Lindelöf, and it satisfies the countable chain condition. By metacompactness take a point-finite cover $\mathcal W$ of $X$ by nonempty open sets with compact closures.

*Every $W\in\mathcal W$ meets only countably many members of $\mathcal W$.* The space $W$ is locally compact and Hausdorff, so it is a Baire space, and it satisfies the countable chain condition. The sets in $\mathcal W$ that meet $W$ have nonempty open traces on $W$, and each point of $W$ lies in finitely many of them. A point-finite family of nonempty open sets in such a space [is countable](baire-ccc-metacompact-implies-lindelof.md), by the argument given there.

*A partition of $X$.* Call two members of $\mathcal W$ equivalent if a finite chain of members of $\mathcal W$, each meeting the next, joins them. Each equivalence class is countable by the previous step. The unions of the classes are pairwise disjoint open sets that cover $X$, so each is clopen. Each is a countable union of Lindelöf sets and hence Lindelöf. A regular Lindelöf space is [paracompact](regular-lindelof-implies-paracompact.md). Given an open cover of $X$, take a locally finite open refinement of its trace on each clopen piece. Together these form a locally finite open refinement of the cover. $\blacksquare$
