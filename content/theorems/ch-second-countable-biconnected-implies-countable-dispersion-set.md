---
name: Under CH every second-countable biconnected space has a countable dispersion set
kind: implication
hypotheses: [biconnected, second-countable]
conclusion: has-countable-dispersion-set
axioms: [ch]
status: lean
lean: TopologyByExample.hasCountableDispersionSet_of_secondCountable_biconnected_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[second-countable](../properties/second-countable.md)
[biconnected](../properties/biconnected.md) space has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Suppose that no countable deletion leaves a totally disconnected space.
For every countable $D\subseteq X$, the space $X\setminus D$ then has a
component $C_D$ with at least two points. It is unique, since
[any two nondegenerate connected subsets intersect](disjoint-connected-subsets-of-biconnected.md).
In particular $C_E\subseteq C_D$ whenever $D\subseteq E$.

*Choosing a component.* The union of the open sets
$X\setminus\overline{C_D}$ is already the union of countably many of
them by second countability. Let $A$ be the union of the corresponding
sets $D$. Then $\overline{C_A}=\bigcap_D\overline{C_D}$. Put $C=C_A$.
For every countable $D$, the connected set $C_{A\cup D}$ lies in
$C\setminus D$ and is dense in $C$.

*Preventing separations.* For any two open sets $U,V$ meeting $C$, put
$$
S(U,V)=C\cap\big((U\cap V)\cup(X\setminus(U\cup V))\big).
$$
If this set were countable, its removal would leave a dense connected
subset of $C$ separated by $U$ and $V$. Thus each $S(U,V)$ is uncountable
and by CH has at least $\mathfrak c$ points.

There are at most $\mathfrak c$ such sets, since every open set is a union
of members of a countable base. Start two disjoint subsets of $C$ with
two points each. Well-order the sets $S(U,V)$ in order type at most the
initial ordinal of $\mathfrak c$. At each stage add one fresh point of
the current set to each subset, keeping the two disjoint. This is possible
since fewer than $\mathfrak c$ points have been used.

Each resulting subset is connected. Indeed, a separation by open sets
$U,V$ would make the subset miss $S(U,V)$. The two subsets are disjoint
and nondegenerate, contradicting biconnectedness. $\blacksquare$
