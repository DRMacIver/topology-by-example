---
name: 'Enumerating partial transversals'
kind: general
status: lean
lean: TopologyByExample.TransversalFans.Thinning.transversals_le
---
## Statement

Let $|K|=\aleph_1$. At any fixed level $n$ there are at
most $2^{\aleph_1}$ [partial transversals](../families/transversal-fans/index.md).

## Proof

Code $B$ by the subset
$$
 \{(x(n),i,x(i)):x\in B,\ i\in\mathbb N\}
 \subseteq K\times\mathbb N\times K.
$$
Each symbol $x(n)$ identifies at most one branch of $B$,
so the code determines every branch and hence $B$.
The set of possible triples has cardinality $\aleph_1$. $\blacksquare$
