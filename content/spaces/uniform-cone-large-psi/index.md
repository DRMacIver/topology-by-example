---
name: 'Uniform-height cone over a generalised Mrówka $\Psi$-space of size $2^{\mathfrak{c}}$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformConeLargePsi.Space
  module: TopologyByExample.Spaces.FrontierSpaces5
forms:
  subject: 'the uniform-height cone over a generalised Mrówka $\Psi$-space of size $2^{\mathfrak{c}}$'
---
## Definition

Let $D = \mathcal{P}(\mathcal{P}(\mathbb{N}))$, a ground set of cardinality $2^{\mathfrak{c}}$. Call a family $\mathcal{A}$ of countably infinite subsets of $D$ *almost-disjoint* if $A \cap B$ is finite for all distinct $A, B \in \mathcal{A}$. By Zorn's lemma, fix a maximal almost-disjoint family $\mathcal{A}$ of countably infinite subsets of $D$; maximality means that every countably infinite subset of $D$ has infinite intersection with some $A \in \mathcal{A}$.

Form the *generalised Mrówka $\Psi$-space* $Y = D \sqcup \{p_A : A \in \mathcal{A}\}$, where a subset $U \subseteq Y$ is open if and only if $A \setminus U$ is finite whenever $p_A \in U$. Thus each point of $D$ is isolated, and each $p_A$ has the countable neighbourhood base $\{\{p_A\} \cup (A \setminus F) : F \subseteq A \text{ finite}\}$ consisting of clopen sets. Since each member of $\mathcal A$ is countably infinite,
$|\mathcal A|\le |D|^{\aleph_0}=(2^{\mathfrak c})^{\aleph_0}=2^{\mathfrak c}$,
so $|Y|=|D|$. The space is the [uniform-height cone](../../operators/uniform-cone.md) $X = C_u(Y) = \{v\} \cup (Y \times (0, 1])$ over $Y$.

## Description

This space is [Tychonoff](tychonoff-space.md), [pseudocompact](pseudocompact.md), [contractible](contractible.md) (and hence has [unique path classes](unique-path-class.md)), and [first countable](first-countable.md) (and hence [well-based](well-based.md)), while having [cardinality at least $2^{\mathfrak{c}}$](cardinality-less-than-2-to-c.md).
