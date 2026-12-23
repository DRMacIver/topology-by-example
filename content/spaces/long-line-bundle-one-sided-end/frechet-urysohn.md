---
value: true
status: lean
lean: TopologyByExample.Sides.frechetUrysohnSpace
lean_proof: TopologyByExample.halfSides.frechetUrysohnSpace
---
The long ray is [first countable](../long-ray/first-countable.md), and so is $H$, which is locally a product of an open subset of the long ray and an interval. Since $H$ is open in $X$, every point of $H$ in the closure of a set $A\subseteq X$ is the limit of a sequence in $A$. Let $A\subseteq X$, and let $\infty$ be in the closure of $A$ but not in $A$. Then $A\cap H^+$ is not contained in a compact set $K\subseteq H$, since the neighbourhood of $\infty$ that belongs to $K$ meets $A$. By the theorem on [sets that are not in a compact set](../long-line-bundle-end/results/escaping-sequences.md) there is a sequence in $A\cap H^+$ such that every compact subset of $H$ contains only finitely many of its terms. It converges to $\infty$. $\blacksquare$
