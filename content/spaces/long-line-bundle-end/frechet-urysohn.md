---
value: true
status: lean
lean: TopologyByExample.Sides.frechetUrysohnSpace
lean_proof: TopologyByExample.lineSides.frechetUrysohnSpace
---
Let $S$ be the set of all $(p,r)\in E$ with $r\ne0$. The long ray is [first countable](../long-ray/first-countable.md), and so is $E$, which is locally a product of an open subset of the long ray and an interval. Since $E$ is open in $X$, every point of $E$ in the closure of a set $A\subseteq X$ is the limit of a sequence in $A$. Let $A\subseteq X$, and let $\infty$ be in the closure of $A$ but not in $A$. Then $A\cap S$ is not contained in a compact set $K\subseteq E$, since the neighbourhood of $\infty$ that belongs to $K$ meets $A$. By the theorem on [sets that are not in a compact set](results/escaping-sequences.md) there is a sequence in $A\cap S$ such that every compact subset of $E$ contains only finitely many of its terms. It converges to $\infty$. $\blacksquare$
