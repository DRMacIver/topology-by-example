/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParityTreeBasis

/-!
# Ultrafilter limits on the parity tree

Two limits at distinct addresses have comparable addresses, and the
shorter address must carry a focal point. The two parity points at a
single address can both be limits only if the ordinary point there
is also a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ParityTree

open ParityTree.Space

variable {f : Ultrafilter Space} {w : List ℕ} {x y : Space}

private theorem no_edge (hf : f.toFilter ≤ cofinite) (w : List ℕ) (j : ℕ)
    (h : f.toFilter ≤ 𝓝 (e w j)) : False := by
  obtain ⟨z, hz, hn⟩ := Filter.nonempty_of_mem (inter_mem (h ((open_edge w j).mem_nhds rfl))
    (hf (finite_singleton (e w j)).compl_mem_cofinite))
  exact hn hz

private theorem cone_mem (hf : f.toFilter ≤ cofinite) (hx : f.toFilter ≤ 𝓝 x) :
    cone (addr x) ∈ f.toFilter := by
  have hm : x ∈ Bq (addr x) := by
    by_cases h : x = q (addr x)
    · exact .inl h
    exact .inr (.inl (.inl (.inl ⟨mem_cone.mpr (List.suffix_refl _), h⟩)))
  filter_upwards [hx ((open_Bq _).mem_nhds hm),
    hf (incomingEdges_finite (addr x)).compl_mem_cofinite,
    hf (prevEdges_finite (addr x)).compl_mem_cofinite,
    hf (extraEdges_finite (addr x)).compl_mem_cofinite] with z hz hi hp he
  rcases hz with hz | (((hz | hz) | hz) | hz)
  · rw [mem_singleton_iff.mp hz]
    exact mem_cone.mpr (List.suffix_refl _)
  · exact hz.1
  · exact (hi hz).elim
  · exact (hp hz).elim
  · exact (he hz).elim

private theorem focal_spec (h : w <:+ addr x) : x ⤳ q w :=
  specializes_iff_forall_open.mpr fun _ ho hq ↦ (rules ho).focal w hq (mem_cone.mpr h)

private theorem lower_spec (w : List ℕ) (b : Bool) : p w ⤳ r w b :=
  specializes_iff_forall_open.mpr fun _ ho hr ↦ (rules ho).lower w b hr

private theorem suffix_step {u v : List ℕ} (h : u <:+ v) (hne : u ≠ v) :
    ∃ j : ℕ, j :: u <:+ v := by
  obtain ⟨a, rfl⟩ := h
  induction a with
  | nil => exact (hne rfl).elim
  | cons k a ih =>
    by_cases ha : u = a ++ u
    · exact ⟨k, by simp only [List.cons_append, ← ha]; exact List.suffix_refl _⟩
    obtain ⟨j, hj⟩ := ih ha
    exact ⟨j, hj.trans (List.suffix_cons _ _)⟩

private def band (w : List ℕ) (N : ℕ) : Set Space :=
  {z | addr z = w ∨ ∃ j ≥ N, z ∈ cone (j :: w)}

private theorem child_band {i N : ℕ} (hi : N ≤ i) : Z (i :: w) ⊆ band w N := by
  rintro z ((h | h) | h)
  · exact .inr ⟨i, hi, h.1⟩
  · change z = e w i at h
    exact .inl (h ▸ rfl)
  cases i with
  | zero => exact (show z ∈ (∅ : Set Space) from h).elim
  | succ j =>
    change z = e w j at h
    exact .inl (h ▸ rfl)

private theorem r_band (hf : f.toFilter ≤ cofinite) (b : Bool) (hr : f.toFilter ≤ 𝓝 (r w b))
    (N : ℕ) : band w (N + 1) ∈ f.toFilter := by
  filter_upwards [hr ((open_Br w b (N + 1)).mem_nhds (mem_insert _ _)),
    hf (incomingEdges_finite w).compl_mem_cofinite] with z hz hi
  rcases hz with hz | ((hz | (hz | hz)) | hz)
  · exact .inl (mem_singleton_iff.mp hz ▸ rfl)
  · exact .inl (mem_singleton_iff.mp hz ▸ rfl)
  · exact (hi hz).elim
  · obtain ⟨j, hj, hz⟩ := mem_iUnion₂.mp hz
    exact child_band hj hz
  obtain ⟨j, hj, hz⟩ := mem_iUnion₂.mp hz
  split at hz
  · rcases hz with hz | (hz | hz)
    · exact .inr ⟨j, hj, mem_singleton_iff.mp hz ▸ mem_cone.mpr (List.suffix_refl _)⟩
    · exact child_band hj hz
    cases j with
    | zero => omega
    | succ j => exact (show z ∈ (∅ : Set Space) from hz).elim
  exact hz.elim

private theorem focal_of_shorter (hf : f.toFilter ≤ cofinite)
    (hx : f.toFilter ≤ 𝓝 x) (hy : f.toFilter ≤ 𝓝 y)
    (h : addr x <:+ addr y) (hne : addr x ≠ addr y) : x = q (addr x) := by
  obtain ⟨j, hj⟩ := suffix_step h hne
  by_contra hn
  have hb : band (addr x) (j+1) ∈ f.toFilter := by
    cases x with
    | e w k => exact (no_edge hf w k hx).elim
    | q w => exact (hn rfl).elim
    | r w b => exact r_band hf b hx _
    | p w => exact r_band hf true (hx.trans (lower_spec w true)) _
  obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem hb (cone_mem hf hy))
  have hc := hj.trans (mem_cone.mp hz')
  rcases hz with he | ⟨k, hk, hm⟩
  · have := hc.length_le
    rw [he, List.length_cons] at this
    omega
  have he : j :: addr x = k :: addr x := by
    rcases List.suffix_or_suffix_of_suffix hc (mem_cone.mp hm) with hs | hs
    · exact hs.eq_of_length rfl
    exact (hs.eq_of_length rfl).symm
  exact (Nat.ne_of_lt hk) (List.cons.inj he).1

private theorem parity_only {N : ℕ} {b : Bool} {z : Space}
    (h : z ∈ Br w b (N + 1)) (hne : z ≠ r w b) (hz : z ∉ Bp w (N + 1)) :
    ∃ j, z = q (j :: w) ∧ parity j = b := by
  rcases h with he | (he | hm)
  · exact (hne he).elim
  · exact (hz he).elim
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp hm
  split at hm
  · rcases hm with he | (he | he)
    · exact ⟨j, he, ‹_›⟩
    · exact (hz (.inr (.inr (mem_iUnion₂.mpr ⟨j, hj, he⟩)))).elim
    cases j with
    | zero => omega
    | succ k => exact (show z ∈ (∅ : Set Space) from he).elim
  exact hm.elim

private theorem parity_limit (hf : f.toFilter ≤ cofinite) {a b : Bool} (hab : a ≠ b)
    (ha : f.toFilter ≤ 𝓝 (r w a)) (hb : f.toFilter ≤ 𝓝 (r w b)) :
    f.toFilter ≤ 𝓝 (p w) := by
  apply le_nhds_iff.mpr
  intro U hm ho
  obtain ⟨N, hn⟩ := Bp_subset ho hm
  filter_upwards [ha ((open_Br w a (N + 1)).mem_nhds (mem_insert _ _)),
    hb ((open_Br w b (N + 1)).mem_nhds (mem_insert _ _)),
    hf (finite_singleton (r w a)).compl_mem_cofinite,
    hf (finite_singleton (r w b)).compl_mem_cofinite] with z za zb ua ub
  apply hn
  apply Bp_anti w (Nat.le_succ N)
  by_contra hz
  obtain ⟨i, rfl, hi⟩ := parity_only za ua hz
  obtain ⟨j, he, hj⟩ := parity_only zb ub hz
  cases he
  exact hab (hi.symm.trans hj)

private theorem same_address (hf : f.toFilter ≤ cofinite) (hx : f.toFilter ≤ 𝓝 x)
    (hy : f.toFilter ≤ 𝓝 y) (he : addr x = addr y) :
    ∃ z, f.toFilter ≤ 𝓝 z ∧ z ⤳ x ∧ z ⤳ y := by
  by_cases hq : x = q (addr x)
  · refine ⟨y, hy, ?_, specializes_refl _⟩
    rw [hq]
    apply focal_spec
    rw [he]
  by_cases hq' : y = q (addr y)
  · refine ⟨x, hx, specializes_refl _, ?_⟩
    rw [hq']
    apply focal_spec
    rw [he]
  cases x <;> cases y <;> simp only [addr] at he
  all_goals first
    | exact (hq rfl).elim
    | exact (hq' rfl).elim
    | exact (no_edge hf _ _ hx).elim
    | exact (no_edge hf _ _ hy).elim
    | subst_vars
  · exact ⟨_, hx, specializes_refl _, specializes_refl _⟩
  · exact ⟨_, hx, specializes_refl _, lower_spec _ _⟩
  · exact ⟨_, hy, lower_spec _ _, specializes_refl _⟩
  rename_i a w b
  by_cases hab : a = b
  · subst b
    exact ⟨_, hx, specializes_refl _, specializes_refl _⟩
  exact ⟨_, parity_limit hf hab hx hy, lower_spec _ _, lower_spec _ _⟩

/-- Any two limits of an ultrafilter have a common generalisation among its limits. -/
theorem directed_limits (f : Ultrafilter Space) (x y : Space)
    (hx : f.toFilter ≤ 𝓝 x) (hy : f.toFilter ≤ 𝓝 y) :
    ∃ z, f.toFilter ≤ 𝓝 z ∧ z ⤳ x ∧ z ⤳ y := by
  rcases f.le_cofinite_or_eq_pure with hf | ⟨z, rfl⟩
  · by_cases he : addr x = addr y
    · exact same_address hf hx hy he
    obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem (cone_mem hf hx) (cone_mem hf hy))
    rcases List.suffix_or_suffix_of_suffix (mem_cone.mp hz) (mem_cone.mp hz') with h | h
    · refine ⟨y, hy, ?_, specializes_refl _⟩
      rw [focal_of_shorter hf hx hy h he]
      exact focal_spec h
    refine ⟨x, hx, specializes_refl _, ?_⟩
    rw [focal_of_shorter hf hy hx h (Ne.symm he)]
    exact focal_spec h
  exact ⟨z, pure_le_nhds _, specializes_iff_pure.mpr hx, specializes_iff_pure.mpr hy⟩

end TopologyByExample.ParityTree
