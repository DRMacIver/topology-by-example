---
name: Cantor tree with selecting ultrafilters
construction: base
requires: [martins-axiom-sigma-centred, ~ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TipExtension.Example required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch
  module: TopologyByExample.Spaces.TipExtension.Example
forms:
  subject: the Cantor tree with selecting ultrafilters
---
## Definition

Assume [Martin's axiom for $\sigma$-centred posets](../../axioms/martins-axiom-sigma-centred.md)
and the negation of [CH](../../axioms/ch.md).
Use the $\aleph_1$ branches $Q\subseteq 2^\omega$ of the
[Cantor-tree Mrówka space on a Q-set](../mrowka-qset/index.md).
Fix a [free ultrafilter with singleton selections](../../theorems/tower-number-ultrafilter-selections.md)
$F$ on $\mathbb N$. Such an ultrafilter exists since the assumed
axiom gives $\mathfrak p=\mathfrak c$, hence
$\mathfrak t=\mathfrak c$.

Start with isolated nodes indexed by $\mathbb N$, assigning each
finite binary string a distinct node. For each $q\in Q$ add a tip
$b_q$ with basic neighbourhoods
$$
\{b_q\}\cup\{q\restriction n:n\in A\},\qquad A\in F.
$$

## Description

The usual tree topology takes all sufficiently long prefixes
at each tip. Using $F$ instead preserves
[complete normality](completely-normal.md) and gives
[countable strong fan tightness](countable-strong-fan-tightness.md)
together with [extremal disconnectedness](extremally-disconnected.md).
The space is [separable](separable.md), yet its tips form an
[uncountable closed discrete set](countable-extent.md).
In particular the space [fails para-Lindelöfness](para-lindelof.md).
