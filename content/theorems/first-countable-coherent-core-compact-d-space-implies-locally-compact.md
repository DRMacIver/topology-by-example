---
name: First-countable coherent core-compact d-spaces are locally compact
kind: implication
hypotheses: [first-countable, coherent, core-compact, d-space]
conclusion: locally-compact
status: lean
lean: TopologyByExample.CoherentFirstLocal.locallyCompactSpace_of_dSpace
---
## Statement

Every [first-countable](../properties/first-countable.md)
[coherent](../properties/coherent.md) [core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) is
[locally compact](../properties/locally-compact.md). This includes the
case of first-countable coherent core-compact [T₁ spaces](t1-implies-d-space.md).

## Proof

*Limits of an ultrafilter.* Let $D$ be the set of all limits of an
ultrafilter $\mathcal F$. This set is closed, since every point outside
it has an open neighbourhood whose complement belongs to $\mathcal F$.
We show that if $D\notin\mathcal F$, any two points $a,b\in D$ have a
common upper bound in $D$ for the specialisation order.

Write $\uparrow S$ for the saturation of $S$. Suppose
$H=\uparrow\{a\}\cap\uparrow\{b\}$ misses $D$. Each principal upper
set is compact, so $H$ is compact by coherence. Cover $H$ by finitely
many open sets outside $\mathcal F$ and let $C$ be the complement of
their union. Then $C$ is closed and belongs to $\mathcal F$.

Take decreasing countable neighbourhood bases at $a$ and $b$. Choose
$s_n\in C\setminus D$ in the $n$th neighbourhood of both bases,
avoiding the previously chosen open sets $W_i$ for $i<n$. Then take
an open neighbourhood $W_n$ of $s_n$ outside $\mathcal F$. These
choices are possible since every constraint on $s_n$ belongs to
$\mathcal F$. Thus $s_n$ converges to both $a$ and $b$, and no term
is a cluster point.

Let $S$ be the range of the sequence. Both $S\cup\{a\}$ and
$S\cup\{b\}$ are compact, as are their saturations since open sets
are upper. By coherence the set
$$
C\cap\uparrow(S\cup\{a\})\cap\uparrow(S\cup\{b\})
$$
is compact and contains the sequence. It contains a cluster point,
which cannot lie in $H$ since $C$ misses $H$. It therefore lies above
a term, making that term a cluster point too, a contradiction.

*Compact neighbourhoods.* Given $x$ in an open set $U$, choose an open
neighbourhood $V\ll U$ of $x$ and set
$$
\mathcal B=\{O:O\text{ is open and }V\ll O\},\qquad K=\bigcap\mathcal B.
$$
Then $V\subseteq K\subseteq U$. For each $O\in\mathcal B$,
[interpolation](countable-coherent-core-compact-d-space-implies-locally-compact.md)
gives an open $W$ with $V\ll W\ll O$. Thus $K\subseteq W\ll O$.

Take an ultrafilter containing $K$. Its limit set $D$ meets each
$O\in\mathcal B$, since otherwise open sets outside the ultrafilter
would cover $O$ and finitely many would cover $K$. If $D$ belongs to
the ultrafilter it meets $K$ directly. Otherwise $D$ is nonempty,
closed and directed by the preceding argument, so it has a greatest
point by the $d$-space property. This point belongs to every
$O\in\mathcal B$, as each is upper and meets $D$. Thus every such
ultrafilter has a limit in $K$, proving compactness. $\blacksquare$
