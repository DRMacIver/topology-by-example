---
name: Butterfly wings obstruct extension from a dense image
kind: general
concerns: {properties: [normal]}
status: lean
lean: TopologyByExample.exists_nonextension_of_butterfly
---
## Statement

Let $e : Y \to Z$ be a continuous map with dense image, and let $p \in Z \setminus e(Y)$. Suppose disjoint open sets $U, V \subseteq Z$ satisfy
$$U \cup V = Z \setminus \{p\}, \qquad p \in \overline{U} \cap \overline{V}.$$
Then there is a continuous map $f : Y \to I$ for which no continuous map $g : Z \to I$ satisfies $g \circ e = f$.

## Proof

Because $p \notin e(Y)$ and $U \cup V = Z \setminus \{p\}$ with $U \cap V = \emptyset$, the open preimages $e^{-1}(U)$ and $e^{-1}(V)$ partition $Y$ into two disjoint clopen subsets. Defining $f : Y \to I$ to be $0$ on $e^{-1}(U)$ and $1$ on $e^{-1}(V)$ therefore gives a continuous map.

Suppose for contradiction that a continuous map $g : Z \to I$ satisfies $g \circ e = f$. Then $g$ takes the value $0$ on $U \cap e(Y)$ and the value $1$ on $V \cap e(Y)$. Since $e(Y)$ is dense in $Z$ and $U$ is open, $U \cap e(Y)$ is dense in $U$, so $\overline{U \cap e(Y)} = \overline{U}$. By continuity of $g$, it follows that $g(z) = 0$ for every $z \in \overline{U}$, and similarly $g(z) = 1$ for every $z \in \overline{V}$. Since $p \in \overline{U} \cap \overline{V}$, this gives $0 = g(p) = 1$, a contradiction. $\blacksquare$
