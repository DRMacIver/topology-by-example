/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.SmallPrecaliber

/-!
# Corson compact spaces with the countable chain condition: independence certificates

There is a ccc complex on an uncountable set exactly when there is a Corson compact space with
the countable chain condition that is not metrizable, and likewise with "not perfectly normal"
or "not first countable" in place of "not metrizable". So the faithfulness clause of
`existsCccComplexIndependentOfZFC` can be restated for each of the three propositions: the
sentence `.not smallPrecaliberSentence`, which holds in the constructible model and fails in the
library's model of Martin's axiom at `ℵ₁`, says when read in `ZFSet.{0}` that such a space
exists.

What these bundles certify is the independence of the set-theoretic sentence. Each topological
proposition is linked to the sentence by an equivalence proved in Lean about Lean's own universe
of sets.

That the existence of a non-metrizable Corson compact space with the countable chain condition
is equivalent to the failure of Martin's axiom at `ℵ₁` is a theorem of Leiderman, Spadaro and
Todorcevic, which uses a theorem of Todorčević and Veličković. The certificates here use the
small precaliber principle in place of Martin's axiom: of the relation between the two, only the
implication from Martin's axiom at `ℵ₁` to the principle, in a transitive model, is proved.

## References

* A. Leiderman, S. Spadaro, S. Todorcevic, *Dense metrizable subspaces in powers of Corson
  compacta*, Proc. Amer. Math. Soc. 150 (2022), 3177–3187. The paper was read in its arXiv
  version, not in the journal version, so no theorem number is given.
* S. Todorčević, B. Veličković, *Martin's axiom and partitions*, Compositio Math. 63 (1987),
  391–408, Theorem 3.4.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open CorsonCcc

/-- Independence certificate for the sentence `.not smallPrecaliberSentence`, which read in the
universe `ZFSet.{0}` is equivalent to the existence of a Corson compact space with the countable
chain condition that is not metrizable. -/
def corsonCccNotMetrizableIndependentOfZFC :
    IndependentOfZFC (∃ (X : Type) (_ : TopologicalSpace X),
      CorsonCompactSpace X ∧ TopologicalCcc X ∧ ¬ TopologicalSpace.MetrizableSpace X) :=
  existsCccComplexIndependentOfZFC.congr existsCccComplex_iff_not_metrizableSpace

/-- Independence certificate for the sentence `.not smallPrecaliberSentence`, which read in the
universe `ZFSet.{0}` is equivalent to the existence of a Corson compact space with the countable
chain condition that is not perfectly normal. -/
def corsonCccNotPerfectlyNormalIndependentOfZFC :
    IndependentOfZFC (∃ (X : Type) (_ : TopologicalSpace X),
      CorsonCompactSpace X ∧ TopologicalCcc X ∧ ¬ PerfectlyNormalSpace X) :=
  existsCccComplexIndependentOfZFC.congr existsCccComplex_iff_not_perfectlyNormalSpace

/-- Independence certificate for the sentence `.not smallPrecaliberSentence`, which read in the
universe `ZFSet.{0}` is equivalent to the existence of a Corson compact space with the countable
chain condition that is not first countable. -/
def corsonCccNotFirstCountableIndependentOfZFC :
    IndependentOfZFC (∃ (X : Type) (_ : TopologicalSpace X),
      CorsonCompactSpace X ∧ TopologicalCcc X ∧ ¬ FirstCountableTopology X) :=
  existsCccComplexIndependentOfZFC.congr existsCccComplex_iff_not_firstCountableTopology

end TopologyByExample.Forcing
