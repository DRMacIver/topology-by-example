---
name: Compact ordinal patches
parameters: 'one compact set $K_\alpha\subseteq[0,\alpha]$ at each countable ordinal $\alpha$, with coherent relative neighbourhoods'
conditions:
  - id: ordinary
    statement: 'the topology equals the ordinary order topology'
    lean: 'P.Ordinary'
  - id: proper
    statement: 'the topology is strictly finer than the order topology'
    lean: '¬P.Ordinary'
  - id: catches
    statement: 'each uncountable subset meets some patch infinitely often'
    lean: 'P.Catches'
  - id: misses
    statement: 'some uncountable subset meets each patch in a finite set'
    lean: '¬P.Catches'
  - id: labelled
    statement: 'the patches admit independent neighbourhoods for a table of labels'
    lean: 'P.Labelled'
    implies: [proper]
    implies_proof: 'P.refined_of_labelled h_labelled'
  - id: carrier
    statement: 'the patches come from one closed carrier'
    lean: '(∃ A, P.Carrier A)'
  - id: small-carrier
    statement: 'the patches come from a countable closed carrier'
    lean: '(∃ A, P.Carrier A ∧ A.Countable)'
    implies: [carrier]
    implies_proof: 'by obtain ⟨A, hA, _⟩ := h_small_carrier; exact ⟨A, hA⟩'
  - id: large-carrier
    statement: 'the patches come from an uncountable closed carrier'
    lean: '(∃ A, P.Carrier A ∧ ¬A.Countable)'
    implies: [carrier]
    implies_proof: 'by obtain ⟨A, hA, _⟩ := h_large_carrier; exact ⟨A, hA⟩'
  - id: infinite-carrier
    statement: 'the patches come from an infinite closed carrier'
    lean: '(∃ A, P.Carrier A ∧ A.Infinite)'
    implies: [carrier]
    implies_proof: 'by obtain ⟨A, hA, _⟩ := h_infinite_carrier; exact ⟨A, hA⟩'
lean:
  binders: '(P : TopologyByExample.OrdinalPatches.System)'
  space: TopologyByExample.OrdinalPatches.System.Space P
  module: TopologyByExample.Spaces.OrdinalPatchCriteria
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.3 and Question 2.4(1), p. 473'
    note: 'Theorem 2.3(1) gives a locally compact, locally countable space with countable extent and a $G_\delta$-diagonal, and 2.3(2) a pseudocompact one under CH. They motivate the two tests; the patches and their construction under diamond are a different approach.'
forms:
  subject: a space of compact ordinal patches
---
## Definition

Write $\Omega$ for the [first uncountable ordinal](../../spaces/omega-one/index.md)
with its order topology. At each $\alpha\in\Omega$ choose a compact
*patch* $K_\alpha\subseteq[0,\alpha]$ containing $\alpha$.
The patches are *coherent* if for every $x\in K_\alpha$ the sets
$K_x$ and $K_\alpha$ agree in some ordinary neighbourhood of $x$.

For a coherent system $K$ give $\Omega$ the following finer topology
to obtain $X(K)$. A set $U$ is open if, at every $x\in U$, some
ordinary neighbourhood $V$ of $x$ satisfies $V\cap K_x\subseteq U$.

A *closed carrier* for $K$ is a closed subset $A$ of $\Omega$ such that
$K_\alpha=A\cap[0,\alpha]$ for $\alpha\in A$ and
$K_\alpha=\{\alpha\}$ otherwise.

A *table of labels* has entries $f_i(\alpha)\le\alpha$ for
$\alpha\in\Omega$ and $i\in\mathbb N$. In the row at $\alpha$ every
$\beta<\alpha$ occurs and $\alpha$ occurs infinitely often.
A set $V$ is *independent at $i$* if $y,f_i(y)\in V$ implies
$f_i(y)=y$. The table gives *independent neighbourhoods* if at every
point and for every $i$ there is a neighbourhood in $X(K)$
independent at $i$.

## Description

Each patch is [compact and clopen](results/patches.md) in $X(K)$.
The [compact open base](results/base.md) consists of patches and
their final segments cut just above an ordinal.
[Pseudocompactness](results/pseudocompactness.md) forces $X(K)$
to have the ordinary topology.

The [countable extent test](results/extent.md) asks how often
an uncountable subset meets the patches. The
[diagonal test](results/diagonal.md) asks for a table giving
independent neighbourhoods. A system with
[one closed carrier](results/carrier.md) cannot pass both tests.
Under [diamond](../../axioms/diamond.md) a
[system passing both](../../theorems/ordinal-patch-diamond-construction.md)
can be built by joining compact blocks along increasing sequences.
