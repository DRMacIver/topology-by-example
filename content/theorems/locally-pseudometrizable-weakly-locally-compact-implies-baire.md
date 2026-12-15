---
name: 'Weakly locally compact locally pseudometrizable spaces are Baire spaces'
kind: implication
hypotheses: [locally-pseudometrizable, weakly-locally-compact]
conclusion: baire
status: lean
lean: TopologyByExample.SatK.baireSpace_of_locallyPseudoMetrizable
---
## Statement

Every [locally pseudometrizable](../properties/locally-pseudometrizable.md) space that is
[weakly locally compact](../properties/weakly-locally-compact.md) is a
[Baire space](../properties/baire.md). More generally, a weakly locally compact space is Baire as soon
as each point has an open neighbourhood that is a regular space in the subspace topology; no
separation axiom is assumed on the whole space.

## Proof

Call an open set $U$ *regular* if the subspace $U$ is regular. In a locally pseudometrizable space each
point $x$ has a pseudometrizable neighbourhood $N$, and the interior of $N$ is an open regular
neighbourhood of $x$, since open subspaces of pseudometric spaces are pseudometric and pseudometric
spaces are regular. So it suffices to prove the general statement.

Let $X$ be weakly locally compact with every point in an open regular set. Let $G_0, G_1, \dots$ be
dense open sets and $W$ a nonempty open set; we find a point of $W \cap \bigcap_n G_n$. Choose $x \in W$
with a compact neighbourhood $K$, and cover $K$ by finitely many open regular sets $U_1, \dots, U_m$.

*Step.* Let $V$ be a nonempty open set and $G$ a dense open set. We find a nonempty open $V' \subseteq V$
with $\overline{V'} \cap K \subseteq V \cap G$. Put $V_0 = V$ and treat $U_1, \dots, U_m$ in turn, producing
nonempty open sets $V_0 \supseteq V_1 \supseteq \cdots \supseteq V_m$ such that
$\overline{V_i} \cap U_j \subseteq V \cap G$ for $j \le i$. Given $V_{i-1}$, there are two cases. If
$V_{i-1}$ misses $U_i$, put $V_i = V_{i-1}$; then $\overline{V_i}$ misses the open set $U_i$. If
$V_{i-1}$ meets $U_i$, the set $V_{i-1} \cap U_i \cap G$ is nonempty, because $G$ is dense and the
first two sets are open. By regularity of $U_i$ choose a nonempty open $V_i \subseteq V_{i-1} \cap G$
whose closure in $U_i$ lies in $V_{i-1} \cap G$. Because $U_i$ is open, $\overline{V_i} \cap U_i$ is that
closure in $U_i$, so it lies in $V_{i-1} \cap G \subseteq V \cap G$. Since closures decrease along the
construction, the earlier inclusions are preserved. Take $V' = V_m$. As the $U_i$ cover $K$, we get
$\overline{V'} \cap K \subseteq V \cap G$.

Now put $V_0 = W \cap \operatorname{int} K$, a nonempty open set, and let $V_{n+1}$ be the result of the
step applied to $V_n$ and $G_n$. Then $V_{n+1} \subseteq V_n \subseteq K$, and
$\overline{V_{n+1}} \cap K \subseteq V_n \cap G_n$. The closed sets $\overline{V_n}$ meet the compact
set $K$ in nonempty sets, and any finitely many of them have a common point in $K$ (a point of the
smallest one). Compactness of $K$ gives a point $y \in K$ lying in every $\overline{V_n}$. Then
$y \in \overline{V_{n+1}} \cap K \subseteq V_n \cap G_n$ for every $n$, and $y \in V_0 \subseteq W$.
Hence $y \in W \cap \bigcap_n G_n$. $\blacksquare$
