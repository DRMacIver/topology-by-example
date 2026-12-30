/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Capture
public import TopologyByExample.Spaces.BoundaryGerms.Layer

/-!
# Abundant accumulation in the finer topology

Each uncountable set has a countable subset with continuum
many accumulation points. In particular every uncountable
closed set already has the full cardinality of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

variable (D : Assignment)

open scoped Filter
open Cardinal

/-- A countable witness and a distinct accumulation point for every
infinite binary sequence. -/
theorem accumulation (A : Set D.Layer) (ha : ¬ A.Countable) :
    ∃ T ⊆ A, T.Countable ∧ ∃ g : Bits → D.Layer, Injective g ∧
      ∀ x, AccPt (g x) (𝓟 T) := by
  have hu : ¬ (D.put ⁻¹' A).Countable := by
    intro h
    have hh : A ⊆ D.put '' (D.put ⁻¹' A) := fun y hy ↦ ⟨D.forget y, hy, rfl⟩
    exact ha ((h.image D.put).mono hh)
  obtain ⟨S, hs, hc, g, hg, hm⟩ := D.many hu
  refine ⟨D.put '' S, image_subset_iff.mpr hs, hc.image _, D.put ∘ g, D.put_injective.comp hg,
    fun x ↦ accPt_iff_nhds.mpr fun V hv ↦ ?_⟩
  let t : D.patch (g x) := ⟨g x, D.own _⟩
  obtain ⟨U, hU, hsub⟩ := (mem_nhds_subtype _ t _).mp ((D.continuous_chart _).tendsto t hv)
  obtain ⟨y, hy, hne, hp, hw⟩ := hm x U hU
  exact ⟨D.put y, ⟨hsub (show (⟨y, hp⟩ : D.patch (g x)) ∈ Subtype.val ⁻¹' U from hw),
    mem_image_of_mem _ hy⟩, D.put_injective.ne hne⟩

theorem extent (S : Set D.Layer) (h : ¬ S.Countable) : ∃ x, AccPt x (𝓟 S) := by
  obtain ⟨T, ht, -, g, -, hg⟩ := D.accumulation S h
  exact ⟨g default, (hg _).mono (principal_mono.mpr ht)⟩

theorem large_closed {S : Set D.Layer} (h : IsClosed S) (hs : ¬ S.Countable) : #S = 𝔠 := by
  obtain ⟨T, ht, -, g, hi, ha⟩ := D.accumulation S hs
  have hc (x : Bits) : g x ∈ S := by
    apply closure_minimal ht h
    exact mem_closure_iff_nhds.mpr fun V hv ↦
      let ⟨y, hy, _⟩ := accPt_iff_nhds.mp (ha x) V hv
      ⟨y, hy⟩
  apply le_antisymm
  · exact (mk_le_of_injective (D.forget_bijective.1.comp
      (Subtype.val_injective (p := (· ∈ S))))).trans_eq size
  rw [← size, ← mk_range_eq g hi]
  exact mk_le_mk_of_subset (range_subset_iff.mpr hc)

end Assignment

end TopologyByExample.BoundaryGerms
