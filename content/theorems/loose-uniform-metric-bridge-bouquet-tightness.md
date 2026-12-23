---
name: Countable tightness and sequences in loose uniform metric bridge bouquets
kind: transfer
operator: loose-uniform-metric-bridge-bouquet
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~result.sequential, arg1.sequential]
status: lean
lean: TopologyByExample.MetricBridge.plain_convergence_transfers
lean_proof: "TopologyByExample.MetricBridge.plain_convergence_transfers (A := TopologyByExample.SequentialBridge.I) X true"
---
## Statement

The [loose uniform metric bridge bouquet](../operators/loose-uniform-metric-bridge-bouquet.md) over a space $X$ is [countably tight](../properties/countable-tightness.md) if and only if $X$ is. If the bouquet is a [Fréchet–Urysohn space](../properties/frechet-urysohn.md), so is $X$, and if the bouquet is [sequential](../properties/sequential.md), so is $X$.

## Proof

Countable tightness and the Fréchet–Urysohn property pass to subspaces, and sequentiality passes to closed subspaces. The space $X$ is a closed subspace of the bouquet, which proves everything except that the bouquet is countably tight when $X$ is.

Let $Y$ be the model, the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), let $P$ be its set of apexes and $p$ the apex that is replaced by the base. Write $\pi$ for the projection of the bouquet onto $Y$, and for open $V\subseteq X$ and $U\ni p$ with $U\cap P=\{p\}$ let $C(U,V)$ be the set consisting of $V$ and of the points over $U\setminus P$ in the copies with index in $V$. These sets form neighbourhood bases at the points of $X$. Let $X$ be countably tight, and let $z$ be in the closure of a set $A$ but not in $A$. We look for a countable subset of $A$ with $z$ in its closure. The space $Y$ is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md), so first countable. If $z$ lies in the closure of the part of $A$ in a single copy, there is a sequence in $A$ converging to $z$. This is so if $z\notin X\cup P$, because then the copy containing $z$ is a neighbourhood of $z$. It is also so if $z=p_1$ is the point with the star neighbourhoods: otherwise each copy has a neighbourhood of $p_1$ without points of $A$, and together these form a neighbourhood of $p_1$ in the bouquet that misses $A$.

Let $z$ be a shared point $q\in P\setminus\{p\}$ different from $p_1$. The inverse images under $\pi$ of the members of a countable neighbourhood base of $q$ in $Y$ form a neighbourhood base of $q$, so again a sequence in $A$ converges to $q$.

Let $z\in X$, and let $U_1\supseteq U_2\supseteq\cdots$ be a neighbourhood base of $p$ in $Y$ with $U_n\cap P=\{p\}$. For each $n$ let $T_n$ be the set of all $x\in X$ such that the copy with index $x$ contains a point of $A$ over $U_n$. Every neighbourhood $V$ of $z$ in $X$ meets $T_n$, since $C(U_n,V)$ meets $A$. By the countable tightness of $X$ there is a countable $C_n\subseteq T_n$ with $z\in\overline{C_n}$. For each $x\in C_n$ choose a point $a_{n,x}\in A$ over $U_n$ in the copy with index $x$. The countable set of all the points $a_{n,x}$ has $z$ in its closure. Indeed, a neighbourhood $C(U_n,V)$ of $z$ contains $a_{n,x}$ for every $x\in C_n\cap V$. $\blacksquare$
