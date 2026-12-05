---
value: true
status: lean
lean: TopologyByExample.UltrafilterRudinDowker.biconnectedSpace
---
Because $X$ is [hyperconnected](hyperconnected.md), it is connected. We show that every connected subset $S \subseteq X$ with at least two points satisfies $\iota_{\mathbb{N}}^{-1}(S) \in F$.

Suppose for contradiction that $S \subseteq X$ is connected, has at least two points, and satisfies $\iota_{\mathbb{N}}^{-1}(S) \notin F$. Since $F$ is an ultrafilter, $W = \mathbb{N} \setminus \iota_{\mathbb{N}}^{-1}(S)$ belongs to $F$.

*Case $\iota_{\mathbb{N}}^{-1}(S)$ is nonempty.* Choose $n \in \iota_{\mathbb{N}}^{-1}(S)$, so $\iota_{\mathbb{N}}(n) \in S$. The set $O = \iota_{\mathbb{N}}(W \cup \{n\})$ has $\iota_R$-preimage $\emptyset$ (open in $R$) and $\iota_{\mathbb{N}}$-preimage $W \cup \{n\} \in F$, so $O$ is open in $X$. Because $F$ is free, $O' = X \setminus \{\iota_{\mathbb{N}}(n)\}$ is also open in $X$. These two open sets cover $S$, and $S \cap O = \{\iota_{\mathbb{N}}(n)\}$ is nonempty and disjoint from $O'$. Since $S$ has at least two points, $S \cap O'$ is also nonempty. Thus $S$ is the union of two disjoint nonempty sets open in $S$, contradicting connectedness of $S$.

*Case $\iota_{\mathbb{N}}^{-1}(S)$ is empty.* Then $S \subseteq \iota_R(R)$. For any two distinct points $x, y \in R$, there is a coordinate $k \ge 1$ with $x(k) \ne y(k)$; assuming without loss of generality $x(k) < y(k)$ (otherwise exchange the roles of $x$ and $y$), the basic clopen set $\{z \in R : z(k) \le x(k)\}$ separates $x$ from $y$, so $R$ is totally disconnected. Since $\iota_R : R \to X$ is an embedding, $\iota_R(R)$ is totally disconnected as well, contradicting that $S$ is connected and has at least two points.

Now suppose $X = A \cup B$ is a partition of $X$ into two disjoint connected subsets. If both $A$ and $B$ had at least two points, then both $\iota_{\mathbb{N}}^{-1}(A)$ and $\iota_{\mathbb{N}}^{-1}(B)$ would belong to $F$, so their intersection $\iota_{\mathbb{N}}^{-1}(A \cap B)$ would belong to $F$ and hence be nonempty, contradicting $A \cap B = \emptyset$. Therefore at least one of $A$ and $B$ has at most one point, so $X$ is [biconnected](../../properties/biconnected.md). $\blacksquare$
