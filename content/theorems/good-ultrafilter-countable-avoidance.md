---
name: Separating a good ultrafilter from a countable family
kind: general
concerns: {properties: [countable-sets-closed]}
status: lean
lean: TopologyByExample.StarUltrafilters.avoid
---
## Statement

Say that an ultrafilter $p$ on $A$ is **good for** $I$ if for every choice
of $B_s\in p$ indexed by the finite subsets of $I$ there are $D_i\in p$
such that
$$
\bigcap_{i\in s} D_i\subseteq B_s\qquad(0<|s|<\infty).
$$
If $I$ is uncountable and $p$ is good for $I$, every countable family
of ultrafilters on $A$ distinct from $p$ misses some common member of $p$.
In particular, in the Stone space of ultrafilters on $A$ the subspace of
those good for $I$ has [all countable sets closed](../properties/countable-sets-closed.md).

## Proof

For a nonempty family, list its members as $q_0,q_1,\ldots$ with
repetitions allowed. Choose $C_n\in p$ with $C_n\notin q_n$. Use goodness on
$$
B_s=\bigcap_{n<|s|} C_n.
$$
If $q_n$ contained $D_i$ for $n+1$ distinct indices, it would contain
their intersection and hence $C_n$. Thus at most $n$ indices are lost
to $q_n$. The union of these finite sets of indices is countable.
Choose any remaining $i$. The clopen set of ultrafilters containing $D_i$
contains $p$ and misses the family. For the empty family take $A$. $\blacksquare$
