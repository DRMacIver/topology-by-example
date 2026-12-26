---
name: Compact intersections in a crossed extension
kind: transfer
operator: crossed-extension
clauses:
  - [~arg1.compact-open-basis, ~arg1.coherent, ~arg1.well-filtered, result.coherent]
status: lean
lean: TopologyByExample.CrossedExtension.coherent
lean_proof: 'fun _ _ _ ↦ TopologyByExample.CrossedExtension.coherent'
---
## Statement

If $X$ is [coherent](../properties/coherent.md) and
[well-filtered](../properties/well-filtered.md) with a
[basis of compact open sets](../properties/compact-open-basis.md),
the [crossed extension](../operators/crossed-extension.md) $Y$ is coherent.

## Proof

Let $K,L$ be compact saturated subsets of $Y$. Write $K_X,K_Z$ for the
traces of $K$ on the two pieces, and similarly for $L$. The traces on
$X$ are compact and saturated since $X$ is closed, so their intersection
is compact by coherence. Given an open cover of $K\cap L$, let $U$ be
the union of finitely many members covering $K_X\cap L_X$.

*Covering the common root tops.* There are compact open neighbourhoods
$V,W$ of $K_X,L_X$ in $X$ with $V\cap W\subseteq U$. Indeed, any open
neighbourhood of a compact set contains a compact open neighbourhood
by a finite subcover from the basis. Thus each of the two saturated
sets is the intersection of its compact open neighbourhoods. Compact
opens are closed under binary intersections by coherence. Hence the
intersections $V\cap W$ form a nonempty filtered family of compact
saturated sets with intersection $K_X\cap L_X$. Apply well-filteredness
to $U\cap X$.

The set $K\setminus E(V)$ is compact and lies in $Z$, so contains only
finitely many of the tops $m_x$. Indeed, by the
[compactness test for the columns](../spaces/crossed-columns/compact.md),
a compact set meets only finitely many columns below their tops.
Apart from finitely many exceptions, any further top belongs to a child
of one of these columns. The argument works for any number of roots,
and roots have no parents. Similarly $L\setminus E(W)$ contains only
finitely many $m_x$. Every common $m_x$ outside $U$ is in one of these
two differences, since $x\in V\cap W$ would imply $m_x\in U$.
Cover the remaining finitely many common $m_x$ by finitely many more members.

*The other columns.* Each of $K_Z,L_Z$ meets only finitely many
columns below their tops. Except for the $m_x$, each has only finitely
many additional tops outside those columns and their immediate children.
To see this, repeat the two [compactness tests](../spaces/crossed-columns/compact.md),
choosing the countable set of exceptional labels in the second test
to exclude the $r_x$. Every test open then contains every $m_x$, so
adjoining $X$ gives open sets of $Y$ to which compactness of $K$ or
$L$ applies.

In each column met below the top by both sets, their intersection
contains the larger of the two least occupied levels, since the traces
are upper. A single member covering that point covers the rest of
the intersection in the column. Take one such member for each of the
finitely many columns and enlarge $U$ by these and the previous finite
choices.

Apply the preceding finiteness tests again to $K\setminus U$ and
$L\setminus U$, which are compact. No column can now be met below
the top by both sets, since otherwise their larger least level would
still be outside $U$. No $m_x$ remains in both. All but finitely many
remaining common tops must therefore be children of two distinct labels
from a fixed finite set. Two distinct labels have at most two common
children, so only finitely many points remain to cover. $\blacksquare$
