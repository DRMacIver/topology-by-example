---
name: Locally compact well-filtered spaces are strongly Choquet
kind: implication
hypotheses: [locally-compact, well-filtered]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.stronglyChoquetSpace_of_locallyCompact_of_wellFiltered
---
## Statement

Every [locally compact](../properties/locally-compact.md) [well-filtered](../properties/well-filtered.md) space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

Let the first player mark a point $x_n$ in an open set $U_n$. By local compactness $x_n$ has a compact neighbourhood
contained in $U_n$. Its [saturation](../glossary/specialisation-preorder.md) $K_n$, the intersection of all open sets
containing it, is compact, since an open cover of the saturation of a compact set covers that compact set, and finitely
many members covering the compact set cover its saturation. Also $K_n\subseteq U_n$. The second player replies with the
interior $V_n$ of $K_n$.

In a play following this strategy, $x_{n+1}\in U_{n+1}\subseteq V_n$. So
$$
U_0\supseteq K_0\supseteq U_1\supseteq K_1\supseteq\cdots
$$
and every $K_n$ is a nonempty compact saturated set. If $\bigcap_nK_n$ were contained in the open set $\emptyset$, then
some $K_n$ would be empty, by well-filteredness. So $\bigcap_nU_n=\bigcap_nK_n$ is nonempty and the second player wins.
$\blacksquare$
