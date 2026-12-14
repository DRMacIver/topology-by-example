/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Theorems.CorsonCcc.Independence

/-!
# Corson compact spaces with the countable chain condition: three catalogue questions

The catalogue asks whether there is a Corson compact space with the countable chain condition
that is not metrizable (TBE-OP-7198), not perfectly normal (TBE-OP-8437), or not first countable
(TBE-OP-9206). Each of the three catalogue statements is equivalent, by a theorem proved in
Lean, to the existence of a ccc complex on an uncountable set, and so, read in the universe
`ZFSet.{0}`, to the sentence `.not smallPrecaliberSentence` of set theory. That sentence holds
in the constructible model and fails in the library's model of Martin's axiom at `ℵ₁`.

Each certificate below is therefore a statement about that one sentence: it is independent of
ZFC, and it is faithful to the catalogue statement in Lean's own universe of sets.

That the existence of a non-metrizable Corson compact space with the countable chain condition
is equivalent to the failure of Martin's axiom at `ℵ₁` is a theorem of Leiderman, Spadaro and
Todorcevic, which uses a theorem of Todorčević and Veličković. The space of a ccc complex on an
uncountable set has a point that is not a `G_δ`, so it is neither first countable nor perfectly
normal; this gives the other two questions.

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

namespace TopologyByExample.OpenProblems.Solutions.CorsonCcc

open TopologyByExample.Forcing FrontierMined

/-- Independence certificate for TBE-OP-7198 (a Corson compact space with the countable chain
condition that is not metrizable): the sentence `.not smallPrecaliberSentence` is independent of
ZFC and is faithful to the catalogue statement. -/
def independent7198 : IndependentOfZFC Curated100Frontier7198 :=
  corsonCccNotMetrizableIndependentOfZFC

/-- Independence certificate for TBE-OP-8437 (a Corson compact space with the countable chain
condition that is not perfectly normal): the sentence `.not smallPrecaliberSentence` is
independent of ZFC and is faithful to the catalogue statement. -/
def independent8437 : IndependentOfZFC Curated100Frontier8437 :=
  corsonCccNotPerfectlyNormalIndependentOfZFC

/-- Independence certificate for TBE-OP-9206 (a Corson compact space with the countable chain
condition that is not first countable): the sentence `.not smallPrecaliberSentence` is
independent of ZFC and is faithful to the catalogue statement. -/
def independent9206 : IndependentOfZFC Curated100Frontier9206 :=
  corsonCccNotFirstCountableIndependentOfZFC

/-- The catalogue statements of TBE-OP-7198 and TBE-OP-8437 are equivalent. -/
theorem curated100Frontier7198_iff_8437 : Curated100Frontier7198 ↔ Curated100Frontier8437 :=
  TopologyByExample.CorsonCcc.existsCccComplex_iff_not_metrizableSpace.symm.trans
    TopologyByExample.CorsonCcc.existsCccComplex_iff_not_perfectlyNormalSpace

/-- The catalogue statements of TBE-OP-7198 and TBE-OP-9206 are equivalent. -/
theorem curated100Frontier7198_iff_9206 : Curated100Frontier7198 ↔ Curated100Frontier9206 :=
  TopologyByExample.CorsonCcc.existsCccComplex_iff_not_metrizableSpace.symm.trans
    TopologyByExample.CorsonCcc.existsCccComplex_iff_not_firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.CorsonCcc
