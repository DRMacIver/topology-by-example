---
name: The pairs of the ultrafilter tree are dense
status: lean
lean: TopologyByExample.PairedTree.exists_partner
---
## Statement

Let $U$ and $V$ be nonempty open subsets of the tree $T$ from which the [space of pairs](../index.md) is formed. Then there is a point $z\in U$ with $\sigma(z)\in V$.

## Proof

Choose $s\in U$ and $t\in V$. We can take $s\ne t$, since otherwise we replace $s$ by some $s^\frown n\in U$. If $s^\frown w\in U$ and $t^\frown w\in V$ for a sequence $w$, then the sets $\{n:s^\frown w^\frown n\in U\}$ and $\{n:t^\frown w^\frown n\in V\}$ belong to the ultrafilter $p$, and so they have a common element. By induction there is a sequence $w$ of length $L(s,t)$ with $s^\frown w\in U$ and $t^\frown w\in V$. These two points form a pair. $\blacksquare$
