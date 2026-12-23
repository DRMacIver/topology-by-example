---
name: Tightness and sequences in countable metric bridge bouquets
kind: transfer
operator: countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.sequential, result.sequential]
  - [~result.sequential, arg1.sequential]
  - [~arg1.t1, ~result.frechet-urysohn, arg1.discrete]
status: lean
lean: TopologyByExample.MetricBridge.final_convergence_transfers
lean_proof: "TopologyByExample.MetricBridge.final_convergence_transfers (A := ℕ) X"
---
## Statement

Let $X$ be a nonempty space. The [countable metric bridge bouquet](../operators/countable-metric-bridge-bouquet.md) over $X$ is [countably tight](../properties/countable-tightness.md) or [sequential](../properties/sequential.md) if and only if $X$ has the same property. If $X$ is a [$T_1$ space](../properties/t1.md) and the bouquet is a [Fréchet–Urysohn space](../properties/frechet-urysohn.md), then $X$ is [discrete](../properties/discrete.md).

## Proof

Let $Y$ be the model, the [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md), let $P$ be its set of apexes and $p$ the apex that is replaced by the base. The space $Y$ is [metrizable](../spaces/countable-metric-bridge-tree/metrizable.md), and every subset of $P$ is closed. For $x\in X$ let $c_x$ be the map of $Y$ onto the copy with index $x$, so that $c_x(p)=x$ and $c_x(q)=q$ for $q\in P\setminus\{p\}$. A subset $S$ of the bouquet is open if and only if $S\cap X$ is open in $X$ and $c_x^{-1}(S)$ is open in $Y$ for all $x\in X$, and the same holds with "closed" in place of "open". In particular $X$ is a closed subspace.

Countable tightness and the Fréchet–Urysohn property pass to subspaces, and sequentiality passes to closed subspaces. So $X$ has each of these properties if the bouquet has it.

*Sequential.* Let $X$ be sequential, and let $S$ be a subset of the bouquet that contains the limits of all convergent sequences in $S$. Then $S\cap X$ and all the sets $c_x^{-1}(S)$ have the same property. They are closed, since $X$ and $Y$ are sequential. So $S$ is closed.

*Countably tight.* Let $X$ be countably tight, and let $z$ be in the closure of a set $A$. If $z=c_x(y)$ with $y\in\overline{c_x^{-1}(A)}$ for some $x$, there is a sequence in $A$ that converges to $z$, since $Y$ is first countable. Suppose that this is not so. Then $z$ does not lie in the open part of a copy. It is not a point $q\in P\setminus\{p\}$ either: otherwise each $x$ has an open $U_x\ni q$ with $U_x\cap P=\{q\}$ that misses $c_x^{-1}(A)$, and the union of the sets $c_x(U_x)$ is a neighbourhood of $q$ that misses $A$. So $z\in X$. Let $T$ be the set of all $x\in X$ with $p\in\overline{c_x^{-1}(A)}$, that is, those $x$ that lie in the closure of the part of $A$ in the copy with index $x$. If $z$ had an open neighbourhood $V$ in $X$ that misses $T$, then each $x\in V$ would have an open $U_x\ni p$ with $U_x\cap P=\{p\}$ that misses $c_x^{-1}(A)$, and the union of the sets $c_x(U_x)$ with $x\in V$ would be a neighbourhood of $z$ that misses $A$. So $z\in\overline T$, and there is a countable $C\subseteq T$ with $z\in\overline C$. For each $x\in C$ there is a countable subset of $A$ with $x$ in its closure. The union of these countable sets has $z$ in its closure.

*Fréchet–Urysohn.* Let $X$ be a $T_1$ space that is not discrete, and suppose that the bouquet is a Fréchet–Urysohn space. Then $X$ is one as well. It has a point $z$ that is not isolated, and a sequence of points $x_n\ne z$ that converges to $z$. We may assume that the $x_n$ are distinct. The space $Y$ is [connected](../spaces/countable-metric-bridge-tree/biconnected.md) with more than one point, so $p$ is not isolated in $Y$, and there is a sequence in $Y\setminus P$ that converges to $p$. Let $A$ be the set of the images of its terms under all the maps $c_{x_n}$. Every $x_n$ lies in $\overline A$, and so does $z$. Hence some sequence in $A$ converges to $z$. If it has infinitely many terms in the copy with index $x_n$ for some $n$, then $z$ lies in that copy, which is closed and meets $X$ only in $x_n\ne z$. Otherwise it has a subsequence with at most one term in each copy. The set of the terms of this subsequence is closed, because it misses $X$ and its trace on each copy has at most one point. It does not contain $z$, which is a contradiction. $\blacksquare$
