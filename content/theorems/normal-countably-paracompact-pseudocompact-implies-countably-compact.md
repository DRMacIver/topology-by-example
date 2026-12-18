---
name: Normal countably paracompact pseudocompact spaces are countably compact
kind: implication
hypotheses: [normal, countably-paracompact, pseudocompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompact_of_normal_countablyParacompact_pseudocompact
---
## Statement

Every [normal](../properties/normal.md), [countably paracompact](../properties/countably-paracompact.md),
[pseudocompact](../properties/pseudocompact.md) space is [countably compact](../properties/countably-compact.md).

## Proof

Suppose an open cover $(U_n)_{n\in\mathbb N}$ has no finite subcover. The closed sets
$F_n=X\setminus\bigcup_{i<n}U_i$ are nonempty and decrease to the empty set. By the
[decreasing closed-set theorem](countably-paracompact-decreasing-closed-sets.md), there are
decreasing open sets $G_n\supseteq F_n$ with $\bigcap_n\overline{G_n}=\varnothing$.

Normality gives continuous functions $g_n:X\to[0,1]$ equal to one on $F_n$ and zero outside $G_n$.
The sum $h(x)=\sum_n n g_n(x)$ is continuous. Indeed, every point lies outside some
$\overline{G_m}$, and on that entire open neighbourhood all terms with $n\ge m$ vanish.
But $h\ge n$ on the nonempty set $F_n$ for every $n$, contrary to pseudocompactness.
$\blacksquare$
