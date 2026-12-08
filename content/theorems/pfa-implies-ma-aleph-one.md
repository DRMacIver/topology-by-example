---
name: The Proper Forcing Axiom implies Martin’s axiom at $\aleph_1$
kind: general
status: lean
lean: TopologyByExample.SetTheory.martinsAxiomKappa_alephOne_of_pfa
axiom_implication:
  hypothesis: pfa
  conclusion: martins-axiom-aleph-one
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 21 (Baumgartner), Section 2
  note: every ccc forcing poset is proper
---
## Statement

The [Proper Forcing Axiom](../axioms/pfa.md) implies [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).

## Proof

Every partial order $P$ satisfying the countable chain condition is proper: given any dense subset $D \subseteq P$, Zorn’s lemma produces a maximal antichain $A \subseteq D$, which is countable by the countable chain condition and predense above every condition in $P$. Thus Player II wins the properness game from any $p_0 \in P$ by playing $A(D_n)$ at round $n$ and finishing with $q = p_0$. Applying $\mathsf{PFA}$ to every nonempty ccc partial order yields $\mathsf{MA}(\aleph_1)$. $\blacksquare$
