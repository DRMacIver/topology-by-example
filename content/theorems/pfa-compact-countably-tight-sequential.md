---
name: 'Balogh’s sequentiality theorem'
kind: implication
hypotheses: [compact, t2, countable-tightness]
conclusion: sequential
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.sequential_of_pfa
lean_proof: "TopologyByExample.CompactHausdorff.sequential_of_pfa (TopologyByExample.SetTheory.PFAFor.base a1)"
references:
  - source: balogh-1989-compact-countable-tightness
    locator: Theorem 2.1
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space of [countable tightness](../properties/countable-tightness.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be a nonclosed subset of such a space $X$. The space is
[strongly KC](pfa-countably-tight-compact-strongly-kc.md), so $A$ is
not countably compact. Choose a countably infinite set $E\subseteq A$
with no accumulation point in $A$.

Put $K=\overline E$. Each point $e\in E$ is isolated in $K$, since a
neighbourhood missing $E\setminus\{e\}$ misses its closure after
shrinking. Thus $F=K\setminus E$ is closed in $K$. It is nonempty by
compactness and lies outside $A$. As $E$ is countable, $F$ is a
$G_\delta$ in $K$.

Countable tightness passes to subspaces. Hence $F$ has a
[point of countable character](pfa-compact-countable-character.md),
which also has [countable character in $K$](countable-character-gdelta-subspace.md).
A decreasing countable local base there gives a sequence in $E$
converging to this point outside $A$. Thus $A$ is not sequentially
closed. $\blacksquare$
