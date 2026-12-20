---
name: Coherent core-compact d-spaces that are W-spaces are locally compact
kind: implication
hypotheses: [coherent, core-compact, d-space, w-space]
conclusion: locally-compact
status: lean
lean: TopologyByExample.locallyCompactSpace_of_coherent_coreCompact_dSpace_wSpace
---
## Statement

Every [coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md) [$d$-space](../properties/d-space.md)
that is a [$W$-space](../properties/w-space.md) is
[locally compact](../properties/locally-compact.md).

## Proof

Let $D$ be the set of limits of an ultrafilter $\mathcal F$. It is closed,
since each nonlimit has an open neighbourhood whose complement belongs to
$\mathcal F$. Suppose $D\notin\mathcal F$. We first show that any two limits
$x,y$ have a common upper bound in $D$ for the specialisation order.

If there were no such bound, the compact set
$H=\uparrow x\cap\uparrow y$ would miss $D$. Here $\uparrow$ denotes
saturation, and compactness follows by coherence. Cover $H$ by finitely
many open sets whose complements belong to $\mathcal F$. The complement
$C$ of their union is closed, belongs to $\mathcal F$ and misses $H$.

Play winning neighbourhood strategies at $x$ and $y$ simultaneously.
At each turn choose the same reply $z_n$ in both neighbourhoods, in
$C\setminus D$ and in all the closed sets chosen at earlier turns.
Then choose a closed member of $\mathcal F$ missing $z_n$, possible since
$z_n$ is a nonlimit. Every finite intersection used to choose a reply
belongs to $\mathcal F$. The sequence tends to both $x$ and $y$, and none
of its terms is a cluster point.

Put $S=\{z_n:n\in\mathbb N\}$. The sets $S\cup\{x\}$ and $S\cup\{y\}$
are compact, as are their saturations. By coherence the intersection of
the saturations is compact. Its intersection with $C$ is compact and
contains the sequence, so contains a cluster point $z$. If any term
were below $z$, it too would be a cluster point. Thus $z$ must be above
both $x$ and $y$, contradicting $C\cap H=\varnothing$.

Now let $x\in U$ with $U$ open. Choose an open $V$ with
$x\in V\ll U$, where $V\ll U$ means that every open cover of $U$ has
a finite subfamily covering $V$. Put
$$L=\bigcap\{O: O\text{ open and } V\ll O\}.$$
Then $V\subseteq L\subseteq U$. For each such $O$,
[interpolation](countable-coherent-core-compact-d-space-implies-locally-compact.md) gives
$V\ll W\ll O$ with $W$ open, so $L\subseteq W$ and $L\ll O$.

Take an ultrafilter containing $L$. Its set of limits $D$ meets each such
$O$, since otherwise finitely many open sets outside the ultrafilter
would cover $L$. If $D$ belongs to the ultrafilter it meets $L$.
Otherwise $D$ is nonempty and directed by the argument above. Its
supremum belongs to $D$ by the $d$-space property, and belongs to every
such $O$ since open sets are upper sets. Thus $L$ is a compact
neighbourhood of $x$ contained in $U$. $\blacksquare$
