---
value: true
status: lean
lean: instance
---
Every nonempty clopen subset of $P$ [contains a whole leg](../punctured-knaster-kuratowski-fan/results/quasi-components.md), and every leg contains points at heights above $1/4$. Thus every nonempty clopen subset of $D$ meets $K$. In a clopen partition of $X$, all points of $A\cup K$ must belong to the same part, since any two of their neighbourhoods have intersecting traces on $A$. The other part has clopen trace on $D$ disjoint from $K$, so it is empty. Hence $X$ is connected.

If a connected set $S$ has $S\cap A\notin F$, then $A\setminus S\in F$. For each $n\in S\cap A$, the open set $(A\setminus S)\cup\{n\}$ isolates $n$ in $S$. Since $X$ is T₁, such an $S$ is a singleton if it meets $A$. If $S\subseteq D$, it has at most one point because $D$ is totally disconnected. Therefore every nondegenerate connected subset meets $A$ in a member of $F$, and any two such sets meet. $\blacksquare$
