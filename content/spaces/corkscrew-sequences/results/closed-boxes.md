---
name: Closed boxes
status: lean
lean: TopologyByExample.CorkscrewSequences.isClosed_box
order: 20
---
## Statement

Let $Z$ be any T₁ and regular space with two different points $a$ and $b$, and let [$S=S(Z;a,b)$](../index.md). Let $n\in\mathbb N$, and let $C_i\subseteq Z$ be closed sets for $i\ge n$ with $b\notin C_i$ for $i>n$. Then $\operatorname{Box}_n(C)$ is closed in $S$.

## Proof

Let $x\in S\setminus\operatorname{Box}_n(C)$. If $s(x)\le n$, there is an index $j\ge n$ with $x_j\notin C_j$. If $s(x)>n$, then $x_j=b\notin C_j$ for $j=s(x)$. In both cases $j\ge s(x)$ and $j\ge n$. Put $O_j=Z\setminus C_j$ and $O_i=Z$ for $i\ne j$. Then $\operatorname{Box}_{s(x)}(O)$ contains $x$ and does not meet $\operatorname{Box}_n(C)$. $\blacksquare$
