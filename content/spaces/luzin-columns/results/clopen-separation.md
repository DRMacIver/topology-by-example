---
name: Clopen separation of a countable closed set
order: 1
status: lean
lean: TopologyByExample.LuzinColumns.exists_clopen
---
## Statement

Let $F,G$ be disjoint closed sets in the
[column modification of a Luzin Ψ-space](../index.md), with $F$ countable.
There is a clopen set containing $F$ and disjoint from $G$.

## Proof

Use [separation of countably many traces](../../luzin-traces/pseudonormal.md)
to choose $Z\subseteq\mathbb N$ such that $A_i\setminus Z$ is finite
for $p_i\in F$ and $A_i\cap Z$ is finite for $p_i\notin F$.
Write $D=\bigcup_{n\in Z}D_n$ and put
$$
H=F\cup(D\setminus G).
$$
Then $F\subseteq H$ and $H\cap G=\varnothing$.

At each tip in $F$, take a basic neighbourhood disjoint from $G$,
then omit the finitely many columns indexed by $A_i\setminus Z$.
This gives a neighbourhood contained in $H$. At each remaining tip
take a basic neighbourhood disjoint from $F$ and omit the finitely
many columns indexed by $A_i\cap Z$. This neighbourhood misses $H$.
Since the other points are isolated, $H$ is clopen. $\blacksquare$
