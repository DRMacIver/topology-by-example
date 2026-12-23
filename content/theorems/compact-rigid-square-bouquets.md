---
name: Compact bouquets of rigid squares
kind: general
status: lean
lean: TopologyByExample.ThinBouquet.Compact.Indexed.properties
concerns:
  properties: [path-connected, locally-path-connected, completely-normal, frechet-urysohn, has-countable-dispersion-set, cardinality-c, first-countable, countable-chain-condition]
  spaces: [rigid-square]
---
## Statement

Let $K$ be the [rigid square](../spaces/rigid-square/index.md) and let $p(u)=(0,u)$ be the point of height $u\in[0,1]$ on the left edge of its base square. Let $(t_j)_{j\in J}$ be a family of points of $[0,1]$, and let $B$ be the one-point compactification of the disjoint sum of the spaces $K_j=K\setminus\{p(t_j)\}$, with $\infty$ the added point. Call $B$ a *compact bouquet of rigid squares*.

1. $B$ is [path connected](../properties/path-connected.md), [locally path connected](../properties/locally-path-connected.md), [completely normal](../properties/completely-normal.md) and [Fréchet–Urysohn](../properties/frechet-urysohn.md).
2. If $J\neq\emptyset$, then $B$ has [no countable dispersion set](../properties/has-countable-dispersion-set.md).
3. If $J\neq\emptyset$ and $|J|\le\mathfrak c$, then $|B|=\mathfrak c$.
4. If $J$ is uncountable, then $B$ is not [first countable](../properties/first-countable.md) and does not satisfy the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The rigid square is [compact](../spaces/rigid-square/compact.md) and [metrizable](../spaces/rigid-square/metrizable.md). So each $K_j$ is locally compact and metrizable, and so is the sum $M=\bigsqcup_j K_j$. Hence $B$ is compact and [Hausdorff](one-point-compactification-t2.md).

*The copies of $K$.* For $j\in J$ let $q_j\colon K\to B$ be the inclusion on $K_j$ and let $q_j(p(t_j))=\infty$. It is injective. It is continuous: the preimage of an open subset of $M$ is open, and if $C\subseteq M$ is compact, then $C\cap K_j$ is compact and $q_j^{-1}(B\setminus C)=K\setminus(C\cap K_j)$ is open. Since $K$ is compact and $B$ is Hausdorff, $q_j$ is an embedding with closed image $Q_j$. Any two of the sets $Q_j$ meet exactly in $\infty$, and their union with $\{\infty\}$ is $B$.

*Neighbourhoods of $\infty$.* If $U$ is a neighbourhood of $\infty$, then $Q_j\subseteq U$ for all but finitely many $j$. Indeed, $U$ contains $B\setminus C$ for some compact $C\subseteq M$, and $C$ meets only finitely many summands $K_j$.

*Path connected.* The rigid square is [contractible](../spaces/rigid-square/contractible.md), hence [path connected](contractible-implies-path-connected.md). So every point of $Q_j$ is joined to $\infty$.

*Locally path connected.* The rigid square is [locally connected](../spaces/rigid-square/locally-connected.md), so each [open subset of it is locally injectively path connected](open-subsets-peano-continua-locally-injectively-path-connected.md) and hence [locally path connected](locally-injectively-path-connected-implies-locally-path-connected.md). This applies to $K$ and to the sets $K_j$, which are open in $B$. It remains to consider a neighbourhood $U$ of $\infty$. Let $F$ be the finite set of $j$ with $Q_j\not\subseteq U$. For $j\in F$ choose a path connected open set $V_j\subseteq K$ with $p(t_j)\in V_j$ and $q_j(V_j)\subseteq U$. For $j\notin F$ let $V_j=K$. The set $W=\{\infty\}\cup\bigcup_j q_j(V_j)$ is contained in $U$, and it is path connected, since each $q_j(V_j)$ is path connected and contains $\infty$. Its complement is $\bigcup_{j\in F}q_j(K\setminus V_j)$, a finite union of compact sets. So $W$ is open.

*Completely normal.* The space $M$ is metrizable, hence [perfectly normal](metrizable-implies-perfectly-normal.md) and so [completely normal](perfectly-normal-implies-completely-normal.md). It is Hausdorff and locally compact, so its [one-point compactification is completely normal](one-point-compactification-completely-normal-of-t2.md).

*Fréchet–Urysohn.* Let $A\subseteq B$ and $z\in\overline A$. We find a sequence in $A$ that converges to $z$. If $z\in\overline{A\cap Q_j}$ for some $j$, there is one because $Q_j$ is closed and metrizable. This is the case if $z\in K_j$, since $K_j$ is open. If $\infty\in A$ and $z=\infty$, take a constant sequence. Now let $z=\infty\notin A$, and let $H$ be the set of $j$ for which $A$ meets $Q_j$. If $H$ is finite, then $A$ is the union of the finitely many sets $A\cap Q_j$ with $j\in H$, so $\infty$ lies in the closure of one of them. If $H$ is infinite, choose distinct $j_0,j_1,\dots$ in $H$ and points $a_n\in A\cap Q_{j_n}$. Every neighbourhood of $\infty$ contains all but finitely many of the sets $Q_{j_n}$, so $a_n\to\infty$.

*Dispersion sets.* Let $j\in J$ and suppose that $D\subseteq B$ is countable with $B\setminus D$ totally disconnected. Then $q_j^{-1}(D)$ is countable and $K\setminus q_j^{-1}(D)$ is totally disconnected, since $q_j$ embeds it in $B\setminus D$. But [$K$ has no countable dispersion set](../spaces/rigid-square/has-countable-dispersion-set.md).

*Cardinality.* The compact metrizable space $K$ is second countable, so [it has at most $\mathfrak c$ points](second-countable-t0-implies-cardinality-at-most-c.md). So $|B|\le 1+|J|\cdot\mathfrak c\le\mathfrak c$ if $|J|\le\mathfrak c$. If $J\neq\emptyset$, then $B$ contains a copy of $K$, which contains the points $p(u)$ with $u\in[0,1]$, so $|B|\ge\mathfrak c$.

*Uncountable $J$.* The sets $K_j$ are nonempty, open and pairwise disjoint, so the countable chain condition fails. Let $U_0,U_1,\dots$ be neighbourhoods of $\infty$. For each $n$ only finitely many $j$ satisfy $Q_j\not\subseteq U_n$. So there is a $j$ with $Q_j\subseteq U_n$ for all $n$. Let $x\in K_j$. The neighbourhood $B\setminus\{x\}$ of $\infty$ contains none of the sets $U_n$. So $\infty$ has no countable neighbourhood base. $\blacksquare$
