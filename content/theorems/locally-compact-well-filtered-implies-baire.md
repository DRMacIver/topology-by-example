---
name: Locally compact well-filtered spaces are Baire
kind: implication
hypotheses: [locally-compact, well-filtered]
conclusion: baire
status: lean
lean: TopologyByExample.baireSpace_of_locallyCompact_of_wellFiltered
---
## Statement

Every [locally compact](../properties/locally-compact.md) [well-filtered](../properties/well-filtered.md) space is [Baire](../properties/baire.md).

## Proof

Let $X$ be locally compact and well-filtered, let $(U_n)_{n \in \mathbb{N}}$ be a sequence of dense open subsets of $X$, and let $W_0 \subseteq X$ be nonempty and open. Recursively choose nonempty open sets $V_n$ and compact saturated sets $K_n$ with $V_0 \subseteq K_0 \subseteq W_0 \cap U_0$ and $V_{n+1} \subseteq K_{n+1} \subseteq V_n \cap U_{n+1}$: at each step the intersection with the dense open set $U_n$ is nonempty and open, so local compactness supplies a compact neighbourhood whose saturation is $K_n$ and whose interior is $V_n$. Then $(K_n)_{n \in \mathbb{N}}$ is a decreasing sequence of nonempty compact saturated sets. Well-filteredness applied to $\emptyset$ shows that $\bigcap_n K_n$ is nonempty, and any point in it lies in $W_0 \cap \bigcap_n U_n$. $\blacksquare$
