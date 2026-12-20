---
value: true
status: lean
lean: TopologyByExample.LiphamSharp.CountableRatCorkscrew.biconnectedSpace
---
## Proof

The deleted rational Bernstein–Niemytzki corkscrew $B$ is [totally separated](../deleted-rational-bernstein-niemytzki-corkscrew/totally-separated.md), hence totally disconnected. The space $X$ is connected, as it is the union of the connected sets $c_b(Y)$, $b\in B$, and all of these contain the apexes other than $p_0$.

The fibres of $\pi$ are totally disconnected: the fibre over $p_0$ is $B$, the fibre over another apex is a single point, and the fibre over $y\in Y\setminus P$ is discrete, because the sets $c_b(Y\setminus P)$ are open and pairwise disjoint. So if $C\subseteq X$ is connected with at least two points, then $\pi(C)$ is connected with at least two points. Every such subset of $Y$ [contains $a_i$ for all $i$ in a member of the ultrafilter](../countable-metric-bridge-tree/biconnected.md), so two of them have a common apex $q\ne p_0$. As $\pi^{-1}(q)=\{q\}$, any two connected subsets of $X$ with at least two points each contain a common such $q$. Hence $X$ is not the union of two disjoint ones. $\blacksquare$
