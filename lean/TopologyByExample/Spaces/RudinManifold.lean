/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinManifoldTopology

/-!
# Normality of Rudin’s first manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Req

/-- View the portion of a set in one square in its usual planar coordinates. -/
def part (b : Bool) (S : Set Space) := incl b ⁻¹' S

/-- The two closed traces of a set on the collapsed axis. -/
def edge (b : Bool) (S : Set Space) := trace b (part b S)

private theorem limit_hits (r : Req) {S T : Set Space} (hs : IsClosed S) (ht : IsClosed T)
    (hl : range r.left ⊆ part r.kind S) (hr : range r.right ⊆ part r.kind T) :
    incl true (r.tag, mid) ∈ S ∩ T := by
  obtain ⟨w, hw⟩ := hits r
  let f (n : ℕ) := run (sheet (some r.tag)) ((w.d n).1, mid)
  have h : Tendsto f atTop (𝓝 (incl true (r.tag, mid))) := by
    rw [← run_anchor]
    exact ((continuous_run _).tendsto _).comp (w.lim.prodMk_nhds tendsto_const_nhds)
  have hf (n : ℕ) : f n = incl r.kind (w.d n) := by
    simp [f, run, sheet, (hw n).1, (hw n).2]
  constructor
  · have hd : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
    refine hs.mem_of_tendsto (h.comp hd) (Eventually.of_forall fun n ↦ ?_)
    rw [Function.comp_apply, hf]
    exact hl (by simpa [side] using w.mem (2 * n))
  · have hd : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
    refine ht.mem_of_tendsto (h.comp hd) (Eventually.of_forall fun n ↦ ?_)
    rw [Function.comp_apply, hf]
    exact hr (by simpa [side, show (2 * n + 1) % 2 ≠ 0 by omega] using w.mem (2 * n + 1))


private theorem trace_sequence {b : Bool} {s : Set D} (h : ¬(trace b s).Countable) :
    ∃ u : ℕ → D, range u ⊆ s ∧ trace b s ⊆ trace b (range u) := by
  obtain ⟨t, hc, ht, hd⟩ := exists_countable_dense_subset s
  have hn : t.Nonempty := by
    by_contra! hn
    have hs : s = ∅ := by simpa [hn] using hd
    simp [trace, hs] at h
  obtain ⟨u, rfl⟩ := hc.exists_eq_range hn
  have hp : Continuous (place b) := by
    cases b
    · exact continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
    · exact continuous_fst.prodMk continuous_const
  refine ⟨u, ht, preimage_mono ?_⟩
  exact (closure_mono (image_mono hd)).trans_eq (closure_image_closure hp)

/-- Two disjoint closed sets have overlapping lower traces at only countably many points. -/
theorem lower_inter {S T : Set Space} (hs : IsClosed S) (ht : IsClosed T) (hd : Disjoint S T) :
    (edge true S ∩ edge true T).Countable := by
  by_contra h
  obtain ⟨u, hu, h₁⟩ := trace_sequence (s := part true S) (b := true)
    (fun hc ↦ h (hc.mono inter_subset_left))
  obtain ⟨v, hv, h₂⟩ := trace_sequence (s := part true T) (b := true)
    (fun hc ↦ h (hc.mono inter_subset_right))
  let r : Req := ⟨(true, u, v), by simp, fun hc ↦ h (hc.mono (inter_subset_inter h₁ h₂))⟩
  exact disjoint_left.mp hd (limit_hits r hs ht hu hv).1 (limit_hits r hs ht hu hv).2

private theorem cover_away {X : Type} [TopologicalSpace X] [RegularSpace X]
    {S T : Set X} (hs : IsLindelof S) (ht : IsClosed T) (hd : Disjoint S T) :
    HasSeparatingCover S T := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact Set.hasSeparatingCover_empty_left _
  have : Nonempty S := hn.to_subtype
  have ex (x : S) : ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ Disjoint (closure U) T := by
    obtain ⟨V, hv, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
      (ht.compl_mem_nhds (disjoint_left.mp hd x.property))
    exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hv,
      disjoint_left.mpr fun _ hx ↦ hsub (closure_minimal interior_subset hc hx)⟩
  choose U ho hm hd' using ex
  obtain ⟨f, hf⟩ := hs.indexed_countable_subcover U ho
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩)
  exact ⟨U ∘ f, hf, fun n ↦ ⟨ho _, hd' _⟩⟩

private theorem upper_local {S : Set Space} (hs : IsClosed S) {U : Set I} (ho : IsOpen U)
    (hd : Disjoint (closure U) (edge true S)) : (U ∩ edge false S).Countable := by
  let G := Prod.fst ⁻¹' U ∩ part false S
  have hsub : U ∩ edge false S ⊆ trace false G := by
    intro x hx
    apply closure_mono _ ((ho.preimage (continuous_fst (Y := ℝ))).inter_closure
      (show axis x ∈ Prod.fst ⁻¹' U ∩ closure (place false '' part false S) from hx))
    rintro _ ⟨hu, d, hd, rfl⟩
    exact ⟨d, ⟨hu, hd⟩, rfl⟩
  by_contra h
  obtain ⟨u, hu, h₁⟩ := trace_sequence (b := false) (s := G) fun hc ↦ h (hc.mono hsub)
  let r : Req := ⟨(false, u, u), fun _ ↦ rfl, fun hc ↦
    h (hc.mono (subset_inter (hsub.trans h₁) (hsub.trans h₁)))⟩
  have hl : range r.left ⊆ part r.kind S := fun _ h ↦ (hu h).2
  have he : incl true (r.tag, mid) ∈ S := (limit_hits r hs hs hl hl).1
  have hmem : r.tag ∈ edge true S :=
    subset_closure (show axis r.tag ∈ place true '' part true S from ⟨_, he, rfl⟩)
  apply disjoint_left.mp hd _ hmem
  obtain ⟨w⟩ := witness_exists r
  refine isClosed_closure.mem_of_tendsto w.lim (Eventually.of_forall fun n ↦ subset_closure ?_)
  have hmem' : w.d n ∈ range u := by
    have hl' : r.left = u := rfl
    have hr' : r.right = u := rfl
    simpa [side, hl', hr'] using w.mem n
  exact (hu hmem').1

/-- Apart from countably many abscissae, every approach to the axis by upper
points of a closed set is also seen from its lower part. -/
theorem upper_diff {S : Set Space} (hs : IsClosed S) :
    (edge false S \ edge true S).Countable := by
  obtain ⟨U, hcov, hu⟩ := cover_away (S := (edge true S)ᶜ)
    IsLindelof.of_coe (trace_closed true (part true S)) disjoint_compl_left
  refine (countable_iUnion fun n ↦ upper_local hs (hu n).1 (hu n).2).mono ?_
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov hx.2)
  exact mem_iUnion.mpr ⟨n, hn, hx.1⟩


private theorem axis_mem {S : Set Space} {x : I} (hx : axis x ∈ closure (flat '' S)) :
    x ∈ edge false S ∪ edge true S := by
  have h : flat '' S ⊆ place false '' part false S ∪ place true '' part true S := by
    rintro _ ⟨⟨_ | _, d⟩, hd, rfl⟩
    · exact .inl ⟨d, hd, rfl⟩
    · exact .inr ⟨d, hd, rfl⟩
  have he := closure_mono h hx
  rw [closure_union] at he
  exact he

private theorem chart_lindelof (i : Option I) : IsLindelof (range (run (sheet i))) := by
  rw [← image_univ]
  exact isLindelof_univ.image (continuous_run i)

private theorem separating {S T : Set Space} (hs : IsClosed S) (ht : IsClosed T)
    (hd : Disjoint S T) : HasSeparatingCover S T := by
  let E := (edge true S ∩ edge true T) ∪ (edge false T \ edge true T)
  have hc : E.Countable := (lower_inter hs ht hd).union (upper_diff ht)
  have : Countable E := hc.to_subtype
  let L := range (run (sheet none)) ∪ ⋃ x : E, range (run (sheet (some x.val)))
  have hl : IsLindelof L :=
    (chart_lindelof _).union (isLindelof_iUnion fun _ ↦ chart_lindelof _)
  obtain ⟨V, hv, hv'⟩ := cover_away (hl.inter_right hs) ht (hd.mono_left inter_subset_right)
  obtain ⟨U, hu, hu'⟩ := cover_away (S := (closure (flat '' T))ᶜ)
    IsLindelof.of_coe isClosed_closure disjoint_compl_left
  refine ⟨fun n ↦ V n ∪ flat ⁻¹' U n, ?_, fun n ↦ ⟨(hv' n).1.union
    ((hu' n).1.preimage continuous_flat), ?_⟩⟩
  · intro z hz
    by_cases h : flat z ∈ closure (flat '' T)
    · have hm : z ∈ L := by
        rcases z with ⟨_ | _, x, y⟩
        · exact .inl ⟨(x, y), rfl⟩
        have hx : x ∈ edge true S :=
          subset_closure (show axis x ∈ place true '' part true S from ⟨(x, y), hz, rfl⟩)
        have he : x ∈ E := by
          by_cases h' : x ∈ edge true T
          · exact .inl ⟨hx, h'⟩
          · exact .inr ⟨(axis_mem (x := x) h).resolve_right h', h'⟩
        exact .inr (mem_iUnion.mpr ⟨⟨x, he⟩, (x, y), run_anchor x y⟩)
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hv ⟨hm, hz⟩)
      exact mem_iUnion.mpr ⟨n, .inl hn⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hu h)
      exact mem_iUnion.mpr ⟨n, .inr hn⟩
  · rw [closure_union, disjoint_union_left]
    refine ⟨(hv' n).2, disjoint_left.mpr ?_⟩
    intro z hz ht'
    exact disjoint_left.mp (hu' n).2 (continuous_flat.closure_preimage_subset _ hz)
      (subset_closure (mem_image_of_mem flat ht'))

/-- The first manifold is normal Hausdorff. -/
theorem normal_hausdorff : NormalSpace Space ∧ T2Space Space :=
  ⟨⟨fun _ _ hs ht hd ↦ hasSeparatingCovers_iff_separatedNhds.mp
    ⟨separating hs ht hd, separating ht hs hd.symm⟩⟩, inferInstance⟩

end TopologyByExample.RudinManifold
