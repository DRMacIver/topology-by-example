---
name: Compact subsets
order: 8
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.isCompact_iff
---
## Statement

Suppose compact residuals are closed. A subset $S$ of $E$ is compact
if and only if $\pi[S]$ is compact.

## Proof

*From $\pi[S]$ to $S$.* Suppose $\pi[S]$ is compact. If $S$ misses the chain it is a compact
subset of the [embedded copy](kernel.md) of $Z$. Otherwise consider
an open cover of $S$. If $o\in S$, choose a member $U\cup A$
containing $o$. If $o\notin S$, choose a member containing the first
chain point of $S$. In either case this member covers all chain
points of $S$ and also $o$ if present.

The points left to cover lie in $\pi[S]\cap R(U)$, which is compact
because $R(U)$ is closed. This intersection lies in $S$, since
$R(U)$ misses $o$ and all other fibres are singletons. Finitely
many cover members suffice there, completing the finite subcover.

*From $S$ to $\pi[S]$.* The projection of any compact set is compact by
[continuity](kernel.md). $\blacksquare$
