---
property: countable-tightness
when: [ends, countably-tight]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.countablyTightSpace
lean_proof: "TopologyByExample.EndTree.Space.countablyTightSpace h_ends h_countably_tight"
---
Let $A$ be a set of points, and let $p$ be a point in the closure of $A$ for the refined topology. If $p$ is in the closure of $A\setminus E$ for the topology of $K$, then some sequence in $A\setminus E$ converges to $p$ in $K$. It also converges to $p$ in the refined topology, because every neighbourhood of $p$ in the refined topology contains $V\setminus E$ for some neighbourhood $V$ of $p$ in $K$. So $p$ is in the closure of the countable set of its terms.

Otherwise $p\in E$, since the points of $K\setminus E$ have the same neighbourhoods in both topologies and $K\setminus E$ is one of them. Let $p=j(y)$, and let $V$ be a neighbourhood of $p$ in $K$ that contains no point of $A\setminus E$. For every neighbourhood $W$ of $y$ in $Y$ the set $(V\setminus E)\cup j(W)$ is a [neighbourhood of $p$ in the refined topology](../../../glossary/refinement-along-closed-subset.md). So it contains a point of $A$, and this point belongs to $j(W)$. Hence $y$ is in the closure of $j^{-1}(A)$. Since $Y$ is countably tight, $y$ is in the closure of a countable subset of $j^{-1}(A)$. So $p$ is in the closure of the image of this set, which is a countable subset of $A$. $\blacksquare$
