---
name: Lindelöf subspaces of Katětov extensions of discrete spaces
kind: general
concerns:
  operators: [katetov-extension]
  properties: [lindelof, discrete, countable]
status: lean
lean: TopologyByExample.KatetovExtension.countable_of_isLindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) subspace of the
[Katětov extension](../operators/katetov-extension.md) of a
[discrete](../properties/discrete.md) space is countable.

## Proof

Let $Y$ be such a subspace, $A$ its set of original points and
$P$ its set of added points. The [remainder is closed and discrete](katetov-extension-remainder.md),
so $P$ is closed and discrete in $Y$, hence countable.

Suppose $A$ is uncountable. Since $|A|\cdot|A|=|A|$, partition $A$
into $|A|$ disjoint sets of size $|A|$. Each ultrafilter in $P$
contains at most one part. Choose a part $B$ belonging to none of
them. Every point of $P$ then has a neighbourhood missing $B$,
since the complement of $B$ in the original space belongs to its
ultrafilter. The original points are isolated, so $B$ is an
uncountable closed discrete subspace of $Y$, a contradiction.
$\blacksquare$
