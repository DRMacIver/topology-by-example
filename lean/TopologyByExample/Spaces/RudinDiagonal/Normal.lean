/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Geometry
public import TopologyByExample.Theorems.RudinDiagonal.Traces
import all TopologyByExample.Spaces.LeafBundle002

/-!
# Normality of the translated Rudin surface

Only the prescribed hits and the existence of plane charts are needed
for Rudin's trace argument. Upper traces of closed sets are contained
in the corresponding lower traces up to a countable set. Intersections
of lower traces of disjoint closed sets are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Req TopologicalSpace

private theorem simultaneous (r : Req) {S T : Set Surface} (hs : IsClosed S) (ht : IsClosed T)
    (hl : range r.left ⊆ point r.kind ⁻¹' S) (hr : range r.right ⊆ point r.kind ⁻¹' T) :
    point true (r.tag, mid) ∈ S ∩ T := by
  obtain ⟨w, hw⟩ := realizes r
  have h : Tendsto (fun n ↦ point r.kind (w.d n)) atTop (𝓝 (point true (r.tag, mid))) := by
    have ht : Tendsto (fun n ↦ param (some r.tag) ((w.d n).1, mid)) atTop
        (𝓝 (point true (r.tag, mid))) := by
      rw [← anchor]
      exact ((continuous_param _).tendsto _).comp (w.lim.prodMk_nhds tendsto_const_nhds)
    refine ht.congr fun n ↦ ?_
    simp only [param, run, face, (hw n).1, (hw n).2, Prod.mk.eta]
    rfl
  constructor
  · have hd : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
    refine hs.mem_of_tendsto (h.comp hd) (Eventually.of_forall fun n ↦ ?_)
    exact hl (by simpa only [mem_range, side, Nat.mul_mod_right, ↓reduceIte] using w.mem (2 * n))
  · have hd : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
    refine ht.mem_of_tendsto (h.comp hd) (Eventually.of_forall fun n ↦ ?_)
    exact hr (by simpa [side, show (2 * n + 1) % 2 ≠ 0 by omega] using w.mem (2 * n + 1))

/-- The translated surface satisfies the lower trace condition. -/
theorem small : SmallIntersections (point true) := by
  intro S T hs ht hd
  by_contra h
  obtain ⟨u, hu, h₁⟩ := trace_sequence (s := point true ⁻¹' S) (b := true)
    (fun hc ↦ h (hc.mono inter_subset_left))
  obtain ⟨v, hv, h₂⟩ := trace_sequence (s := point true ⁻¹' T) (b := true)
    (fun hc ↦ h (hc.mono inter_subset_right))
  let r : Req := ⟨(true, u, v), by simp, fun hc ↦ h (hc.mono (inter_subset_inter h₁ h₂))⟩
  have hh := simultaneous r hs ht hu hv
  exact disjoint_left.mp hd hh.1 hh.2

private theorem upper_localized {S : Set Surface} (hs : IsClosed S) {U : Set I}
    (ho : IsOpen U) (hd : Disjoint (closure U) (lowerTrace (point true) S)) :
    (U ∩ trace false (point false ⁻¹' S)).Countable := by
  let G := Prod.fst ⁻¹' U ∩ point false ⁻¹' S
  have hsub : U ∩ trace false (point false ⁻¹' S) ⊆ trace false G := by
    intro x hx
    apply closure_mono _ ((ho.preimage (continuous_fst (Y := ℝ))).inter_closure
      (show axis x ∈ Prod.fst ⁻¹' U ∩ closure (place false '' (point false ⁻¹' S)) from hx))
    rintro _ ⟨hu, d, hd, rfl⟩
    exact ⟨d, ⟨hu, hd⟩, rfl⟩
  by_contra h
  obtain ⟨u, hu, h₁⟩ := trace_sequence (b := false) (s := G) fun hc ↦ h (hc.mono hsub)
  let r : Req := ⟨(false, u, u), fun _ ↦ rfl, fun hc ↦
    h (hc.mono (subset_inter (hsub.trans h₁) (hsub.trans h₁)))⟩
  have hl : range r.left ⊆ point r.kind ⁻¹' S := fun _ h ↦ (hu h).2
  have he := (simultaneous r hs hs hl hl).1
  apply disjoint_left.mp hd _ (mem_lowerTrace he)
  obtain ⟨w⟩ := witness_exists r
  refine isClosed_closure.mem_of_tendsto w.lim (Eventually.of_forall fun n ↦ subset_closure ?_)
  have hmem : w.d n ∈ range u := by
    have hl' : r.left = u := rfl
    have hr' : r.right = u := rfl
    simpa only [mem_range, side, hl', hr', ite_self] using w.mem n
  exact (hu hmem).1

/-- Only countably many upper trace points can be missing below. -/
theorem missing {S : Set Surface} (hs : IsClosed S) :
    (trace false (point false ⁻¹' S) \ lowerTrace (point true) S).Countable := by
  obtain ⟨U, hcov, hu⟩ := cover_away (S := (lowerTrace (point true) S)ᶜ)
    IsLindelof.of_coe (trace_closed true (point true ⁻¹' S)) disjoint_compl_left
  refine (countable_iUnion fun n ↦ upper_localized hs (hu n).1 (hu n).2).mono ?_
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov hx.2)
  exact mem_iUnion.mpr ⟨n, hn, hx.1⟩

theorem lindelof_chart (i : Option I) : IsLindelof (range (param i)) := by
  rw [← image_univ]
  exact isLindelof_univ.image (continuous_param i)

private theorem separating_cover {S T : Set Surface} (hs : IsClosed S) (ht : IsClosed T)
    (hd : Disjoint S T) : HasSeparatingCover S T := by
  let E := (lowerTrace (point true) S ∩ lowerTrace (point true) T) ∪
    (trace false (point false ⁻¹' T) \ lowerTrace (point true) T)
  have hc : E.Countable := (small hs ht hd).union (missing ht)
  let : Countable E := hc.to_subtype
  let L := range (param none) ∪ ⋃ x : E, range (param (some x.val))
  have hl : IsLindelof L :=
    (lindelof_chart _).union (isLindelof_iUnion fun _ ↦ lindelof_chart _)
  obtain ⟨V, hv, hv'⟩ := cover_away (hl.inter_right hs) ht (hd.mono_left inter_subset_right)
  obtain ⟨U, hu, hu'⟩ := cover_away (S := (closure (projection '' T))ᶜ)
    IsLindelof.of_coe isClosed_closure disjoint_compl_left
  refine ⟨fun n ↦ V n ∪ projection ⁻¹' U n, ?_, fun n ↦ ⟨(hv' n).1.union
    ((hu' n).1.preimage continuous_projection), ?_⟩⟩
  · intro z hz
    by_cases h : projection z ∈ closure (projection '' T)
    · have hm : z ∈ L := by
        rcases z with ⟨_ | _, x, y⟩
        · exact Or.inl ⟨(x, y), rfl⟩
        have hx : x ∈ lowerTrace (point true) S := mem_lowerTrace (d := (x, y)) hz
        have he : x ∈ E := by
          by_cases h' : x ∈ lowerTrace (point true) T
          · exact Or.inl ⟨hx, h'⟩
          exact Or.inr ⟨(axis_mem (x := x) (S := T) h).resolve_right h', h'⟩
        exact Or.inr (mem_iUnion.mpr ⟨⟨x, he⟩, (x, y), anchor x y⟩)
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hv ⟨hm, hz⟩)
      exact mem_iUnion.mpr ⟨n, Or.inl hn⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hu h)
    exact mem_iUnion.mpr ⟨n, Or.inr hn⟩
  · rw [closure_union, disjoint_union_left]
    refine ⟨(hv' n).2, disjoint_left.mpr ?_⟩
    intro z hz ht'
    exact disjoint_left.mp (hu' n).2 (continuous_projection.closure_preimage_subset _ hz)
      (subset_closure (mem_image_of_mem projection ht'))

instance : NormalSpace Surface :=
  ⟨fun _ _ hs ht hd ↦ hasSeparatingCovers_iff_separatedNhds.mp
    ⟨separating_cover hs ht hd, separating_cover ht hs hd.symm⟩⟩

end TopologyByExample.RudinDiagonal
