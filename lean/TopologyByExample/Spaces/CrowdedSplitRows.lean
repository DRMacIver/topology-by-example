/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitExtension
public import TopologyByExample.Spaces.BooleanCharacterGroup

/-!
# A crowded product with an invariant countable dense open set

Use the Boolean group of coordinate characters to remove the isolated
points without losing sequential discreteness. The union of the countable
open sets is proper and dense, and is preserved by every homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SplitRows

/-- The extension times the countable Boolean group of coordinate characters. -/
abbrev Crowded := Extension × BooleanCharacterGroup.Space

theorem crowded_nonempty : Nonempty Crowded := ⟨(Extension.nonempty.some, 0)⟩

theorem crowded_hereditarilyLindelof : HereditarilyLindelofSpace Crowded := by
  have := Extension.hereditarilyLindelof
  have := BooleanCharacterGroup.countable
  have : CountableNetwork BooleanCharacterGroup.Space := CountableNetwork.of_countable
  exact hereditarilyLindelof_prod_countableNetwork

theorem crowded_uncountable : ¬ Countable Crowded := by
  intro h
  obtain ⟨i, hi, -⟩ := structure_of_extension
  have hi' : Function.Injective (fun x : Old ↦ (i x, (0 : BooleanCharacterGroup.Space))) :=
    fun _ _ he ↦ hi.injective (congrArg Prod.fst he)
  have := hi'.countable
  exact OscillatingPairs.uncountable bijective_forget.2.countable

/-- All countable open sets together form a countable proper dense open set,
invariant under the full homeomorphism group. -/
theorem crowded_invariant :
    let D := {x : Crowded | ∃ U : Set Crowded, x ∈ U ∧ IsOpen U ∧ U.Countable}
    D.Countable ∧ IsOpen D ∧ Dense D ∧ D ≠ univ ∧
      ∀ e : Crowded ≃ₜ Crowded, e '' D = D := by
  have := crowded_hereditarilyLindelof
  let D := {x : Crowded | ∃ U : Set Crowded, x ∈ U ∧ IsOpen U ∧ U.Countable}
  have ho : IsOpen D := isOpen_iff_forall_mem_open.mpr fun x hx ↦ by
    obtain ⟨U, hu, hu', hc⟩ := hx
    exact ⟨U, fun _ h ↦ ⟨U, h, hu', hc⟩, hu', hu⟩
  have hl : LocallyCountableSpace D := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨U, hu, hu', hc⟩ := x.property
    exact ⟨Subtype.val ⁻¹' U, (hu'.preimage continuous_subtypeVal).mem_nhds hu,
      hc.preimage Subtype.val_injective⟩
  have hc : D.Countable := countable_coe_iff.mp LocallyCountableSpace.countable
  have hd : Dense D := by
    have := BooleanCharacterGroup.countable
    refine (Extension.dense_isolated.prod
      (dense_univ : Dense (univ : Set BooleanCharacterGroup.Space))).mono ?_
    rintro ⟨x, y⟩ ⟨hx, -⟩
    have h : IsOpen ({x} : Set Extension) := hx
    exact ⟨{x} ×ˢ univ, ⟨rfl, trivial⟩, h.prod isOpen_univ,
      (countable_singleton x).prod countable_univ⟩
  have hi (e : Crowded ≃ₜ Crowded) : MapsTo e D D := by
    rintro x ⟨U, hx, hu, huc⟩
    exact ⟨e '' U, mem_image_of_mem _ hx, e.isOpenMap U hu, huc.image _⟩
  refine ⟨hc, ho, hd, fun he ↦ crowded_uncountable (countable_univ_iff.mp (he ▸ hc)),
    fun e ↦ Subset.antisymm (hi e).image_subset ?_⟩
  exact fun x hx ↦ ⟨e.symm x, hi e.symm hx, e.apply_symm_apply x⟩

end TopologyByExample.SplitRows
