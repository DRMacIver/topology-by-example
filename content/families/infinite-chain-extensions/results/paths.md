---
name: Path connected subsets
order: 14
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.isPathConnected_iff
---
## Statement

Suppose compact residuals are closed. A nonempty subset $S$ of $E$
is path connected if and only if $\pi[S]$ is path connected.

## Proof

*From $\pi[S]$ to $S$.* Suppose $\pi[S]$ is path connected. Choose a [section](sections.md)
through $S$ over $\pi[S]$. The only choice is at $o$, where we use
any representative in $S$ if one exists. The image of $\pi[S]$ under
this continuous section is path connected. Each remaining point in
$S$ is [comparable](order.md) with the chosen representative of its
fibre. For $x\leq y$ the path constantly $y$ until the last instant,
then $x$, is continuous, so such points can be joined inside $S$.

*From $S$ to $\pi[S]$.* Use [continuity](kernel.md) of $\pi$. $\blacksquare$
