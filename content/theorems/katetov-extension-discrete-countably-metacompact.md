---
name: Countable metacompactness in Katětov extensions of discrete spaces
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.discrete, ~result.countably-metacompact, arg1.countable]
status: lean
lean: TopologyByExample.KatetovExtension.countable_of_discrete_of_countablyMetacompact
lean_proof: fun h k ↦ @TopologyByExample.KatetovExtension.countable_of_discrete_of_countablyMetacompact _ _ h k
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md)
of a [discrete](../properties/discrete.md) space $X$ is
[countably metacompact](../properties/countably-metacompact.md),
then $X$ is [countable](../properties/countable.md).

## Proof

Choose free ultrafilters $p_n$ on $\mathbb N$ so that for $i<j$
no map $g:\mathbb N\to\mathbb N$ has $g_*p_i=p_j$.
Here $g_*p$ is the ultrafilter of sets whose preimages belong to $p$.
At each step the earlier ultrafilters exclude at most $\mathfrak c$
choices, one for each of finitely many indices and each map.
There are only countably many principal ultrafilters and
[$2^{\mathfrak c}$ ultrafilters in all](../spaces/stone-cech-naturals/results/cardinality.md).

Let $D_n$ consist of the points of the remainder given by $f_*p_n$
as $f$ runs through all injections from $\mathbb N$ to $X$.
These ultrafilters are free since the preimage of any singleton
is finite. The $D_n$ are disjoint. Indeed, if $f_*p_i=g_*p_j$ with
$i<j$, a left inverse $r$ of $g$ would give $(r\circ f)_*p_i=p_j$.

Any open set containing $D_n$ misses only finitely many points of $X$.
Otherwise take an injection $f$ into the missed set. The trace of the
open set on $X$ must belong to $f_*p_n$, which is impossible since
its preimage is empty.

Now $F_n=\bigcup_{j\ge n}D_j$ is closed since
[the remainder is closed and discrete](katetov-extension-remainder.md).
The $F_n$ decrease to the empty set. Take
[open supersets with empty intersection](countably-metacompact-decreasing-closed-sets.md).
The points of $X$ missed by each of these open sets form a finite
set, and these finite sets cover $X$. $\blacksquare$
