---
name: 'Rigid clopen trace refinements keep the nowhere dense sets and are nodec'
kind: general
concerns:
  properties: [nodec, countable-pi-weight, has-isolated-point]
status: lean
lean: TopologyByExample.RigidTraces.nowhere_dense_tests
---
## Statement

Let $S$ be a dense subset of [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ with its
[rigid clopen trace refinement](rigid-clopen-traces.md).
A subset of $S$ is nowhere dense in the refinement exactly when it
is nowhere dense in ordinary Baire space. Every such set is closed
and discrete. Thus the refinement is [nodec](../properties/nodec.md).

## Proof

Every nonempty refined open set contains $U\cap S$ for a nonempty
ordinary open $U$. Its projection is somewhere dense. Since the
projection is continuous, the inverse image of an ordinary nowhere
dense set is nowhere dense.

Conversely, suppose the ordinary closure of $A\subseteq S$ contains
a nonempty open $W$. For each $x\in W\cap S$ every open
$U\in p_x$ has $x\in\overline U$, so $U\cap W$ is nonempty and meets $A$.
The trace of $U$ therefore meets $A$. This puts $W\cap S$ inside
the refined closure of $A$.

Now let $A$ be nowhere dense and $x\in S\setminus A$. Use the
[shell construction](branch-shell-ultrafilters.md) for
$D=P\setminus\overline A$, taking ordinary closure. There is an open
$V\in p_x$ with $\overline V\subseteq\{x\}\cup D$. Its trace is
a neighbourhood of $x$ disjoint from $A$. This proves closedness
and applies to every subset of $A$, proving discreteness as well. $\blacksquare$
