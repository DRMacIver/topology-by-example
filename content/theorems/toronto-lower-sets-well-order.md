---
name: The Toronto property for lower sets of a well-order
kind: general
concerns: {properties: [toronto, hereditarily-connected, scattered]}
status: lean
lean: TopologyByExample.OrdinalLower.toronto_iff
---
## Statement

Let $X$ be a well-ordered set whose open sets are exactly its lower sets.
Then $X$ is [Toronto](../properties/toronto.md) if and only if every
proper initial segment has cardinality strictly less than $|X|$.

## Proof

The order can be read from the topology. We have $x\leq y$ exactly when
every open neighbourhood of $y$ contains $x$. This description passes to
subspaces, so a homeomorphism onto a subspace is a strictly increasing map.

Every strictly increasing map $f\colon X\to X$ satisfies $x\leq f(x)$.
Otherwise the least $x$ with $f(x)<x$ would satisfy $f(f(x))<f(x)$,
contradicting minimality. Hence no homeomorphism can map $X$ onto a proper
initial segment, since it would move the first omitted point down. In a
Toronto space this rules out any proper initial segment of full size.

Conversely, the size condition means that the order type of $X$ is the
least ordinal of its cardinality. Any subset of the same cardinality has
order type at most that of $X$ and hence exactly that of $X$. Its subspace
topology consists of the lower sets in the induced order, since each lower
set in the subset is the trace of its downward closure in $X$. Thus an
order isomorphism onto this subset is a homeomorphism. $\blacksquare$
