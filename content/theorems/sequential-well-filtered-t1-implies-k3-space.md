---
name: Compact Hausdorff tests in well-filtered sequential $T_1$ spaces
kind: implication
hypotheses: [sequential, well-filtered, t1]
conclusion: k3-space
status: lean
lean: TopologyByExample.CompactTests.kThree_of_sequential_wellFiltered
---
## Statement

Every [well-filtered](../properties/well-filtered.md)
[sequential](../properties/sequential.md) [$T_1$](../properties/t1.md)
space is a [$k_3$-space](../properties/k3-space.md).

## Proof

First let $R$ be a countably infinite subset of the space. The sets
$R\setminus F$ for finite $F\subseteq R$ form a filtered family with
empty intersection. All are saturated since singletons are closed.
If they were all compact, well-filteredness applied to the empty open
set would make one of them empty. Thus some $S=R\setminus F$ is
noncompact. As $S$ is countable, it is Lindelöf, so it cannot be
countably compact. Hence it has an infinite subset $D$ with no
accumulation point in $S$. In particular $D$ is discrete.

Now let $A$ be a nonclosed set. There is a sequence in $A$ converging
to some $x\notin A$. Its range $R$ is infinite since finite sets are
closed. Take $D\subseteq R$ as above. Every neighbourhood of $x$
contains all but finitely many points of $D$, so $K=D\cup\{x\}$ is
compact. Each point of $D$ is isolated in $K$ since it is isolated
in $D$ and $\{x\}$ is closed. Its singleton and the complement of
that singleton separate it from any other point. Thus $K$ is Hausdorff,
and $A\cap K=D$ is not closed in $K$. $\blacksquare$
