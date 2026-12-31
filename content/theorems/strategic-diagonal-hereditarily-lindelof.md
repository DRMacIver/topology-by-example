---
name: 'Strategically Menger spaces with a $G_\delta$-diagonal are hereditarily Lindelöf'
kind: implication
hypotheses: [strategically-menger, gdelta-diagonal]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.GDeltaSpace.hereditary_of_strategic
lean_proof: "@TopologyByExample.GDeltaSpace.hereditary_of_strategic X t h1 h2"
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md)
space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Let $S\subseteq X$ and let $\mathcal F$ be a proper countably complete
filter on $X$ containing $S$. We seek a cluster point in $S$.
Use the Menger strategy to [refine the filter](strategically-menger-refine-filter.md)
to a proper countably complete filter $\mathcal G$ such that every open
cover has a finite subfamily whose union belongs to $\mathcal G$.

Since $X$ is Lindelöf, fix a [countable family of closed sets
separating ordered pairs](lindelof-diagonal-closed-separation.md).
Let $\mathcal N$ consist of their finite intersections, including $X$.
Delete from $S$ every $N\in\mathcal N$ whose complement belongs to
$\mathcal G$. By countable completeness the remainder belongs to
$\mathcal G$, so choose $x$ in it.

For any open neighbourhood $U$ of $x$, the set $U$ and the complements
of members of $\mathcal N$ containing $x$ cover $X$. A finite selection
gives $N\in\mathcal N$ with $x\in N$ and $U\cup (X\setminus N)\in\mathcal G$.
If $U$ missed a member of $\mathcal F$, intersecting with that member
would give $X\setminus N\in\mathcal G$, contrary to the choice of $x$.
Thus $x$ is a cluster point of $\mathcal F$. $\blacksquare$
