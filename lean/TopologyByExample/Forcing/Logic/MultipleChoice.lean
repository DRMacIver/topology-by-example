/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ProvableEquivalence
public import TopologyByExample.Forcing.Logic.WellOrdering
public import TopologyByExample.Forcing.Model.MultipleChoice
public import TopologyByExample.Forcing.Logic.MultipleChoiceEquivalent
public import TopologyByExample.Forcing.Logic.FiniteLanguage
public import TopologyByExample.Forcing.Logic.Restrictions

/-!
# Multiple choice in transitive models

Read finite samples using the graph and finite-subset operations of a
transitive class. Both implications then follow from the same proof for
arbitrary membership structures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

namespace Language

open MembershipModel.Topology
open scoped MembershipModel

variable {A E B f : Obj M}

theorem sample : Sample (view M) (omega M) E B ↔
    B.val ⊆ E.val ∧ IsFiniteIn M B.val ∧ B.val ≠ ∅ :=
  (and_congr (and_congr included finite) nonempty).trans and_assoc

theorem samples : (∃ f, Samples (view M) (omega M) A f) ↔ MultipleChoiceOn M A.val := by
  let U := ZFSet.sUnion A.val
  have hu : U ∈ M := sUnion_mem A.property
  let Y : Obj M := ⟨finSubsetsIn M U, finSubsetsIn_mem hu⟩
  have : (view M).Has .extensionality := (TransitiveZF.models M).has .extensionality trivial
  have : (view M).Has .pairing := (TransitiveZF.models M).has .pairing trivial
  constructor
  · rintro ⟨f, ⟨Z, hf⟩, hs⟩
    have hm : (view M).Maps A Y f := by
      apply hf.retarget
      intro E B e
      have he := hf.source e
      obtain ⟨hsub, hfin, _⟩ := sample.mp (hs E he B e)
      exact (mem_finSubsetsIn hu).mpr ⟨B.property, fun _ h =>
        ZFSet.mem_sUnion.mpr ⟨E.val, mem.mp he, hsub h⟩, hfin⟩
    have hm' := (fun_iff (a := A) (b := Y) (f := f)).mp hm
    refine ⟨f.val, hm', fun E he ↦ ?_⟩
    let e : Obj M := ⟨E, trans A.property he⟩
    have he' : e ∈ A := he
    have h := hs e he' (value hf he')
      (edge_iff.mpr (pair_apply_mem_of_isFunc (maps.mp hf) he))
    exact ⟨(sample.mp h).1, (sample.mp h).2.2⟩
  rintro ⟨g, hg, hs⟩
  obtain ⟨hg, hmap⟩ := (mem_funsIn A.property Y.property).mp hg
  let f : Obj M := ⟨g, hg⟩
  have hf : (view M).Maps A Y f := maps.mpr hmap
  refine ⟨f, ⟨Y, hf⟩, fun E he B e => ?_⟩
  have eq : apply g E.val = B.val :=
    apply_eq_of_mem (isFunction_of_isFunc hmap) ((edge_iff (x := E) (y := B) (f := f)).mp e)
  apply sample.mpr
  rw [← eq]
  have hx := (mem_finSubsetsIn hu).mp (apply_mem_codomain hmap (mem.mp he))
  exact ⟨(hs _ he).1, hx.2.2, (hs _ he).2⟩

theorem multipleChoice : MultipleChoice (view M) ↔ MultipleChoiceIn M := by
  unfold MultipleChoice MultipleChoiceIn
  rw [exists_naturals]
  exact all fun _ => imp_congr (all_mem fun _ _ => nonempty) samples

end Language

theorem multipleChoice_iff_choice : MultipleChoiceIn M ↔ ChoiceIn M := by
  rw [← Language.multipleChoice,
    ← MembershipModel.Topology.MultipleChoice.holds,
    MembershipModel.Topology.MultipleChoice.equivalence.models_iff (TransitiveZF.models M),
    MembershipModel.holds_ofClass (φ := choiceFunctions) _ rfl,
    satisfies_choiceFunctions_iff, choiceFunctions_iff_choice]

theorem MultipleChoiceIn.choice (h : MultipleChoiceIn M) : ChoiceIn M :=
  multipleChoice_iff_choice.mp h

theorem MultipleChoiceIn.functions (h : MultipleChoiceIn M) : ChoiceFunctionsIn M :=
  h.choice.functions

theorem ChoiceIn.multiple (h : ChoiceIn M) : MultipleChoiceIn M :=
  multipleChoice_iff_choice.mpr h

end TopologyByExample.Forcing
