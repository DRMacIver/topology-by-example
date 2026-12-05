---
value: false
status: lean
lean: TopologyByExample.SolomonVariant.not_zeroDimensionalSpace
---
Fix a free ultrafilter on $\mathbb N$. For a clopen $C\subseteq Y$, define a subset $A\subseteq S$ by retaining the points of $S\setminus D$ whose lift belongs to $C$, and retaining each $x\in D$ for which $\{n:(x,n)\in C\}$ belongs to the ultrafilter. Then $A$ is clopen. Indeed, a residual point in $C$ has a product neighbourhood whose intersection with $Y$ lies in $C$. Its second-coordinate neighbourhood contains a cofinite set, so its first-coordinate neighbourhood lies in $A$. The same argument applies to the complement, and the remaining points of $S$ are isolated. A clopen neighbourhood of $(o,\infty)$ lying above height $1/2$ would thus give a clopen neighbourhood of $o$ in the same height range in $S$, contrary to [the obstruction in Solomon’s space](../solomon-scattered/zero-dimensional.md). $\blacksquare$
