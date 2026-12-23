---
value: independent
cases:
  - axioms: [interval-aleph-one-closed-partition]
    value: true
    status: lean
    lean: TopologyByExample.CofiniteRowsOmegaOne.locallyPathConnectedSpace
  - axioms: ['~interval-aleph-one-closed-partition']
    value: false
    status: lean
    lean: TopologyByExample.CofiniteRowsOmegaOne.not_locallyPathConnectedSpace
---
Consider the statement that [$[0,1]$ is a union of $\aleph_1$ disjoint nonempty closed sets](../../axioms/interval-aleph-one-closed-partition.md).

*Suppose that it holds.* We show that every open set $W$ is path connected. Let $\mathcal S$ be a partition of $[0,1]$ into $\aleph_1$ nonempty closed sets, and let $x,y\in W$ be different points in the rows with indices $k$ and $l$. Put $r=\max(k,l)$, and let $R$ be the set of all points of $W$ in the row with index $r$ that are different from $x$ and $y$. The number $n$ of $W$ in the definition of the topology is at most $r$, so $|R|=\aleph_1$. Choose points $s<t$ in different members of $\mathcal S$. There is an injective map $j:\mathcal S\to\{x,y\}\cup R$ that maps the member containing $s$ to $x$ and the member containing $t$ to $y$. Let $f:[s,t]\to W$ map each point to the value of $j$ at the member of $\mathcal S$ that contains it. Then $f(s)=x$ and $f(t)=y$.

The map $f$ is continuous. To see this let $C\ne X$ be closed in $X$. There is an $n'$ such that $C$ contains all rows with index less than $n'$ and only finitely many other points. If $r<n'$, then $C$ contains $x$, $y$ and $R$, and $f^{-1}(C)=[s,t]$. If $r\ge n'$, then $C$ contains only finitely many points of the row with index $r$, and hence of $\{x,y\}\cup R$. So $f^{-1}(C)$ is the union of finitely many sets $S\cap[s,t]$ with $S\in\mathcal S$, and it is closed.

An increasing affine map from $[0,1]$ onto $[s,t]$ followed by $f$ is a path in $W$ from $x$ to $y$.

*Suppose that it does not hold.* Then [every T₁ space of cardinality $\aleph_1$ is totally path disconnected](../../theorems/not-interval-aleph-one-closed-partition-t1-cardinality-aleph-one-implies-totally-path-disconnected.md). If $X$ were locally path connected as well, [it would be discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md). But no finite nonempty subset of $X$ is open. $\blacksquare$
