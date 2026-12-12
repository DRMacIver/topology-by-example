---
value: true
status: lean
lean: TopologyByExample.Pol.perfectlyNormalT1
---
Pol's space is [strongly collectionwise normal](strongly-collectionwise-normal.md), hence [collectionwise normal](../../theorems/strongly-collectionwise-normal-implies-collectionwise-normal.md) and therefore [normal](../../theorems/collectionwise-normal-implies-normal.md). Distinct sequences are separated by a finite prefix, so singletons are closed.

Let $U$ be open. Fix a prefix length $k$. For each prefix $p$ of length $k$, consider the clopen sets contained in $U$ obtained by prescribing $p$ and requiring all coordinates to lie below one countable ordinal. If the permissible bounds are bounded in $\omega_1$, there are at most countably many. If they are unbounded, the whole prefix cylinder lies in $U$, since each sequence of countable ordinals has a countable bound. In either case enumerate a countable family of clopen sets with the same union, padding with empty sets.

At each index take the union over all prefixes of length $k$. This is clopen because the prefix cylinders form a clopen partition. Taking all lengths and indices covers $U$ by countably many clopen sets. Hence every closed set is a $G_\delta$. $\blacksquare$
