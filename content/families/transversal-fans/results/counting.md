---
name: 'Counting nodes by countable sets'
order: 6
when: [short]
status: lean
lean: TopologyByExample.TransversalFans.Data.ShortCodes.upper
---
## Statement

Suppose $|K|\le\mathfrak c$. If every node has countable
incidence, or if each pair of distinct nodes has only finitely
many common tips, the whole space has size at most $\mathfrak c$.

## Proof

The number of branches is at most
$\mathfrak c^{\aleph_0}=\mathfrak c$, and their countable subsets
also number at most $\mathfrak c$ by enumerating the nonempty
ones. Code $(n,A)$ by $n$ and a countable subset of $A$. Use
$A$ itself if it is countable, and otherwise choose a countably
infinite subset. In the latter case no other node can contain
all these branches since distinct nodes then have only finitely
many common tips. Thus the code determines the node. $\blacksquare$
