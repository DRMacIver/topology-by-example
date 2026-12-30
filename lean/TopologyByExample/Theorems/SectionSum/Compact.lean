/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Basic

/-!
# Finite row support of countably compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} [TopologicalSpace K] {p : Ultrafilter ℕ} {a : ℕ → K}

/-- An infinite set of occupied rows has an infinite subset missed by the
ultrafilter. Such rows can be exposed one at a time by a countable cover. -/
theorem finite_rows {A : Set (Space p a)} (hA : IsCountablyCompact A) : (row '' A).Finite := by
  by_contra hi
  obtain ⟨B, hb, hi, hu⟩ := InfiniteThinning.exists_infinite_subset_notMem hi p
  let V (n : ℕ) : Set (Space p a) := row ⁻¹' (Bᶜ ∪ Iio n)
  have ho (n : ℕ) : IsOpen (V n) :=
    open_rows (mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hu) subset_union_left)
  obtain ⟨k, hk⟩ := hA.elim_directed_cover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨row x + 1, Or.inr (Nat.lt_succ_self _)⟩)
    (fun i j ↦ ⟨max i j,
      preimage_mono (union_subset_union_right _ (Iio_subset_Iio (le_max_left _ _))),
      preimage_mono (union_subset_union_right _ (Iio_subset_Iio (le_max_right _ _)))⟩)
  refine hi ((finite_Iio k).subset fun n hn ↦ ?_)
  obtain ⟨x, hx, rfl⟩ := hb hn
  exact (hk hx).resolve_left (fun h ↦ h hn)

variable (hp : (p : Filter ℕ) ≤ cofinite)
include hp

theorem continuousOn_val {A : Set (Space p a)} (hA : IsCountablyCompact A) :
    ContinuousOn val A := by
  refine continuousOn_iff.mpr fun x _ V hV hx ↦ ?_
  have ht : (row '' A)ᶜ ∈ p := hp (finite_rows hA).compl_mem_cofinite
  have hu := open_iff.mp (open_rows (a := a) ht)
  refine ⟨val ⁻¹' V ∪ row ⁻¹' (row '' A)ᶜ, open_iff.mpr ?_, Or.inl hx, ?_⟩
  · rw [preimage_union]
    exact ⟨hV.union hu.1, fun _ ↦ mem_of_superset ht fun _ hn ↦ Or.inr hn⟩
  · exact fun _ h ↦ h.1.resolve_right fun he ↦ he (mem_image_of_mem row h.2)

theorem cc_iff (A : Set (Space p a)) : IsCountablyCompact A ↔ IsCountablyCompact (val '' A) := by
  constructor
  · intro hA
    have h := (isCountablyCompact_iff_isCountablyCompact_univ.mp hA).image
      (continuousOn_iff_continuous_domRestrict.mp (continuousOn_val hp hA))
    have he : A.domRestrict val '' Set.univ = val '' A := by
      rw [image_univ]
      ext y
      exact ⟨fun ⟨x, hx⟩ ↦ ⟨x, x.property, hx⟩, fun ⟨x, hx, hy⟩ ↦ ⟨⟨x, hx⟩, hy⟩⟩
    exact he ▸ h
  · intro h
    have hc := h.image (continuous_put (a := a) (p := p))
    rwa [image_image, show (fun x ↦ put p a (val x)) = id from rfl, image_id] at hc

theorem compact_iff (A : Set (Space p a)) : IsCompact A ↔ IsCompact (val '' A) := by
  refine ⟨fun h ↦ h.image_of_continuousOn (continuousOn_val hp h.isCountablyCompact), fun h ↦ ?_⟩
  have hc := h.image (continuous_put (a := a) (p := p))
  rwa [image_image, show (fun x ↦ put p a (val x)) = id from rfl, image_id] at hc

/-- The compact and countably compact sets are those of the ordinary sum. Each of them meets
finitely many rows, and the two topologies agree on it, since `put` is continuous. -/
theorem compact_subsets (A : Set (Space p a)) :
    (IsCountablyCompact A ↔ IsCountablyCompact (val '' A)) ∧
    (IsCompact A ↔ IsCompact (val '' A)) ∧
    (IsCountablyCompact A → (row '' A).Finite ∧ ContinuousOn val A) :=
  ⟨cc_iff hp A, compact_iff hp A, fun h ↦ ⟨finite_rows h, continuousOn_val hp h⟩⟩

theorem continuous_iff {D : Type} [TopologicalSpace D] [CompactlyGeneratedSpace D]
    (f : D → Space p a) : Continuous f ↔ Continuous (val ∘ f) := by
  refine ⟨fun hf ↦ ?_, fun hf ↦ continuous_put.comp hf⟩
  refine continuous_from_compactlyGeneratedSpace _ fun E _ _ _ g hg ↦ ?_
  have h := hf.comp hg
  exact (continuousOn_val hp (isCompact_range h).isCountablyCompact).comp_continuous h
    (fun x ↦ mem_range_self x)

end

end TopologyByExample.SectionSum
