---
name: Ψ-spaces of almost disjoint families
aliases: [Isbell–Mrówka spaces, Mrówka spaces]
parameters: 'a family $(A_i)_{i\in I}$ of infinite subsets of $\mathbb N$ with pairwise finite intersections'
conditions:
  - id: uncountable
    statement: '$I$ is uncountable'
    lean: 'Uncountable I'
  - id: continuum
    statement: '$|I|=\mathfrak c$'
    lean: '#I = 𝔠'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.PsiPartitions.Data.uncountable_of_continuum h_continuum'
  - id: bounding
    statement: '$|I|=\mathfrak b$'
    lean: '#I = TopologyByExample.CardinalCharacteristics.boundingNumber'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.PsiPartitions.Data.uncountable_of_bounding h_bounding'
  - id: separated
    statement: 'every countable subset of $I$ has a partitioner'
    lean: '(A.CountablySeparated)'
  - id: scale-graphs
    statement: 'the traces are the graphs of a $\mathfrak b$-scale'
    lean: '(A.ScaleGraphs)'
    implies: [bounding, separated]
    implies_proof: 'by first | exact (A.scaleGraphs_profile h_scale_graphs).1 | exact (A.scaleGraphs_profile h_scale_graphs).2'
  - id: scale-branches
    statement: 'the traces are the branches given by the characteristic functions of the graphs of a $\mathfrak b$-scale'
    lean: '(A.ScaleBranches)'
    implies: [bounding, separated]
    implies_proof: 'by first | exact (A.scaleBranches_profile h_scale_branches).1 | exact (A.scaleBranches_profile h_scale_branches).2'
  - id: full-tree
    statement: 'the traces are all branches of the binary tree'
    lean: '(A.FullTree)'
    implies: [continuum]
    implies_proof: 'A.fullTree_size h_full_tree'
lean:
  binders: '(I : Type) (A : TopologyByExample.PsiPartitions.Data I)'
  space: TopologyByExample.PsiPartitions.Data.Space A
  module: TopologyByExample.Spaces.PsiExamples
references:
  - source: rodrigues-ronchim-szeptycki-2021-special-sets
    locator: '§§1–3 of the preprint'
    note: 'The definition of a Ψ-space, partitioners and the family of branches.'
forms:
  subject: a Ψ-space of an almost disjoint family
---
## Definition

Let $\mathcal A=(A_i)_{i\in I}$ be an *almost disjoint family* of
infinite subsets of $\mathbb N$. Thus $A_i\cap A_j$ is finite whenever
$i\ne j$. Adjoin a point $p_i$ for each $i\in I$ to obtain the
**Ψ-space**
$$
\Psi(\mathcal A)=\mathbb N\sqcup\{p_i:i\in I\}.
$$
The natural numbers are isolated. At $p_i$ take the basic neighbourhoods
$$
\{p_i\}\cup(A_i\setminus F),\qquad F\subseteq\mathbb N\text{ finite}.
$$
Two finite exclusions can be combined, and all other points of a basic
neighbourhood are isolated. Call $p_i$ a *tip* and $A_i$ its *trace*.

A *partitioner* for $S\subseteq I$ is a set $Z\subseteq\mathbb N$ with
$$
A_i\setminus Z\text{ finite for }i\in S,\qquad
A_i\cap Z\text{ finite for }i\notin S.
$$

Two ways to choose the traces will be useful. For a
[$\mathfrak b$-scale](../../theorems/bounding-scales.md) take the
[graphs](results/scale-graphs.md) of its functions, coding pairs of
natural numbers by a fixed bijection with $\mathbb N$. For a set
$T\subseteq 2^{\mathbb N}$ take the *branch family*. Code finite binary
strings by distinct natural numbers. For each $x\in T$ take as trace
the set of codes of its finite prefixes. Different branches have only
finitely many common prefixes.

## Description

Every such space is [Hausdorff](values/t2.md),
[separable](values/separable.md) and [developable](values/developable.md).
Its [closed discrete subspace of tips](results/tips.md) can be
uncountable. [Pseudonormality](results/pseudonormality.md) asks for
partitioners of all countable sets of labels.
[Normality](results/normality.md) asks for partitioners of all sets
of labels. For the branches of a set $T\subseteq2^{\mathbb N}$ this
means that [$T$ is a $Q$-set](../../theorems/psi-branches-normal.md), as
in the [Cantor-tree Mrówka space](../../spaces/mrowka-qset/index.md).

Both the [scale graphs](../../spaces/psi-scale-graphs/index.md) and
[branches coded by those graphs](../../spaces/psi-scale-branches/index.md)
give pseudonormal spaces of size $\mathfrak b$. A
[Luzin family with separated initial segments](../../spaces/luzin-traces/index.md)
gives a pseudonormal space with $\aleph_1$ tips. Taking
[all binary branches](../../spaces/psi-full-tree/index.md) gives a
space of size $\mathfrak c$ which is
[not pseudonormal](values/not-pseudonormal.md).
[Pseudocompactness](results/maximality.md) is equivalent to maximality
of the family, as in the [MAD Ψ-space](../../spaces/mad-psi-space/index.md).

The [cardinalities of uncountable pseudonormal Ψ-like spaces](../../theorems/psi-cardinal-spectrum.md)
are exactly the uncountable cardinalities of
[$\lambda$-sets](../../theorems/psi-branches-pseudonormal.md) in the
Cantor space. At the dominating number $\mathfrak d$, two
[consistent hypotheses give opposite answers](../../theorems/psi-consistency-cases.md).
