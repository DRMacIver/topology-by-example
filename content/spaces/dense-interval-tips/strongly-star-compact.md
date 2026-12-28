---
value: independent
cases:
  - axioms: [~meagre-covering-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.DenseIntervalTips.stronglyStarCompact
  - axioms: [meagre-covering-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.DenseIntervalTips.not_stronglyStarCompact
---
Suppose first that
[$\operatorname{cov}(\mathcal M)>\aleph_1$](../../axioms/meagre-covering-aleph-one.md).
Given an open cover of $X$, choose one member through each
$r\in R$. The $\aleph_1$ dense open traces on $I$ have
[a common point](../../theorems/not-meagre-covering-aleph-one-polish-baire.md).
Its star covers $R$. Finitely many cover members suffice to cover
the compact interval, so adding one point from each of them gives
a finite set with full star.

Suppose instead that $\operatorname{cov}(\mathcal M)=\aleph_1$.
Then $I$ can be covered by $\aleph_1$ closed nowhere dense sets.
Indeed, cover a
[dense $G_\delta$ copy of Baire space](../../theorems/crowded-polish-baire-embedding.md)
by $\aleph_1$ meagre sets. These are still meagre in $I$, and the
complement of the copy is meagre too. Enlarge each meagre set to
a countable union of closed nowhere dense sets.

To each finite union $F$ of members of this closed cover assign
infinitely many distinct points of $R$, using no point twice.
This is possible since there are at most $\aleph_1$ finite unions.
At each point $r$ assigned to $F$ prescribe the open neighbourhood
$\{r\}\cup(I\setminus F)$.

If $X$ were strongly star-compact, some finite set $A$ would
[meet every prescribed neighbourhood](../../theorems/point-star-neighbourhoods-of-closed-discrete-sets.md)
since $R$ is [closed and discrete](countable-extent.md).
Choose $F$ covering $A\cap I$. Then $A$ would have to contain
all the infinitely many points assigned to $F$. $\blacksquare$
