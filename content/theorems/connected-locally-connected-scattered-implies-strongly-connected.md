---
name: Connected locally connected scattered spaces are strongly connected
kind: implication
hypotheses: [connected, locally-connected, scattered]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace
---
## Statement

Every [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md),
[scattered](../properties/scattered.md) space is
[strongly connected](../properties/strongly-connected.md).

## Proof

Let $X$ be locally connected and scattered, and let $f : X \to \mathbb{R}$ be continuous. We show
that $f$ is locally constant; when $X$ is also connected, it follows immediately that $f$ is
constant.

Let $U \subseteq X$ be the set of points having an open neighbourhood on which $f$ is constant.
Then $U$ is open, and $f$ is constant on every connected subset of $U$.

Suppose for contradiction that $X \setminus U$ is nonempty. Because $X$ is scattered, there is a
point $p \in X \setminus U$ with a neighbourhood $V$ satisfying $V \cap (X \setminus U) \subseteq \{p\}$.
Since $X$ is locally connected, there is an open connected neighbourhood $C$ of $p$ with
$C \subseteq V$, and then $C \setminus \{p\} \subseteq U$, so $C \cap U = C \setminus \{p\}$ is
open.

Let $y \in C \setminus \{p\}$, and let $K$ be the connected component of $y$ in the open set
$C \cap U$. Because $X$ is locally connected, every connected component of $C \cap U$ is open in
$X$; hence $K$ is open and $(C \cap U) \setminus K$ is also open. If $p \notin \overline{K}$, then
$W = ((C \cap U) \setminus K) \cup (C \setminus \overline{K})$ is an open subset of $X$ disjoint
from $K$ such that $C \subseteq K \cup W$, $y \in C \cap K$ and $p \in C \cap W$, contradicting
the connectedness of $C$. Thus $p \in \overline{K}$. Because $K$ is a connected subset of $U$, the
function $f$ takes the constant value $f(y)$ on $K$, so $K \subseteq f^{-1}(\{f(y)\})$. Since
$f^{-1}(\{f(y)\})$ is closed, $p \in \overline{K} \subseteq f^{-1}(\{f(y)\})$, giving
$f(y) = f(p)$.

Thus $f$ is constant on the open neighbourhood $C$ of $p$, contradicting $p \notin U$. Therefore
$U = X$, so $f$ is locally constant, and connectedness of $X$ forces $f$ to be constant.
$\blacksquare$
