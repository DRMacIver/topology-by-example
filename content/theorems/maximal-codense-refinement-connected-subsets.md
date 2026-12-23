---
name: Connected subsets of refinements by maximal codense ideals
kind: general
status: lean
lean: TopologyByExample.LocalRefinement.IsLocal.connected_properties
---
## Statement

Let $X$ be a connected T₁ space with more than one point in which every connected subset is nowhere dense or dense. Let $\mathcal M$ be a [maximal codense ideal](../glossary/maximal-codense-ideal.md) on $X$, and let $Y$ be the [refinement](../glossary/maximal-codense-ideal.md) of $X$ by ideals $\mathcal J_x\subseteq\mathcal M$ with an exceptional set $T$ whose connected subsets have at most one point.

1. If $A$ is a connected subset of $Y$ with more than one point, then $A$ is dense in $Y$ and $X\setminus A\in\mathcal M$.
2. The space $Y$ is [biconnected](../properties/biconnected.md), and it has no [dispersion point](../properties/has-dispersion-point.md).
3. If $X\setminus D\in\mathcal M$ for some countable set $D$, then $Y$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

We use the [basic properties](../glossary/maximal-codense-ideal.md) of refinements. The topology of $Y$ is finer than that of $X$, so $Y$ is T₁, and a connected subset of $Y$ is connected in $X$.

*Part 1.* Let $A$ be connected in $Y$ with more than one point. We first show the following. (∗) *There are no $a\in A\setminus T$, $E\in\mathcal M$ and open $U\subseteq X$ with $a\in U$ and $U\cap A\subseteq E$.* Otherwise the set $(U\setminus T)\setminus(E\setminus\{a\})$ is open in $Y$, and $a$ is its only point in $A$. So $\{a\}$ is open in $A$ for the topology of $Y$. It is also closed, and $A$ has other points. So $A$ is not connected in $Y$, a contradiction.

The set $A$ is connected in $X$ and has more than one point, so it is not contained in $T$. If $A$ is nowhere dense in $X$, then [$A\in\mathcal M$](maximal-codense-ideals.md), and any $a\in A\setminus T$ contradicts (∗) with $U=X$ and $E=A$. So $A$ is dense in $X$. Suppose that $X\setminus A\notin\mathcal M$. Then there are $E\in\mathcal M$ and a nonempty open set $U$ of $X$ with $U\subseteq E\cup(X\setminus A)$, and hence $U\cap A\subseteq E$. The set $U\setminus T$ is open, and it is not empty since $T\in\mathcal M$. So it contains a point $a\in A$, which contradicts (∗). Hence $X\setminus A\in\mathcal M$. A nonempty open subset of $Y$ contains a set $U\setminus E$ with $U$ nonempty and open in $X$ and $E\in\mathcal M$. As $E\cup(X\setminus A)\in\mathcal M$, the set $U\setminus E$ meets $A$. So $A$ is dense in $Y$.

*Part 2.* The space $Y$ is [connected](maximal-codense-refinement-properties.md). Let $A$ and $B$ be disjoint connected subsets of $Y$ with more than one point. By part 1 the set $X=(X\setminus A)\cup(X\setminus B)$ is in $\mathcal M$, which is impossible because $\mathcal M$ is codense. So $Y$ is biconnected.

Suppose that $p$ is a dispersion point of $Y$. So every connected subset of $Y\setminus\{p\}$ has at most one point. The connected T₁ space $Y$ has more than one point, so it is infinite, and $Y\setminus\{p\}$ is not connected. Let $Y\setminus\{p\}=V\cup W$ with disjoint nonempty open sets $V$ and $W$. The set $V\cup\{p\}$ is connected. For suppose that it is the union of disjoint nonempty relatively open sets $V_1$ and $V_2$ with $p\in V_2$. Then $V_1$ is open in $V$, and so in $Y$. Let $O$ be an open subset of $Y$ with $O\cap(V\cup\{p\})=V_2$. Then $Y\setminus V_1=V_2\cup W=O\cup W$ is open as well, and it is not empty. This contradicts the connectedness of $Y$. So $V\cup\{p\}$ is a connected set with more than one point. By part 1 it is dense in $Y$, but it does not meet the nonempty open set $W$, a contradiction.

*Part 3.* Let $A\subseteq X\setminus D$ be connected in $Y$. If $A$ has more than one point, then $X\setminus A\in\mathcal M$ by part 1. The union of this set with $X\setminus D$ is $X$, since $A\cap D$ is empty. This contradicts the codensity of $\mathcal M$. So $D$ is a countable dispersion set. $\blacksquare$
