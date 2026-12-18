/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactChainFan

/-!
# Covering properties of a fan of compact chains

The tip has a basis of closed neighbourhoods. Away from the tip each
point has a closed compact neighbourhood consisting of one or two blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactChainFan

open Fan

variable {B : Type*} {e : Ends B}

/-- Union of blocks selected independently on each ray. -/
def region (e : Ends B) (P : ℕ → ℕ → Prop) : Set (Fan e) :=
  {a | ∃ i n, P i n ∧ a ∈ range (block e i n)}

theorem block_region {P : ℕ → ℕ → Prop} {i n : ℕ} (h : P i n) (x : B) :
    block e i n x ∈ region e P := ⟨i, n, h, mem_range_self _⟩

theorem pt_region {P : ℕ → ℕ → Prop} {i n : ℕ} (h : P i n) (x : {x : B // x ≠ e.R}) :
    pt i n x ∈ region e P := block_pt i n x ▸ block_region h x.val

theorem tip_not_region (e : Ends B) (P : ℕ → ℕ → Prop) : tip ∉ region e P := by
  rintro ⟨i,n,_,x,h⟩
  exact block_ne_tip e i n x h

theorem pt_region_cases {P : ℕ → ℕ → Prop} {i n : ℕ} {x : {x : B // x ≠ e.R}}
    (h : pt i n x ∈ region e P) : P i n ∨ (x = left e ∧ ∃ k, n = k+1 ∧ P i k) := by
  obtain ⟨j,m,hp,y,he⟩ := h
  unfold block at he
  split at he
  · cases he
    exact .inr ⟨rfl, m, rfl, hp⟩
  cases he
  exact .inl hp

variable [TopologicalSpace B] [T1Space B]

private theorem closed_trace {P : ℕ → ℕ → Prop} {S : Set (Fan e)}
    (h : ∀ i n x, block e i n x ∈ S ↔ block e i n x ∈ region e P)
    (i n : ℕ) : IsClosed (block e i n ⁻¹' S) := by
  by_cases hp : P i n
  · rw [eq_univ_of_forall (s := block e i n ⁻¹' S) fun x ↦ (h i n x).mpr (block_region hp x)]
    exact isClosed_univ
  refine (((finite_singleton e.R).insert e.L).subset ?_).isClosed
  intro x hx
  by_cases hr : x = e.R
  · exact .inr hr
  have hx' := (h i n x).mp hx
  rw [show block e i n x = pt i n ⟨x, hr⟩ from block_pt i n (e := e) ⟨x, hr⟩] at hx'
  exact .inl (congrArg Subtype.val ((pt_region_cases hx').resolve_left hp).1)

theorem closed_tip_region (e : Ends B) (P : ℕ → ℕ → Prop) :
    IsClosed (insert tip (region e P)) := by
  refine closed_iff.mpr ⟨closed_trace (P := P) (by simp), fun h ↦ (h (mem_insert _ _)).elim⟩

theorem closed_region {P : ℕ → ℕ → Prop} (e : Ends B)
    (hp : ∀ i, ∃ N, ∀ n ≥ N, ¬ P i n) : IsClosed (region e P) := by
  refine closed_iff.mpr ⟨closed_trace (P := P) (by simp), fun _ i ↦ ?_⟩
  obtain ⟨N, hn⟩ := hp i
  refine ⟨N+1, fun n h x hx ↦ ?_⟩
  unfold block at hx
  split at hx
  · obtain ⟨k, he, hk⟩ := ((pt_region_cases hx).resolve_left (hn _ (by omega))).2
    exact hn k (by omega) hk
  obtain ⟨k, he, hk⟩ := ((pt_region_cases hx).resolve_left (hn _ (by omega))).2
  exact hn k (by omega) hk

theorem region_nhds_tip (e : Ends B) (N : ℕ → ℕ) :
    insert tip (region e fun i n ↦ N i ≤ n) ∈ 𝓝 tip := by
  have hc := closed_region (P := fun i n ↦ n < N i) e
    (fun i ↦ ⟨N i, fun _ hn ↦ not_lt.mpr hn⟩)
  refine mem_of_superset (hc.isOpen_compl.mem_nhds (tip_not_region _ _)) ?_
  rintro (_ | ⟨i,n,x⟩) h
  · exact mem_insert _ _
  have hn : N i ≤ n := le_of_not_gt fun hh ↦ h (pt_region (P := fun j m ↦ m < N j) hh x)
  exact .inr (pt_region (P := fun j m ↦ N j ≤ m) hn x)

/-- The union of the blocks incident to a level is a closed compact neighbourhood. -/
theorem compact_region [CompactSpace B] (i n : ℕ) (x : {x : B // x ≠ e.R}) :
    ∃ K ∈ 𝓝 (pt i n x), IsClosed K ∧ IsCompact K := by
  let P := fun j m ↦ j = i ∧ (m = n ∨ m = n-1)
  refine ⟨region e P, ?_, closed_region _ (fun j ↦ ⟨n+1, ?_⟩), ?_⟩
  · have hc := closed_tip_region e (fun j m ↦ ¬ P j m)
    have hx : pt i n x ∉ insert tip (region e fun j m ↦ ¬ P j m) := by
      rintro (h | h)
      · cases h
      rcases pt_region_cases h with h | ⟨_, k, he, hk⟩
      · exact h ⟨rfl, .inl rfl⟩
      exact hk ⟨rfl, .inr (by omega)⟩
    refine mem_of_superset (hc.isOpen_compl.mem_nhds hx) ?_
    rintro (_ | ⟨j,m,y⟩) h
    · exact (h (mem_insert _ _)).elim
    exact pt_region (by_contra fun hn ↦ h (.inr (pt_region hn y))) y
  · rintro m hm ⟨_, h⟩
    omega
  have he : region e P = range (block e i n) ∪ range (block e i (n-1)) := by
    ext a
    simp [region, P, or_and_right, exists_or]
  rw [he]
  exact (isCompact_range (continuous_block _ _ _)).union
    (isCompact_range (continuous_block _ _ _))

instance [Countable B] [CompactSpace B] : ParacompactSpace (Fan e) := by
  refine paracompactSpace_of_finite_local_cover fun U ho hu a ↦ ?_
  cases a with
  | tip =>
    obtain ⟨u, h, ht⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ (tip : Fan e) : tip ∈ ⋃₀ U)
    choose N hn using (ho u h).2 ht
    have hc := closed_tip_region e (fun i n ↦ N i ≤ n)
    refine ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr (region_nhds_tip e N),
      {u}, finite_singleton _, singleton_subset_iff.mpr h, ?_⟩
    rw [sUnion_singleton]
    apply (closure_minimal interior_subset hc).trans
    rintro _ (h' | ⟨i,n,h',x,rfl⟩)
    · exact mem_singleton_iff.mp h' ▸ ht
    exact hn i n h' x
  | pt i n x =>
    obtain ⟨K, hk, hc, hs⟩ := compact_region i n x
    obtain ⟨F, hf, hfin, hsub⟩ := hs.elim_finite_subcover_image (c := id) ho
      (by simp only [id, ← sUnion_eq_biUnion, hu, subset_univ])
    exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hk, F, hfin, hf,
      (closure_minimal interior_subset hc).trans (by rwa [sUnion_eq_biUnion])⟩

/-- A compact set can meet only finitely many rays away from the tip. -/
theorem finite_rays {K : Set (Fan e)} (hk : IsCompact K) :
    {i | ∃ n x, pt i n x ∈ K}.Finite := by
  classical
  let I := {i | ∃ n x, pt i n x ∈ K}
  have hp : ∀ i, ∃ n, i ∈ I → ∃ x, pt i n x ∈ K := by
    intro i
    by_cases h : i ∈ I
    · obtain ⟨n, hn⟩ := h
      exact ⟨n, fun _ ↦ hn⟩
    exact ⟨0, fun hi ↦ (h hi).elim⟩
  choose N hn using hp
  let P := fun i n ↦ n ≤ N i
  have hc := closed_region (P := P) e (fun i ↦ ⟨N i+1, fun n h ↦ not_le.mpr h⟩)
  let U := fun i ↦ (insert tip (region e fun j _ ↦ j ≠ i))ᶜ
  have ho (i : ℕ) : IsOpen (U i) := (closed_tip_region _ _).isOpen_compl
  have hu : K ∩ region e P ⊆ ⋃ i, U i := by
    rintro (_ | ⟨i,n,x⟩) h
    · exact (tip_not_region _ _ h.2).elim
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rintro (h' | h')
    · cases h'
    rcases pt_region_cases h' with h' | ⟨_, _, _, h'⟩ <;> exact h' rfl
  obtain ⟨s, hs⟩ := (hk.inter_right hc).elim_finite_subcover U ho hu
  refine s.finite_toSet.subset fun i hi ↦ ?_
  obtain ⟨x, hx⟩ := hn i hi
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hs ⟨hx, pt_region (P := P) le_rfl x⟩)
  have he : i = j := by_contra fun h ↦ hm (.inr (pt_region (P := fun k _ ↦ k ≠ j) h x))
  exact he.symm ▸ hj

/-- No compact set contains a neighbourhood of the tip. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace (Fan e) := by
  intro h
  obtain ⟨K, hk, hm⟩ := h.exists_compact_mem_nhds tip
  obtain ⟨U, hs, ho, ht⟩ := mem_nhds_iff.mp hm
  obtain ⟨i, hi⟩ := (finite_rays hk).exists_notMem
  obtain ⟨N, hn⟩ := ho.2 ht i
  exact hi ⟨N, left e, hs (by simpa only [block_left] using hn N le_rfl e.L)⟩

end TopologyByExample.CompactChainFan
