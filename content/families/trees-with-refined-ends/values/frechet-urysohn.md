---
property: frechet-urysohn
when: [ends, frechet-urysohn]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.frechetUrysohnSpace
lean_proof: "TopologyByExample.EndTree.Space.frechetUrysohnSpace h_ends h_frechet_urysohn"
---
Let $A$ be a set of points, and let $p$ be a point in the closure of $A$ for the refined topology. If $p$ is in the closure of $A\setminus E$ for the topology of $K$, then some sequence in $A\setminus E$ converges to $p$ in $K$. It also converges to $p$ in the refined topology, because every neighbourhood of $p$ in the refined topology contains $V\setminus E$ for some neighbourhood $V$ of $p$ in $K$.

Otherwise $p\in E$, since the points of $K\setminus E$ have the same neighbourhoods in both topologies and $K\setminus E$ is one of them. Let $p=j(y)$, and let $V$ be a neighbourhood of $p$ in $K$ that contains no point of $A\setminus E$. For every neighbourhood $W$ of $y$ in $Y$ the set $(V\setminus E)\cup j(W)$ is a [neighbourhood of $p$ in the refined topology](../../../glossary/refinement-along-closed-subset.md). So it contains a point of $A$, and this point belongs to $j(W)$. Hence $y$ is in the closure of $j^{-1}(A)$. Since $Y$ is Fréchet–Urysohn, some sequence in $j^{-1}(A)$ converges to $y$. Its image under $j$ is a sequence in $A$ that converges to $p$. $\blacksquare$
