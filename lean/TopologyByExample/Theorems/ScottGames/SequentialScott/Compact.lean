/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SequentialScott.Basis

/-!
# Compact neighbourhoods in the selected subspace

We can choose any label with the required exterior, since the neighbourhoods
test only order and height. The compact sets below adapt the parameter levels
from TopologyByExample.Spaces.HeCompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SequentialScott

open He HeDcpo

variable {X : Set HeDcpo}

/-- All selected labels at height s with strict upper set missing F. -/
def level (X : Set HeDcpo) (s : ℚ) (F : Finset HeDcpo) : Set HeDcpo :=
  {x | x ∈ X ∧ ∃ v : Param s, (∀ w ∈ F, w ∉ v.E) ∧ ∃ a, Label s a v.E x}

theorem compact_level (sel : Selected X) (s : ℚ) (F : Finset HeDcpo) :
    IsCompact (level X s F) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  have he : ∀ᶠ y in (f : Filter HeDcpo), y ∈ level X s F := hf
  by_cases hp : ∃ x, ∀ᶠ y in (f : Filter HeDcpo), y = x
  · obtain ⟨x, hx⟩ := hp
    obtain ⟨_, h, rfl⟩ := (he.and hx).exists
    exact ⟨_, h, fun _ hu ↦ hx.mono fun _ h' ↦ h'.symm ▸ mem_of_mem_nhds hu⟩
  push Not at hp
  obtain ⟨_, _, v₀, _⟩ := he.exists
  let : Nonempty (Param s) := ⟨v₀⟩
  choose! v hv a ha using fun y (hy : y ∈ level X s F) ↦ hy.2
  let p := Param.lim f v
  have hE : p.E ⊆ X := by
    intro w hw
    obtain ⟨y, hy, hw'⟩ := (he.and ((Param.lim_E f v w).mp hw)).exists
    exact sel.upper (((ha y hy).cone w).mpr (Or.inr hw')) hy.1
  obtain ⟨x, hx, b, hl⟩ := sel.label p hE
  refine ⟨x, ⟨hx, p, ?_, b, hl⟩, ?_⟩
  · intro w hw hw'
    obtain ⟨y, hy, he'⟩ := (he.and ((Param.lim_E f v w).mp hw')).exists
    exact hv y hy w hw he'
  intro U hu
  obtain ⟨t, G, ⟨ht, hG⟩, hsub⟩ := refine_nhds hu
  have havoid (w) (hw : w ∈ G) : ∀ᶠ y in (f : Filter HeDcpo), ¬y ≤ w := by
    have hw' : w ∉ p.E := fun h ↦ hG w hw ((hl.cone w).mpr (Or.inr h))
    have hmiss := Ultrafilter.eventually_not.mpr (mt (Param.lim_E f v w).mpr hw')
    filter_upwards [he, hp w, hmiss] with y hy hne hm hle
    exact ((ha y hy).cone w |>.mp hle).elim hne hm
  filter_upwards [he, (eventually_all_finite G.finite_toSet).mpr havoid] with y hy hy'
  exact hsub ⟨ht.trans_eq (hl.height.trans (ha y hy).height.symm), hy'⟩

/-- Saturating a selected level covers the corresponding relative basic open. -/
theorem cover_level (sel : Selected X) (s : ℚ) (F : Finset HeDcpo) :
    X ∩ W s F ⊆ saturation (level X s F) := by
  rintro y ⟨hy, ht, ha⟩
  obtain ⟨v, hv⟩ := Param.above y ht
  obtain ⟨x, hx, b, hl⟩ := sel.label v fun _ h ↦ sel.upper (hv ▸ h : _ ∈ Ici y) hy
  exact mem_saturation_iff.mpr ⟨x, ⟨hx, v, fun w hw h ↦ ha w hw (hv ▸ h : w ∈ Ici y),
    b, hl⟩, spec_iff.mpr ((hl.cone y).mpr (Or.inr (hv.symm ▸ self_mem_Ici)))⟩

/-- The inherited topology has a basis of compact neighbourhoods. -/
theorem Selected.locallyCompact (sel : Selected X) : LocallyCompactSpace X where
  local_compact_nhds z U hu := by
    classical
    obtain ⟨V, hv, ho, hz⟩ := mem_nhds_iff.mp hu
    obtain ⟨R, hr, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨s, F, hw, hs⟩ := refine_nhds (hr.mem_nhds (show z.val ∈ R from hz))
    obtain ⟨t, ⟨hst, htz⟩, ht⟩ := (Ioo_infinite hw.1).exists_notMem_finset (F.image ht)
    let K := saturation (level X t F)
    have hk : K ⊆ X ∩ W s F := by
      intro y hy
      obtain ⟨x, ⟨hx, v, hF, a, hl⟩, hle⟩ := mem_saturation_iff.mp hy
      have he := spec_iff.mp hle
      refine ⟨sel.upper he hx, (hst.trans_eq hl.height.symm).trans_le (ht_mono he), ?_⟩
      intro w hw h
      obtain rfl := ((hl.cone w).mp (he.trans h)).resolve_right (hF w hw)
      exact ht (hl.height ▸ Finset.mem_image_of_mem _ hw)
    refine ⟨Subtype.val ⁻¹' K, ?_, fun _ hy ↦ hv (hs (hk hy).2), ?_⟩
    · have hn : z.val ∈ W t F := ⟨htz, hw.2⟩
      exact mem_of_superset (((open_W t F).preimage continuous_subtypeVal).mem_nhds
        (show z ∈ Subtype.val ⁻¹' W t F from hn))
        fun y hy ↦ cover_level sel t F ⟨y.property, hy⟩
    have hi : K ⊆ range (Subtype.val : X → HeDcpo) := fun y hy ↦ ⟨⟨y, (hk hy).1⟩, rfl⟩
    rw [IsEmbedding.subtypeVal.isInducing.isCompact_iff, image_preimage_eq_of_subset hi]
    exact IsCompact.saturation (compact_level sel t F)

end TopologyByExample.SequentialScott
