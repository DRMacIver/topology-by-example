---
name: Countable coherent core-compact d-spaces are locally compact
kind: implication
hypotheses: [countable, coherent, core-compact, d-space]
conclusion: locally-compact
status: lean
lean: TopologyByExample.CountableCoherentCore.locallyCompactSpace_of_dSpace
---
## Statement

Every [countable](../properties/countable.md) [coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md) [$d$-space](../properties/d-space.md)
is [locally compact](../properties/locally-compact.md). In particular, this
holds for countable coherent core-compact [T₁ spaces](t1-implies-d-space.md).

## Proof

*The candidate neighbourhood.* Given $x$ in an open set $U$, choose an
open neighbourhood $V$ of $x$ with $V\ll U$. Put
$$
\mathcal B=\{O:O\text{ is open and }V\ll O\},
\qquad K=\bigcap\mathcal B.
$$
Then $V\subseteq K\subseteq U$ and $K$ is saturated. For each
$O\in\mathcal B$ there is an open $W$ with $V\ll W\ll O$.
Indeed, cover $O$ by open sets $A$ with $A\ll B_A\ll O$ for some open
$B_A$, using core-compactness twice. Finitely many $A$ cover $V$.
Take $W$ to be the union of the corresponding $B_A$. The two
way-below relations follow by combining finitely many finite subcovers.

In particular $K\subseteq W\ll O$, so every sequence in $K$ has a
cluster point in $O$. Otherwise each point of $O$ would have an open
neighbourhood containing only finitely many terms. Finitely many of
these neighbourhoods cover $W$, which contains the entire sequence.

*Choosing a subsequence.* Suppose $K$ is not compact. Since $K$ is
countable, choose a countable open cover with no finite subcover.
Choosing the $n$th term outside the first $n$ members gives a sequence
in $K$ with no cluster point in $K$.

List the points of the whole space. At each point, if the current
sequence converges there, retain it. Otherwise, pass to an infinite
subsequence avoiding a neighbourhood of the point. Take a diagonal
subsequence $s$ by choosing a term at each stage with original index
larger than all previous choices. Every cluster point of $s$ is a
limit of $s$, since at each stage either convergence or avoidance of
a neighbourhood persists on the diagonal tail.

*Directedness of the cluster points.* The cluster set $D$ of $s$ is
closed, being the intersection of the closures of the tails. It misses
$K$ but meets every $O\in\mathcal B$. Let $p,q\in D$ and write $S$
for the range of $s$. The sets $S\cup\{p\}$ and $S\cup\{q\}$ are compact
by convergence. Their saturations are compact too, since an open set
covering a set also covers its saturation. By coherence the intersection
of the two saturations is compact. It contains $S$ and therefore
contains a cluster point $r$ of $s$.

Since $K$ is saturated and contains $S$, the point $r$ lies outside
the saturation of $S$. Thus $r$ lies above both $p$ and $q$ in the
specialisation order. This proves that $D$ is directed.

*The contradiction.* The $d$-space property gives a supremum of $D$
in its closure, hence in $D$. Every $O\in\mathcal B$ meets $D$ and
is upward closed, so this supremum belongs to $K$, a contradiction.
Thus $K$ is a compact neighbourhood of $x$ inside $U$. $\blacksquare$
