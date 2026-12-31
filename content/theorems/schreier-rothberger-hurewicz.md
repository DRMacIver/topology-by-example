---
name: Rothberger spaces are Hurewicz under the selection principles for Schreier sets
kind: implication
hypotheses: [rothberger]
conclusion: hurewicz
axioms: [schreier-principles]
status: lean
lean: TopologyByExample.Schreier.Principles.hurewicz
---
## Statement

Assume the [selection principles for Schreier sets](../axioms/schreier-principles.md).
Every [Rothberger](../properties/rothberger.md) space is
[Hurewicz](../properties/hurewicz.md).

## Proof

If $X$ is empty, empty selections suffice. Otherwise, call an indexed
family of open sets $(V_i)_{i\in\mathbb N}$ *large* if each point
belongs to $V_i$ for infinitely many $i$. We first show that for any
large family there are countably many infinite sets of indices $Y_j$
such that each point belongs to almost every $V_i$ along some $Y_j$.

*Large families.* Put
$$
J=\{B\subseteq\mathbb N:\text{for some }x\in X,\quad
\{i\in B:x\in V_i\}\text{ is finite}\}.
$$
Then $\mathbb N\notin J$ and $J$ is closed under taking subsets and
adjoining finite sets. Call a set outside $J$ *positive*. For any
sequence of positive sets $A_n$, choose $i_n\in A_n$ with $i_n\ge n$
so that $(V_{i_n})_n$ is large. Indeed, split $\mathbb N$ into infinitely
many infinite parts and apply the Rothberger property on each part to
the covers $\{V_i:i\in A_n,\ i\ge n\}$. Since $i_n\ge n$, the range of
the selection is positive.

Suppose that for any infinite sets $Y_j\subseteq\mathbb N$, $j\in\mathbb N$,
some member of $J$ meets every $Y_j$ in an infinite set. The
[argument with Schreier sets in the proof of the Pytkeev property](schreier-strong-fan-pytkeev.md)
then gives a contradiction. It uses only the facts just proved about $J$,
without requiring closure under unions. Thus there are infinite sets $Y_j\subseteq\mathbb N$, $j\in\mathbb N$,
such that each member of $J$ meets some $Y_j$ in a finite set.
Apply this to $\{i:x\notin V_i\}$ for each $x\in X$.

*Eventual coverage.* The Rothberger property implies the
[Menger property](rothberger-implies-menger.md) and hence
[Lindelöfness](menger-implies-lindelof.md). Take a sequence of open
covers of $X$ and list a countable subcover of each as $(U_{n,k})_k$,
allowing repetitions. For each $n$ the sets
$$
W_{n,r}=\bigcap_{m\le n}\bigcup_{k\le r}U_{m,k}
\qquad(r\in\mathbb N)
$$
cover $X$. By the same partition argument choose $g(n)$ so that
$V_n=W_{n,g(n)}$ form a large family. Take $Y_j$ as above for this
family, put $r_j(n)=\min\{i\in Y_j:i>n\}$ and set
$$
b(n)=\max_{j\le n}g(r_j(n)).
$$
Given $x$, fix $j$ such that $x\in V_i$ for almost all $i\in Y_j$.
For all sufficiently large $n$ we have $n\ge j$ and
$x\in V_{r_j(n)}$. Since $r_j(n)>n$, some $U_{n,k}$ with
$k\le b(n)$ contains $x$. This gives the
[indexed Hurewicz criterion](hurewicz-indexed-selections.md).
$\blacksquare$
