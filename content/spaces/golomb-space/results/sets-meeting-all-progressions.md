---
name: A set meeting every residue class is connected
status: lean
lean: TopologyByExample.ArithProgSpace.isPreconnected_of_meets_progressions
order: 5
---
## Statement

Suppose $S \subseteq X$ meets every residue class modulo every positive integer. Then $S$ is connected in the Golomb space.

## Proof

Since $S$ meets every basic progression, $S$ is dense in $X$. For any open set $U \subseteq X$, the intersection $S \cap U$ is dense in $U$, so the closure $\overline{S \cap U}$ in $X$ contains $\overline{U}$.

Suppose $S \cap U$ and $S \cap V$ are nonempty subsets open in $S$, where $U$ and $V$ are open in $X$. Choose basic progressions $U_a(x) \subseteq U$ and $U_b(y) \subseteq V$ with $\gcd(a, x) = \gcd(b, y) = 1$. By hypothesis, $S$ meets the residue class of $0$ modulo $ab$, so there is a positive multiple $z$ of $ab$ in $S$. Since the closure of each basic progression [contains every multiple of its modulus](multiples-in-closure.md), $z$ belongs to $\overline{U_a(x)} \cap \overline{U_b(y)} \subseteq \overline{U} \cap \overline{V} \subseteq \overline{S \cap U} \cap \overline{S \cap V}$. Because $z \in S$, it lies in the closures of both $S \cap U$ and $S \cap V$ in $S$. Therefore $S$ cannot be written as the union of two disjoint nonempty subsets open in $S$, so $S$ is connected. $\blacksquare$
