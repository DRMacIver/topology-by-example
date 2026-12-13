---
name: Polish biconnected spaces have countable dispersion sets
kind: implication
hypotheses: [completely-metrizable, separable, biconnected]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.hasCountableDispersionSet_of_polishSpace_biconnected
---
## Statement

Every [separable](../properties/separable.md),
[completely metrizable](../properties/completely-metrizable.md)
[biconnected](../properties/biconnected.md) space
[has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

First, every nondegenerate Polish biconnected space has a countable closed
separator. Otherwise all its closed separators have cardinality
$\mathfrak c$, by the perfect set theorem, and there are at most
$\mathfrak c$ of them. A transfinite recursion chooses two fresh points in
each separator, producing disjoint nondegenerate sets $A,B$ which both meet
every closed separator. Each is connected: a separation of one of these
sets extends, by complete normality, to disjoint open sets $U,V$ of the
ambient space covering it, and the closed separator $X\setminus(U\cup V)$
would miss it. This contradicts the fact that
[two nondegenerate connected subsets of a biconnected space must intersect](disjoint-connected-subsets-of-biconnected.md).

Suppose that no countable subset of $X$ has totally disconnected complement.
For every countable $A\subseteq X$, let $C_A$ be the unique nondegenerate
connected component of $X\setminus A$. Uniqueness follows because any two
nondegenerate connected subsets of a biconnected space intersect. The component
is closed in the Polish subspace $X\setminus A$, so it is Polish. Write
$K_A=\overline{C_A}$, taking the closure in $X$. If $A\subseteq B$, then
$C_B\subseteq C_A$ and $K_B\subseteq K_A$.

Second countability gives a countable subfamily $(K_A)_{A\in\mathcal J}$ with
the same intersection as the whole family: apply the Lindelöf property to
the union of their open complements. Put $A_* = \bigcup_{A\in\mathcal J}A$.
Then $A_*$ is countable, and monotonicity gives
$$
K_{A_*}=\bigcap_{A\text{ countable}}K_A.
$$
In particular, $K_{A_*}$ is the least member of this family.

The nondegenerate Polish biconnected space $C_{A_*}$ has a countable closed
separator $S$. Set $B=A_*\cup S$. The connected set $C_B$ is contained in one
side of the separation of $C_{A_*}\setminus S$. The other side is nonempty and
relatively open in $C_{A_*}$, so some open subset of $X$ meets $C_{A_*}$ and
misses $C_B$. It also misses $K_B$, contradicting
$C_{A_*}\subseteq K_{A_*}\subseteq K_B$. $\blacksquare$
