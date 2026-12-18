---
name: Neighbourhoods of vertices
order: 1
status: lean
lean: TopologyByExample.SequentialBridgeTree.exists_child_mem_open
---
## Statement

Every open set containing a vertex $v$ contains a child of $v$.

## Proof

Let $V$ be open with $v\in V$. Choose distinct indices $j_0,j_1,\dots$ in $I$. Let $x_n\in P$
agree with $p$ except that $x_n(\{j_n\})=x_n(I\setminus\{j_n\})=1$. Then $x_n\in B$. For a
fixed coordinate $A$ the value $x_n(A)$ differs from $p(A)$ only if $A=\{j_n\}$ or
$A=I\setminus\{j_n\}$, which happens for at most two values of $n$. Hence $x_n\to p$ in $P$.
Since $r_v(p)=v\in V$, the definition of the topology gives $r_v(x_n)\in V$ for large $n$, and
$r_v(x_n)$ is a child of $v$. $\blacksquare$
