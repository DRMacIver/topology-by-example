---
name: Biconnected limit point compact spaces are pseudocompact
kind: implication
hypotheses: [biconnected, limit-point-compact]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.pseudocompactSpace_of_biconnectedSpace_of_limitPointCompact
lean_proof: "TopologyByExample.pseudocompactSpace_of_biconnectedSpace_of_limitPointCompact h2"
---
## Statement

Every [biconnected](../properties/biconnected.md)
[limit point compact](../properties/limit-point-compact.md) space is
[pseudocompact](../properties/pseudocompact.md).

## Proof

Suppose for contradiction that a continuous function $f \colon X \to \mathbb{R}$
is unbounded. Choose recursively a sequence $(x_n)_{n \in \mathbb{N}}$ in $X$
with $|f(x_{n+1})| > |f(x_n)| + 2$ for every $n$. For any infinite set
$N \subseteq \mathbb{N}$, the set $\{x_n : n \in N\}$ is infinite and therefore
has an accumulation point $z \in X$. The open neighbourhood
$W_0 = \{y \in X : ||f(y)| - |f(z)|| < 1\}$ of $z$ contains at most one term
$x_k$ ($k \in N$), since distinct terms differ in $|f|$-value by more than $2$.
Every neighbourhood $W$ of $z$ meets $W_0$ in a neighbourhood containing some
$x_m \neq z$ ($m \in N$), which forces $m = k$; hence $z \neq x_k$ and
$z \in \overline{\{x_k\}}$. Thus $\{x_k, z\}$ is a nondegenerate connected
subset on which $f$ takes the constant value $f(x_k)$. Applying this to the
even indices and to the odd indices produces two disjoint nondegenerate
connected subsets of $X$, contradicting biconnectedness. $\blacksquare$
