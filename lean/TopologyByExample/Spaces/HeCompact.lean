/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeDiagonal
public import TopologyByExample.Spaces.HeChain

/-!
# Local compactness of He's dcpo


This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology

namespace TopologyByExample.HeDcpo

open He


/-- The saturation of the points at a given parameter level avoiding a finite
set in their strict upper sets. -/
def K (s : ℚ) (F : Finset HeDcpo) := {y : HeDcpo |
  ∃ v : Param s, (∀ w ∈ F, w ∉ v.E) ∧ v.x ≤ y}

theorem compact_K (s : ℚ) (F : Finset HeDcpo) : IsCompact (K s F) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  have he : ∀ᶠ y in (f : Filter HeDcpo), y ∈ K s F := hf
  obtain ⟨_,v₀,_⟩ := he.exists
  let : Nonempty (Param s) := ⟨v₀⟩
  have hex (y) (hy : y ∈ K s F) : ∃ v : Param s, (∀ w ∈ F, w ∉ v.E) ∧ v.x ≤ y := hy
  choose! v hv hv' using hex
  refine ⟨(Param.lim f v).x, ⟨Param.lim f v,?_,le_rfl⟩,?_⟩
  · intro w hw h
    obtain ⟨y,hy,hy'⟩ := (he.and ((Param.lim_E f v w).mp h)).exists
    exact hv y hy w hw hy'
  · change Tendsto id (f : Filter HeDcpo) _
    refine tendsto_nhds.mpr fun U ho hz ↦ ?_
    have ht := (Param.tendsto_x f v).eventually (ho.eventually_mem hz)
    exact (he.and ht).mono fun y hy ↦ ho.1 (hv' y hy.1) hy.2

theorem W_subset_K (s : ℚ) (F : Finset HeDcpo) : W s F ⊆ K s F := by
  intro y hy
  obtain ⟨v,hv⟩ := Param.above y hy.1
  exact ⟨v,fun w hw he ↦ hy.2 w hw (hv ▸ he : w ∈ Ici y),
    (v.label.cone y).mpr (Or.inr (hv.symm ▸ self_mem_Ici))⟩

/-- Finite exclusions suffice to put a compact neighbourhood inside a given open
neighbourhood. -/
theorem basis {U : Set HeDcpo} (ho : IsOpen U) {z} (hz : z ∈ U) :
    ∃ s F, z ∈ W s F ∧ K s F ⊆ U := by
  classical
  obtain ⟨s,hs,hsub⟩ := lower_level ho hz
  let A := {y | ¬z ≤ y}
  by_contra! hn
  have hex (F : Finset A) : ∃ v : Param s, (∀ w ∈ F, w.val ∉ v.E) ∧ v.x ∉ U := by
    have hw : z ∈ W s (F.image Subtype.val) := by
      refine ⟨hs,fun w hw ↦ ?_⟩
      obtain ⟨y,_,rfl⟩ := Finset.mem_image.mp hw
      exact y.property
    obtain ⟨y,⟨v,hv,hy⟩,hy'⟩ := not_subset.mp (hn s _ hw)
    exact ⟨v,fun w h ↦ hv w (Finset.mem_image_of_mem _ h),fun hu ↦ hy' (ho.1 hy hu)⟩
  choose v hv hv' using hex
  let f := Ultrafilter.of (atTop : Filter (Finset A))
  have he : (Param.lim f v).E ⊆ Ici z := by
    intro w hw
    by_contra h
    let y : A := ⟨w,h⟩
    obtain ⟨F,hF,hF'⟩ := (((Param.lim_E f v w).mp hw).and
      ((eventually_ge_atTop ({y} : Finset A)).filter_mono (Ultrafilter.of_le _))).exists
    exact hv F y (hF' (Finset.mem_singleton_self _)) hF
  obtain ⟨F,hF⟩ := ((Param.tendsto_x f v).eventually
    (ho.eventually_mem (hsub _ he))).exists
  exact hv' F hF

instance : LocallyCompactSpace HeDcpo where
  local_compact_nhds z U hu := by
    obtain ⟨V,hv,ho,hz⟩ := mem_nhds_iff.mp hu
    obtain ⟨s,F,hw,hk⟩ := basis ho hz
    exact ⟨K s F,mem_of_superset ((open_W s F).mem_nhds hw) (W_subset_K s F),
      hk.trans hv,compact_K s F⟩

end TopologyByExample.HeDcpo
