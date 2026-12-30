/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.RegularPoints
import Mathlib.Tactic.NormNum

/-!
# Choosing arc endpoints in a dense set

Inside one open circle choose interval neighbourhoods with
both endpoints in a prescribed dense set. The relative frontier
of each neighbourhood is contained in that pair of endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

attribute [local instance] two_pos

variable {Y : Type} [TopologicalSpace Y] {D A : Set Y}

/-- The relative frontier in A can be put inside a finite part of D. -/
def SmallFrontiers (A D : Set Y) : Prop :=
  ∀ y ∈ A, ∀ U ∈ 𝓝 y, ∃ V E : Set Y, IsOpen V ∧ y ∈ V ∧ V ⊆ U ∩ A ∧ E.Finite ∧
    E ⊆ D ∧ closure V ∩ A ⊆ V ∪ E

theorem ends (hd : Dense D) {f : Loop → Y} (hf : IsOpenEmbedding f) :
    SmallFrontiers (range f) D := by
  let g := f ∘ ((↑) : ℝ → Loop)
  have ho : IsOpenMap g := hf.isOpenMap.comp QuotientAddGroup.isOpenMap_coe
  have hc : Continuous g := hf.continuous.comp (AddCircle.continuous_mk' _)
  rintro _ ⟨v, rfl⟩ U hu
  obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective v
  have h : g ⁻¹' U ∈ 𝓝 t := hc.continuousAt.preimage_mem_nhds hu
  obtain ⟨l, r, ht, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp h
  obtain ⟨_, ⟨a, ha, rfl⟩, ha'⟩ :=
    hd.inter_open_nonempty _ (ho _ isOpen_Ioo) ((nonempty_Ioo.mpr ht.1).image g)
  obtain ⟨_, ⟨b, hb, rfl⟩, hb'⟩ :=
    hd.inter_open_nonempty _ (ho _ isOpen_Ioo) ((nonempty_Ioo.mpr ht.2).image g)
  have ha'' : g '' Icc a b ⊆ range f := by
    rintro _ ⟨s, -, rfl⟩
    exact mem_range_self _
  have hm : g '' Ioo a b ⊆ g '' Icc a b := image_mono Ioo_subset_Icc_self
  refine ⟨g '' Ioo a b, {g a, g b}, ho _ isOpen_Ioo, ⟨t, ⟨ha.2, hb.1⟩, rfl⟩, ?_,
    (finite_singleton _).insert _, insert_subset ha' (singleton_subset_iff.mpr hb'), ?_⟩
  · exact hm.trans (subset_inter (image_subset_iff.mpr
      ((Icc_subset_Ioo ha.1 hb.2).trans hs)) ha'')
  rintro y ⟨hy, hy'⟩
  have hmem := chart_trace hf (Or.inl ha'') (isCompact_Icc.image hc)
    Subset.rfl hy' (closure_mono hm hy)
  obtain ⟨s, hs, rfl⟩ := hmem
  rcases hs.1.eq_or_lt with rfl | hl
  · exact .inr (.inl rfl)
  rcases hs.2.eq_or_lt with rfl | hr
  · exact .inr (.inr rfl)
  exact .inl ⟨_, ⟨hl, hr⟩, rfl⟩

theorem closed_ends (hf : SmallFrontiers A D) {y : Y} (hy : y ∈ A)
    (hr : RegularPoint y) {U : Set Y} (hu : U ∈ 𝓝 y) (ha : IsOpen A) :
    ∃ V, IsOpen V ∧ y ∈ V ∧ closure V ⊆ U ∧ closure V ⊆ V ∪ D := by
  obtain ⟨K, hk, hkc, hs⟩ := hr _ (inter_mem hu (ha.mem_nhds hy))
  obtain ⟨V, E, hv, hy', hsub, -, he, hcl⟩ := hf y hy K hk
  have hh := (closure_minimal (hsub.trans inter_subset_left) hkc).trans hs
  exact ⟨V, hv, hy', hh.trans inter_subset_left,
    fun _ h ↦ (hcl ⟨h, (hh h).2⟩).imp_right (fun hs ↦ he hs)⟩

end Bands

end TopologyByExample.HalfLineBridges
