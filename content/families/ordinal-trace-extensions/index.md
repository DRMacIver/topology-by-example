---
name: Ordinal trace extensions
parameters: 'compact ordinal patches $K$ on $\omega_1$ and integer traces $A_B$ on their compact open base'
conditions:
  - id: hitting
    statement: 'each infinite set of integers meets some trace infinitely often'
    lean: 'M.Hitting'
  - id: missing
    statement: 'some infinite set of integers meets each trace only finitely often'
    lean: '¬M.Hitting'
  - id: ordinary
    statement: 'the ordinal part has the order topology'
    lean: 'M.patches.Ordinary'
    implies: [catches]
    implies_proof: 'M.catches_of_ordinary h_ordinary'
  - id: proper
    statement: 'the ordinal part has a strictly finer topology than the order topology'
    lean: '¬M.patches.Ordinary'
  - id: catches
    statement: 'each uncountable set of ordinals meets some patch infinitely often'
    lean: 'M.patches.Catches'
  - id: misses
    statement: 'some uncountable set of ordinals meets each patch only finitely often'
    lean: '¬M.patches.Catches'
    implies: [proper]
    implies_proof: 'fun h ↦ h_misses (M.catches_of_ordinary h)'
  - id: labelled
    statement: 'the ordinal part admits a table of labels with independent neighbourhoods'
    lean: 'M.patches.Labelled'
    implies: [proper]
    implies_proof: 'M.patches.refined_of_labelled h_labelled'
  - id: unlabelled
    statement: 'no table of labels on the ordinal part has independent neighbourhoods'
    lean: '¬M.patches.Labelled'
  - id: small-carrier
    statement: 'the patches come from a countable closed carrier'
    lean: '(∃ A, M.patches.Carrier A ∧ A.Countable)'
    implies: [labelled]
    implies_proof: 'M.small_labelled h_small_carrier'
  - id: large-carrier
    statement: 'the patches come from an uncountable closed carrier'
    lean: '(∃ A, M.patches.Carrier A ∧ ¬A.Countable)'
    implies: [unlabelled]
    implies_proof: 'M.large_unlabelled h_large_carrier'
  - id: real-size
    statement: 'the ordinal part has cardinality $\mathfrak c$'
    lean: '#M.patches.Space = 𝔠'
lean:
  binders: '(M : TopologyByExample.CompactTraces.OrdinalData)'
  space: TopologyByExample.CompactTraces.OrdinalData.Space M
  module: TopologyByExample.Spaces.CompactTraceExamples
forms:
  subject: an ordinal trace extension
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.3(2) and Question 2.4(1), author copy p. 5'
    note: 'The theorem records an example of Buzyakova under CH. The independent construction using labelled patches here assumes diamond.'
  - source: van-douwen-przymusinski-1980-separable
    locator: 'Definition of $D(\kappa)$, pp. 147–148, and Construction 4.1, pp. 153–154'
    note: 'Source of the disjointness and finite cover conditions on integer traces.'
---
## Definition

Take a system $K$ of [compact ordinal patches](../ordinal-patches/index.md)
and let $X=X(K)$ be the resulting space of countable ordinals.
Use the [compact open base](../ordinal-patches/results/base.md)
$\mathcal B$ consisting of the patches $K_\alpha$ and the cuts
$K_\alpha\cap(\beta,\alpha]$ for $\beta<\alpha$.

Assign [integer traces](../moore-trace-extensions/index.md)
$A_B\subseteq\mathbb N$ to $B\in\mathcal B$. Nonempty basic sets must
have infinite traces, disjoint basic sets must have almost disjoint
traces, and each finite cover $B\subseteq B_1\cup\cdots\cup B_m$
by basic sets must give
$A_B\setminus(A_{B_1}\cup\cdots\cup A_{B_m})$ finite.

In the *ordinal trace extension* $Y=X\sqcup\mathbb N$ the integers
are isolated. At an ordinal $x$ the basic neighbourhoods are the
*lifts*
$$
 B^k=B\cup\{n\in A_B:n\ge k\},\qquad x\in B,\quad k\in\mathbb N.
$$

The traces are *hitting* if every infinite set of integers has infinite
intersection with at least one trace. The patches *catch* uncountable
sets if every uncountable set of ordinals has infinite intersection
with at least one patch. A [closed carrier](../ordinal-patches/results/carrier.md)
and a [table of labels with independent neighbourhoods](../ordinal-patches/results/diagonal.md)
refer to the patches on $X$.

## Description

The two intersection conditions govern different properties of $Y$.
Hitting gives exactly [pseudocompactness](results/pseudocompactness.md).
Catching uncountable sets gives exactly [countable extent](results/extent.md).
A table of labels with independent neighbourhoods gives exactly a
[$G_\delta$-diagonal](results/diagonal.md). Under
[diamond](../../axioms/diamond.md) there is a
[noncompact extension with all three properties](../../theorems/ordinal-trace-diamond-construction.md).

When the ordinal part has the ordinary order topology, the construction
[recovers every locally compact Hausdorff extension](../../theorems/ordinal-trace-ordinary-remainder.md)
of the dense discrete integers with remainder $\omega_1$.
Some ordinal trace extension is countably compact
[if and only if](../../theorems/ordinal-trace-countable-compactness.md)
the [tower number](../../axioms/tower-number-aleph-one.md) is $\aleph_1$.
