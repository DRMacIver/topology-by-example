---
name: 'Positive selectors and partitions for cofinite row ideals under the Cohen trace hypothesis'
kind: general
concerns:
  spaces: [baire-space]
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.positive_on_rows
---
## Statement

Assume the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Let $B$ be the [cofinite ideal of a converging array](alpha-triple-tails.md),
allowing overlaps. Call a set of labels *positive* if it lies
outside $B$. Every positive $I\subseteq\mathbb N$ has both
properties below.

1. $I$ can be partitioned into countably infinitely many positive sets.
2. Every partition of $I$ into finite blocks admits a positive
   *partial selector*, a subset of $I$ meeting each block at most once.

## Proof

Take a [family $\mathcal Z$ of at most $\aleph_1$ infinite subsets of $I$](alpha-row-traces.md)
such that each $E\in B$ meets some $Z\in\mathcal Z$ finitely.
Any subset of $I$ meeting each $Z$ infinitely is therefore positive.
By the third clause of the hypothesis,
$|\mathcal Z|<\operatorname{cov}(\mathcal M)$, the
[covering number of the meagre ideal](../axioms/meagre-covering-aleph-one.md).
Thus one can avoid a [meagre](../glossary/meagre-and-nowhere-dense.md)
exceptional set in [Baire space](../spaces/baire-space/index.md)
for each $Z$ simultaneously.

*Partition.* By the [simultaneous colouring argument](cohen-colour-rows.md),
choose $c:\mathbb N\to\mathbb N$ using each colour infinitely
often on each $Z$. For fixed $Z$, omitting a fixed colour above
a threshold in $Z$ is closed nowhere dense, so all the colours
and thresholds together exclude only a meagre set of colourings.
Every colour class in $I$ is positive.

*Partial selector.* Write $d(n)$ for the block number of $n\in I$.
For $f\in\mathbb N^{\mathbb N}$ put
$$
 A_f=\{n\in I\mid f(d(n))=n\}.
$$
This set meets each block at most once. For fixed $Z$ and threshold,
having no match $f(d(n))=n$ on $Z$ above the threshold is closed
and nowhere dense. The finitely many coordinates already prescribed
account for only finitely many points of $I$, since the blocks are
finite. A fresh coordinate can therefore give such a match.
Avoiding the countable union of these exceptions for each $Z$
gives the desired positive $A_f$. $\blacksquare$
