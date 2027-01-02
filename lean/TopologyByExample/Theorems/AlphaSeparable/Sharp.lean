/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSeparable.Failure
public import TopologyByExample.Theorems.AlphaSeparable.Resolution
public import TopologyByExample.Theorems.AlphaDetectors.Separable
public import TopologyByExample.Theorems.AlphaCp.Spectrum
import all TopologyByExample.Theorems.AlphaMoving.Quotients
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Axioms.CichonDiagram

/-!
# Separable fibres cannot detect the first two properties

Under CH a separable first countable Hausdorff compactum can have
α₁ in every image with separable fibres and fail α₁.₅ in one proper
image. All proper images still have α₂ by the ZFC detection theorem.
The failure can be witnessed by collapsing just one compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology OnePoint TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open PsiPartitions SelectionPrinciples SetTheory

namespace Resolution

/-- The graph together with its new fibre is separable when both
the original space and the label space are separable. -/
theorem separable_source {Y K : Type} [TopologicalSpace Y] [TopologicalSpace K]
    [SeparableSpace Y] [SeparableSpace K] {r : Y → K} (hr : Continuous r) :
    SeparableSpace (Source r) := by
  let e (y : Y) : Source r := ⟨(↑y, r y), fun _ h ↦ congrArg r (coe_injective h)⟩
  have he : Continuous e := (continuous_coe.prodMk hr).subtype_mk _
  have hs : Surjective (Sum.elim e (edge r)) := by
    intro a
    by_cases ha : project r a = ∞
    · exact ⟨.inr (label r a), Subtype.ext (Prod.ext ha.symm rfl)⟩
    obtain ⟨y, hy⟩ := OnePoint.ne_infty_iff_exists.mp ha
    exact ⟨.inl y, Subtype.ext (Prod.ext hy (a.property y hy.symm).symm)⟩
  exact hs.denseRange.separableSpace (he.sumElim (embedding r).continuous)

end Resolution

namespace Transversal

variable {T : Set Bits} {c : T → ℕ → ℕ}

private theorem passes (hq : QN T) (hc : Simultaneous node c)
    {r : (system c).Space → Parameter × Bits} (hr : Continuous r) :
    SeparableImages .one (Resolution.Source r) := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : SecondCountableTopology (OnePoint ℕ) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  have := (system c).t2Space
  apply Resolution.lift_separable hr
  intro H D hh hi hd hs ht
  have hp := after_deletion hq hc (separable hc hh.isClosed hd hs ht)
  refine (system c).at_infty Collapse.continuous_mk (Collapse.isClosedMap_mk hh.isClosed)
    Collapse.surjective_mk ?_ rfl ?_ <;> rw [collapse_fibre hi]
  · exact hh
  exact hp

/-- Any uncountable QN parameter set carrying simultaneous
transversals suffices for the separation. -/
theorem example_of_data [Uncountable T] (hq : QN T) (hc : Simultaneous node c) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      SeparableSpace X ∧ FirstCountableTopology X ∧ SeparableImages .one X ∧
      ¬ProperImages .half X ∧ AllProperImages .two X := by
  obtain ⟨r, hr, hi⟩ := label c
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : SecondCountableTopology (OnePoint ℕ) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  have := (system c).t2Space
  have := (system c).separableSpace
  have := Resolution.compact hr
  have ht := Resolution.firstFibres hr (fun _ ↦ (countable_singleton _).preimage hi)
  have := Resolution.first hr (fun _ ↦ (countable_singleton _).preimage hi)
  have hs := passes hq hc hr
  refine ⟨Resolution.Source r, _, inferInstance, inferInstance, Resolution.separable_source hr,
    inferInstance, hs, fun hh ↦ ?_, ?_⟩
  · apply bad_image hc
    intro Y _ f hf hsurj
    exact hh Y _ ⟨hf.comp ht.proper, hsurj.comp ht.onto, fun _ ↦ inferInstance⟩
  intro Y _ f hf hsurj
  exact separable_two_iff.mp (hs.weaken (by decide)) Y f ⟨hf, hsurj, fun _ ↦ inferInstance⟩

end Transversal

/-- The separable test is sharp at α₂. Even testing α₁ on all
separable fibres misses a failure of α₁.₅ under CH. -/
theorem separable_not_proper (h : continuum.{0} = aleph 1) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      SeparableSpace X ∧ FirstCountableTopology X ∧ SeparableImages .one X ∧
      ¬ProperImages .half X ∧ AllProperImages .two X := by
  obtain ⟨T, ht, hq⟩ := Branch.large_qn (existsSierpinskiSet_of_ch h)
  have : Uncountable T := aleph0_lt_mk_iff.mp (aleph_one_le_iff.mp ht)
  have hb : #Bits = continuum := by
    change #(ℕ → Bool) = continuum
    simp
  obtain ⟨c, hc⟩ := Transversal.simultaneous h ((mk_set_le T).trans_eq hb)
    Transversal.node
  exact Transversal.example_of_data hq hc

end TopologyByExample.Alpha
