/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakNormalReduction
public import TopologyByExample.Theorems.StoneCechButterflyCH
public import TopologyByExample.Theorems.ButterflyNonextension

/-!
# Novak's space is not normal under CH

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.NovakSpace
open NovakAccumulation

/-- Nonprincipal ultrafilters extend the cofinite filter. -/
theorem le_cofinite_of_not_principal {p : Ultrafilter ℕ} (hp : p ∉ principals) :
    (p : Filter ℕ) ≤ cofinite :=
  p.le_cofinite_or_eq_pure.resolve_right (fun ⟨n, hn⟩ ↦ hp ⟨n, hn.symm⟩)

/-- The selected closed part maps continuously into the free-ultrafilter remainder. -/
def selectedToRemainder : C(selectedPart, StoneCechRemainder.Carrier) where
  toFun x := ⟨x.val.val, le_cofinite_of_not_principal
    (disjoint_left.mp selected_disjoint_principals x.property)⟩
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _

/-- The image of the selected part in beta N is the selected set itself. -/
theorem range_selectedToRemainder_val :
    range (Subtype.val ∘ selectedToRemainder) = selected := by
  ext p
  constructor
  · rintro ⟨x, rfl⟩
    exact x.property
  · intro hp
    exact ⟨⟨⟨p, Or.inr hp⟩, hp⟩, rfl⟩

/-- The selected part is dense in the free-ultrafilter remainder. -/
theorem denseRange_selectedToRemainder : DenseRange selectedToRemainder := by
  change Dense (range (selectedToRemainder : selectedPart →
    {p : Ultrafilter ℕ | (p : Filter ℕ) ≤ cofinite}))
  apply (Subtype.dense_iff (s := {p : Ultrafilter ℕ | (p : Filter ℕ) ≤ cofinite})
    (t := range selectedToRemainder)).mpr
  intro p hp
  have hpc : p ∈ closure selected := by
    rw [closure_selected]
    rintro ⟨n, rfl⟩
    have hn := hp (finite_singleton n).compl_mem_cofinite
    simp at hn
  apply closure_mono (s := selected) ?_ hpc
  intro q hq
  exact ⟨selectedToRemainder ⟨⟨q, Or.inr hq⟩, hq⟩,
    ⟨⟨⟨q, Or.inr hq⟩, hq⟩, rfl⟩, rfl⟩

/-- Under CH the actual Novak carrier is not normal. -/
theorem not_normalSpace_of_ch (hCH : continuum.{0} = aleph 1) : ¬ NormalSpace Carrier := by
  obtain ⟨p, hp, hps⟩ := exists_remainder_not_selected
  let q : StoneCechRemainder.Carrier := ⟨p, le_cofinite_of_not_principal hp⟩
  obtain ⟨U, V, hU, hV, hd, hc, hqU, hqV⟩ :=
    StoneCechRemainder.exists_butterfly_of_ch hCH q
  have hmiss : ∀ x, selectedToRemainder x ≠ q := by
    intro x hx
    have he : x.val.val = p := congrArg Subtype.val hx
    exact hps (he ▸ x.property)
  obtain ⟨f, hf⟩ := exists_nonextension_of_butterfly selectedToRemainder
    selectedToRemainder.continuous denseRange_selectedToRemainder q hmiss
    U V hU hV hd hc hqU hqV
  apply not_normalSpace_of_nonextension
  refine ⟨f, ?_⟩
  intro g
  let gr : C(StoneCechRemainder.Carrier, unitInterval) :=
    ⟨fun x ↦ g x.val, g.continuous.comp continuous_subtypeVal⟩
  exact hf gr

end TopologyByExample.NovakSpace
