---
name: Compact connected scattered spaces are strongly connected
kind: implication
hypotheses: [compact, connected, scattered]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_scatteredSpace
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md)
[scattered](../properties/scattered.md) space is
[strongly connected](../properties/strongly-connected.md).

## Proof

Let $X$ be a compact, connected, scattered space, and let $f : X \to \mathbb{R}$ be continuous.
If $X$ is empty, every real function on $X$ is vacuously constant. Suppose $X$ is nonempty.

The image $K = f(X)$ is a nonempty compact connected subset of $\mathbb{R}$, hence a closed
interval $[a, b]$ with $a \le b$. We show that $a = b$. Suppose for contradiction that $a < b$.

Using Zorn's lemma, choose a nonempty closed subset $M \subseteq X$ minimal with respect to
inclusion among closed subsets of $X$ whose image under $f$ equals $[a, b]$. Such a minimal set
exists because $X$ itself is closed with $f(X) = [a, b]$, and for any decreasing chain
$\mathcal{C}$ of nonempty closed subsets of $X$ with $f(C) = [a, b]$ for all $C \in \mathcal{C}$,
the intersection $D = \bigcap \mathcal{C}$ is closed and satisfies $f(D) = [a, b]$: for every
$r \in [a, b]$, the family $\{C \cap f^{-1}(r) : C \in \mathcal{C}\}$ is a decreasing chain of
nonempty closed subsets of the compact space $X$, so its intersection $D \cap f^{-1}(r)$ is
nonempty.

Since $X$ is scattered and $M$ is nonempty, $M$ has a point $x_0 \in M$ that is isolated in $M$:
there is an open set $U \subseteq X$ such that $U \cap M = \{x_0\}$. Then $M' = M \setminus \{x_0\} = M \setminus U$ is closed in $X$ and strictly smaller than $M$. By minimality of $M$,
we cannot have $f(M') = [a, b]$. Since $f(M) = [a, b]$ and $M = M' \cup \{x_0\}$, the only value
in $[a, b]$ that $f(M')$ can miss is $r_0 = f(x_0)$, so $f(M') = [a, b] \setminus \{r_0\}$.

On the other hand, $M'$ is a closed subset of the compact space $X$, hence compact, so $f(M')$ is
compact and therefore closed in $\mathbb{R}$. Because $a < b$, every point $r_0 \in [a, b]$ is a
limit point of $[a, b] \setminus \{r_0\}$ in $\mathbb{R}$, so $[a, b] \setminus \{r_0\}$ is not
closed in $\mathbb{R}$, a contradiction. Hence $a = b$ and $f$ is constant. $\blacksquare$
