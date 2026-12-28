---
name: 'Compact sets between two moving fibres'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.isClosed_compactsBetween
---
## Statement

Let $X$ be a topological space, $Y$ Hausdorff and $\mathcal K(Y)$
the hyperspace of nonempty compact subsets with the Vietoris topology.
Suppose this hyperspace is compactly generated, as happens for metrizable $Y$.
Let $A_x,B_x\subseteq Y$ for $x\in X$ with the following properties.

* For each open $U\subseteq Y$, the set of $x$ with $A_x\cap U\ne\varnothing$ is open.
* The set of pairs $(x,y)$ with $y\in B_x$ is closed in $X\times Y$.
* For every compact $L\subseteq Y$, the parameters $x$ with
  $B_x\cap L\ne\varnothing$ lie in a compact subset of $X$.

Then for every closed $S\subseteq X$ the following family is closed in $\mathcal K(Y)$.
$$
 \mathcal C(S)=\{K:\text{some }x\in S\text{ satisfies } A_x\subseteq K\subseteq B_x\}.
$$

## Proof

First keep the parameter. The pairs $(K,x)$ satisfying the two
inclusions form a closed relation. Indeed, if some $y\in A_x$ is
outside $K$, take disjoint open neighbourhoods of $y$ and $K$ by
compactness. Nearby lower fibres still meet the first, and nearby
compact sets lie in the second. If some $y\in K$ is outside $B_x$,
there is an open rectangle about $(x,y)$ missing the graph of $B$.
Nearby compact sets still meet its second factor.

Now restrict $K$ to a compact family $\mathcal D$. The union of the
sets in $\mathcal D$ is compact. Given an open cover of the union,
each $K$ lies in a finite union of cover members and so do all
sufficiently nearby compact sets. Finitely many such neighbourhoods
cover $\mathcal D$.

Since each $K$ is nonempty, the last hypothesis now restricts the
possible $x$ to a compact set $P$. Intersect our closed relation with
$\mathcal D\times(S\cap P)$ and project to $\mathcal D$. This gives
$\mathcal C(S)\cap\mathcal D$, closed since $S\cap P$ is compact.
Compact generation finishes the proof. $\blacksquare$
