---
name: P-spaces of ranked supports
parameters: 'a nonempty set $A$ of tags and a choice of countable, sparse, full or countably many sparse pieces as the support rule'
conditions:
  - id: countable
    statement: 'the countable support rule is used'
    lean: 'q = TopologyByExample.RankedSigma.Rule.basic TopologyByExample.RankedP.Mode.countable'
  - id: sparse
    statement: 'the sparse support rule is used'
    lean: 'q = TopologyByExample.RankedSigma.Rule.basic TopologyByExample.RankedP.Mode.sparse'
  - id: full
    statement: 'the full support rule is used'
    lean: 'q = TopologyByExample.RankedSigma.Rule.basic TopologyByExample.RankedP.Mode.full'
  - id: pieces
    statement: 'the support rule uses countably many sparse pieces'
    lean: 'q = TopologyByExample.RankedSigma.Rule.pieces'
  - id: small
    statement: '$|A|\le 2^{\mathfrak c}$'
    lean: '#A ≤ 2 ^ 𝔠'
  - id: large
    statement: '$2^{\mathfrak c}<|A|$'
    lean: '2 ^ 𝔠 < #A'
lean:
  binders: '(A : Type) [Nonempty A] (q : TopologyByExample.RankedSigma.Rule)'
  space: 'TopologyByExample.RankedSigma.Model A q'
  module: TopologyByExample.Spaces.RankedSigmaExamples
forms:
  subject: 'a P-space of ranked supports'
references:
  - source: qagt-v32n1-p1-martinez
    locator: 'p. 1 and Question 1 with the following paragraph, p. 2'
    note: 'The degree bound and the two questions about the D property. The construction here adapts ranked supports to countable tests.'
---
## Definition

Fix a nonempty set $A$. A *label* is a well-founded rooted tree.
At each node write a tag from $A$ and an ordinal less than
$\mathfrak c^+$. The children are indexed by a subset of
$\mathbb R$. Write $r(a)$ for the ordinal at the root of $a$
and $S(a)$ for the set of subtrees rooted at its immediate
children.

A *test* on a countable set $K$ of labels records $S\cap K$
for a set $S$ of labels. Say that $S$ is *sparse at* $b$ if
some countable $K$ satisfies
$$
d\in S,\quad S(d)\cap K=S(b)\cap K \quad\Longrightarrow\quad d\in K.
$$
Equivalently some test at $S(b)$ agrees with $S(d)$ for at most
countably many $d\in S$. Enlarge the test to include those labels.

For the first three rules admit $a$ by recursion on $r(a)$ when both conditions hold.

1. Every $d\in S(a)$ is admitted and $r(d)<r(a)$.
2. $S(a)$ is sparse at every admitted $b$ with $r(b)<r(a)$.

Let $\Gamma$ be the set of admitted labels. The first three
spaces consist of subsets of $\Gamma$.

* $X_c$ consists of all countable subsets.
* $X_s$ consists of the supports $S(a)$ of admitted labels.
* $X_f$ consists of all subsets of size at most $\mathfrak c$.

For the fourth rule change the admission test in step 2.
A *piece* with cutoff $\delta<\mathfrak c^+$ is a set of labels
of rank below $\delta$, sparse at every label admitted under
this rule with rank below $\delta$. Require that $S(a)$ be covered
by countably many pieces with cutoffs at most $r(a)$. This
again defines admission by recursion. Denote the resulting set of
labels by $\Gamma_\sigma$.

* $X_\sigma$ consists of the supports $S(a)$ for $a\in\Gamma_\sigma$.

In each space a basic neighbourhood of $S$ consists of all
points agreeing with $S$ on a given countable test. This adapts
[ranked supports](../../spaces/ranked-supports/index.md)
by testing countably many coordinates at a time.

## Description

All four spaces are
[zero-dimensional](values/zero-dimensional.md)
[P-spaces](values/p-space.md) of
[extent $\mathfrak c$](results/extent.md). Their
[cardinalities and weights](results/cardinals.md) agree, while their
[tightness](results/tightness.md) depends on the support rule.

In the chain [$X_c\subseteq X_s\subseteq X_f$](results/admission.md)
increasing the allowable supports first destroys the
[D property](results/d-space.md), then raises the
[Lindelöf degree](results/degrees.md) from $\mathfrak c$
to $\mathfrak c^+$. Under [CH](../../axioms/ch.md)
[$X_s$](results/martinez.md) is an ultraparacompact
Tychonoff P-space of Lindelöf degree $\aleph_1$ without the
D property.

The [countable unions of pieces](results/pieces.md) give $X_\sigma$
a [Boolean group operation](values/pieces-group.md).
Each nonempty [countable power](results/powers.md) has
Lindelöf degree $\mathfrak c$ and fails the D property. Under CH
even the [finite powers](results/pieces-ch.md) with at least one
factor are ultraparacompact.

None of the four spaces admits a
[continuous injection](results/narrow.md) into a Hausdorff
$\mathbb R$-factorizable P-group.
