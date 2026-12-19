---
name: Compactness from separation by $G_\delta$ sets at cardinality $\aleph_1$
kind: general
concerns:
  properties: [cardinality-aleph-one, countably-compact, compact, lindelof]
status: lean
lean: TopologyByExample.CompactRemainders.compact_of_separated
---
## Statement

Let $H\subseteq K\subseteq X$, where $X$ has
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md), $H$ is
[countably compact](../properties/countably-compact.md) and $K$ is
[Lindelöf](../properties/lindelof.md). Suppose each point of $K\setminus H$
has a sequence of open neighbourhoods in $X$ whose intersection misses $H$.
Then $H$ is [compact](../properties/compact.md).

## Proof

Suppose a cover $\mathcal U$ of $H$ by open subsets of $X$ has no finite
subcover. Enumerate $X$ as $(x_\alpha)_{\alpha<\omega_1}$. Construct
increasing open sets $V_\alpha$ containing $x_\alpha$ whenever $x_\alpha\in K$,
with no finite family from $\mathcal U$ covering $H\setminus V_\alpha$.

At stage $\alpha$ let $W=\bigcup_{\beta<\alpha}V_\beta$. If finitely many
members of $\mathcal U$ covered $H\setminus W$, these together with the
countably many preceding open sets would cover $H$. By countable compactness
a finite subfamily would suffice. Among the preceding sets used, the largest
alone would suffice in place of them all, contradicting the condition at
that stage. If none were used, the original cover had a finite subcover.

Keep $W$ unchanged if $x_\alpha\notin K$. If $x_\alpha\in H$, adjoin any
member of $\mathcal U$ containing it. In the remaining case choose open
neighbourhoods $G_n$ of $x_\alpha$ whose intersection misses $H$. Some
$V_\alpha=W\cup G_n$ works. Otherwise, choosing a finite family on each
$H\setminus(W\cup G_n)$ gives a countable family from $\mathcal U$ which
together with $W$ covers $H$. Countable compactness would give a finite
cover of $H\setminus W$ from $\mathcal U$.

Finally countably many $V_\alpha$ cover $K$. Their indices are bounded
below $\omega_1$, so a single $V_\alpha$ contains $H$, a contradiction.
$\blacksquare$
