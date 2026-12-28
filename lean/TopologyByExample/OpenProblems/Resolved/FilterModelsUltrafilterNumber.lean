/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsSentence
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Forcing.Certificates.Basic
import TopologyByExample.OpenProblems.Resolved.FilterModelsModel
import TopologyByExample.OpenProblems.Resolved.FilterModelsNumbers

/-!
# The consistency of `𝔲 < 𝔞`

It is consistent with ZFC that the ultrafilter number is `ℵ₁` and the almost disjointness number
is larger. The hypothesis says that some nonprincipal ultrafilter on `ω` has a base of size `ℵ₁`
and that no uncountable almost disjoint family of size `ℵ₁` is maximal. It implies `𝔲 = ℵ₁ < 𝔞`,
and it holds in the countable support iteration of length `ω₂` of the forcing with big families
and promises over a model of the continuum hypothesis.

The theorem is due to O. Guzmán and D. Kalajdzievski, *The ultrafilter and almost disjointness
numbers*, Adv. Math. 386 (2021). It answers questions of S. Shelah and J. Brendle. Shelah had
obtained the consistency of `𝔲 < 𝔞` earlier from a measurable cardinal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing

/-- Some nonprincipal ultrafilter on `ω` has a base of size `ℵ₁`, and no uncountable almost
disjoint family of size `ℵ₁` is maximal. -/
@[expose]
def SmallUltrafilterNoSmallFamily : Prop :=
  SmallBase (Set.univ : Set ZFSet.{0}) ∧ NoSmallFamily (Set.univ : Set ZFSet.{0})

/-- The hypothesis holds in a countable transitive model of ZFC. -/
noncomputable def forcing0089 : ConsistentWithZFC SmallUltrafilterNoSmallFamily where
  sentence := exists_sentence.{0}.choose
  isSentence := exists_sentence.{0}.choose_spec.1
  faithful := exists_sentence.{0}.choose_spec.2 Set.univ
  model := exists_model.imp fun N h ↦ (exists_sentence.{0}.choose_spec.2 N.carrier).mpr h

/-- **TBE-OP-0106.** The hypothesis implies `𝔲 = ℵ₁ < 𝔞`. -/
theorem op0106 (h : SmallUltrafilterNoSmallFamily) :
    SelectionAndReals.UltrafilterAlephOneLessThanAlmostDisjoint :=
  ⟨ultrafilterNumber_eq h.1, aleph1_lt_almostDisjointNumber h.2⟩

/-- **TBE-OP-0089.** The hypothesis implies `𝔲 < 𝔞`. -/
theorem op0089 (h : SmallUltrafilterNoSmallFamily) :
    PorterWoodsMonkSetTheory.UltrafilterNumberLessThanAlmostDisjointNumber :=
  (op0106 h).1.trans_lt (op0106 h).2

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
