---
name: "Countably paracompact, Submetrizable implies Regular"
kind: implication
hypotheses: [countably-paracompact, submetrizable]
conclusion: regular
status: lean
lean: TopologyByExample.regularSpace_of_countablyParacompactSpace_of_submetrizableSpace
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md) [submetrizable](../properties/submetrizable.md) space is [regular](../properties/regular.md).

## Proof

Let $X$ be countably paracompact, and let $d$ be a metric on $X$ whose topology is coarser
than that of $X$. Let $F \subseteq X$ be closed and $x \in X \setminus F$. The function
$f(y) = d(y, x)$ is continuous on $X$, and it vanishes only at $x$.

The sets $X \setminus F$ and $G_n = \{y \in X : f(y) > 1/(n+1)\}$, $n \in \mathbb{N}$, form a
countable open cover of $X$, since $f > 0$ on $F$. Let $\mathcal{V}$ be a locally finite
open cover of $X$ refining it, and let $W$ be the union of the members of $\mathcal{V}$
that meet $F$. Then $W$ is open and $F \subseteq W$.

A member $V$ of $\mathcal{V}$ that meets $F$ is not contained in $X \setminus F$, so
$V \subseteq G_n$ for some $n$. Then $f \ge 1/(n+1)$ on $\overline{V}$, so
$x \notin \overline{V}$. Since $\mathcal{V}$ is locally finite, $x$ has an open
neighbourhood $N$ that meets only finitely many members of $\mathcal{V}$. Removing from
$N$ the closures of those members that meet both $N$ and $F$ leaves an open neighbourhood
of $x$ that misses $W$. So $x \notin \overline{W}$, and $X \setminus \overline{W}$ and $W$ are
disjoint open sets containing $x$ and $F$. $\blacksquare$
