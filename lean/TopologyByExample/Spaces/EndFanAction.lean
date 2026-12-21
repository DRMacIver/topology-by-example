/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndFan

/-!
# Stabilizers on the fan with one end

The points forced by a single point determine which vertices lie on
the spine and which spine vertices are adjacent. Fixing two consecutive
edges therefore fixes the spine in the direction of the end, preserving
the corresponding tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.EndFan

open Space

private theorem mem_near_of_open {x y : Space}
    (h : ∀ U : Set Space, IsOpen U → x ∈ U → y ∈ U) : y ∈ near x := by
  by_cases hx : x = tip
  · subst x
    have ht (n : ℤ) := h _ (tail_open n) (tip_tail n)
    cases y with
    | tip => exact mem_near _
    | v m | e m | w m _ | s m _ =>
      have hm := ht (m + 2)
      simp [tail] at hm
  exact h _ (near_open hx) (mem_near _)

private theorem map_near (f : Space ≃ₜ Space) {x y : Space} (h : y ∈ near x) :
    f y ∈ near (f x) :=
  mem_near_of_open fun _ ho hx ↦ near_sub (ho.preimage f.continuous) hx h

/-- Homeomorphisms preserve the set of points forced by any given point. -/
theorem preserves_near (f : Space ≃ₜ Space) (x : Space) : f '' near x = near (f x) := by
  refine Subset.antisymm (image_subset_iff.mpr fun _ h ↦ map_near f h) ?_
  intro y hy
  exact ⟨f.symm y, by simpa using map_near f.symm hy, f.apply_symm_apply y⟩

private theorem fixed_tip (f : Space ≃ₜ Space) : f tip = tip := by
  by_contra h
  have ho : IsOpen (near tip) := by
    simpa only [preserves_near, f.symm_apply_apply] using f.symm.isOpenMap _ (near_open h)
  obtain ⟨n, hn⟩ := ho.2 (mem_near _)
  have hv := hn (show v n ∈ tail n from le_refl n)
  simp [near] at hv

private theorem vertex_of_two {x y z : Space} (hy : y ∈ near x) (hz : z ∈ near x)
    (hyx : y ≠ x) (hzx : z ≠ x) (hyz : y ≠ z) : ∃ n, x = v n := by
  cases x <;> simp [near] at hy hz ⊢ <;> grind

private theorem image_v (f : Space ≃ₜ Space) (n : ℤ) : ∃ m, f (v n) = v m :=
  vertex_of_two (map_near f (show e n ∈ near (v n) by simp [near]))
    (map_near f (show s n 0 ∈ near (v n) by simp [near]))
    (f.injective.ne (by simp)) (f.injective.ne (by simp)) (f.injective.ne (by simp))

private theorem image_w_ne_v (f : Space ≃ₜ Space) (n : ℤ) (k : ℕ) (m : ℤ) :
    f (w n k) ≠ v m := by
  intro he
  obtain ⟨j, hj⟩ := image_v f.symm m
  rw [← he, f.symm_apply_apply] at hj
  cases hj

/-- The two incident spine edges determine a spine vertex. -/
theorem fix_v (f : Space ≃ₜ Space) (n : ℤ) (h : f (e (n - 1)) = e (n - 1))
    (h' : f (e n) = e n) : f (v n) = v n := by
  obtain ⟨m, hm⟩ := image_v f n
  have hl := map_near f (show e (n - 1) ∈ near (v n) by simp [near])
  have hr := map_near f (show e n ∈ near (v n) by simp [near])
  simp only [hm, h, h'] at hl hr
  simp [near] at hl hr
  rw [hm, show m = n by omega]

/-- Fixing a spoke fixes its pendant vertex. -/
theorem fix_w (f : Space ≃ₜ Space) (n : ℤ) (k : ℕ) (h : f (s n k) = s n k) :
    f (w n k) = w n k := by
  have hs := map_near f (show s n k ∈ near (w n k) by simp [near])
  rw [h] at hs
  have hn : f (w n k) ≠ s n k := h ▸ f.injective.ne (show w n k ≠ s n k by simp)
  have hv := image_w_ne_v f n k
  generalize f (w n k) = z at hs hn hv ⊢
  cases z with
  | v m => exact (hv m rfl).elim
  | w m j => simpa [near, eq_comm] using hs
  | e m | s m j | tip => exact (hn (mem_singleton_iff.mp hs).symm).elim

private theorem fix_next (f : Space ≃ₜ Space) (n : ℤ) (h : f (v n) = v n)
    (h' : f (v (n + 1)) = v (n + 1)) : f (v (n + 1 + 1)) = v (n + 1 + 1) := by
  obtain ⟨m, hm⟩ := image_v f (n + 1 + 1)
  have hm₀ : m ≠ n := by
    rintro rfl
    have := f.injective (hm.trans h.symm)
    simp at this
    omega
  have hm₁ : m ≠ n + 1 := by
    intro he
    rw [he] at hm
    have := f.injective (hm.trans h'.symm)
    simp at this
  have hl := map_near f (show e (n + 1) ∈ near (v (n + 1)) by simp [near])
  have hr := map_near f (show e (n + 1) ∈ near (v (n + 1 + 1)) by simp [near])
  rw [h'] at hl
  rw [hm] at hr
  suffices m = n + 1 + 1 by rw [hm, this]
  generalize f (e (n + 1)) = z at hl hr
  cases z <;> simp [near] at hl hr <;> omega

private theorem fixed_ray (f : Space ≃ₜ Space) (n : ℤ) (h : f (e n) = e n)
    (h' : f (e (n + 1)) = e (n + 1)) (m : ℤ) (hm : n ≤ m) : f (v m) = v m := by
  have hv := fix_v f (n + 1) (by simpa using h) h'
  have hu : f (v n) = v n := by
    obtain ⟨j, hj⟩ := image_v f n
    have hj' : j ≠ n + 1 := by
      intro he
      rw [he] at hj
      have := f.injective (hj.trans hv.symm)
      simp at this
    have he := map_near f (show e n ∈ near (v n) by simp [near])
    rw [h, hj] at he
    simp [near] at he
    rw [hj, show j = n by omega]
  have hi (k : ℕ) : f (v (n + k)) = v (n + k) ∧
      f (v (n + k + 1)) = v (n + k + 1) := by
    induction k with
    | zero => simpa using And.intro hu hv
    | succ k ih =>
      rw [Int.natCast_succ, ← add_assoc]
      exact ⟨ih.2, fix_next f _ ih.1 ih.2⟩
  have he : n + ↑(m - n).toNat = m := by omega
  exact he ▸ (hi (m - n).toNat).1

private theorem tail_of_near {x y : Space} {n : ℤ} (hne : ∀ m, x ≠ v m)
    (hy : y ∈ near x) (ht : y ∈ tail n) : x ∈ tail n := by
  cases x with
  | v m => exact (hne m rfl).elim
  | w m k =>
    simp only [near, mem_insert_iff, mem_singleton_iff] at hy
    rcases hy with rfl | rfl <;> exact ht
  | e m | s m j | tip =>
    simp only [near, mem_singleton_iff] at hy
    exact hy ▸ ht

private theorem maps_tail (f : Space ≃ₜ Space) (n : ℤ) (h : f (e n) = e n)
    (h' : f (e (n + 1)) = e (n + 1)) : MapsTo f (tail n) (tail n) := by
  have hmap (m : ℤ) (hm : n ≤ m) {y : Space} (hy : y ∈ near (v m)) : f y ∈ tail n := by
    have hmem := map_near f hy
    rw [fixed_ray f n h h' m hm] at hmem
    exact near_sub (tail_open n) (show v m ∈ tail n from hm) hmem
  rintro (m | m | ⟨m, k⟩ | ⟨m, k⟩ | _) hm
  · exact hmap m hm (mem_near _)
  · exact hmap (m + 1) hm (by simp [near])
  · exact tail_of_near (image_w_ne_v f m k)
      (map_near f (show s m k ∈ near (w m k) by simp [near])) (hmap m hm (by simp [near]))
  · exact hmap m hm (by simp [near])
  · rw [fixed_tip f]
    exact tip_tail n

/-- Fixing the first two spine edges of a ray preserves the tail, including its incoming edge. -/
theorem stable_tail (f : Space ≃ₜ Space) (n : ℤ) (h : f (e n) = e n)
    (h' : f (e (n + 1)) = e (n + 1)) : f '' tail n = tail n := by
  refine Subset.antisymm (maps_tail f n h h').image_subset ?_
  intro x hx
  exact ⟨f.symm x, maps_tail f.symm n (f.symm_apply_eq.mpr h.symm)
    (f.symm_apply_eq.mpr h'.symm) hx, f.apply_symm_apply x⟩

end TopologyByExample.EndFan
