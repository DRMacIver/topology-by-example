/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTelescope.Push

/-!
# Finite stages of the telescope

Every compact set lies in a finite stage. The composite push onto the
last sphere is a homotopy equivalence, and its restriction to every earlier
sphere is the corresponding iterate of the attaching map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.DyadicTelescope

/-- The part up to and including the sphere at level `n`. -/
def stage (n : ℕ) : Set Space := {x | height x ≤ n}

theorem bounded (K : Set Space) (h : IsCompact K) : ∃ n, K ⊆ stage n := by
  obtain ⟨b, hb⟩ := (h.image height.continuous).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt b
  exact ⟨n, fun x hx ↦ (hb (mem_image_of_mem height hx)).trans hn.le⟩

theorem stage_mono {m n : ℕ} (h : m ≤ n) : stage m ⊆ stage n :=
  fun x hx ↦ le_trans (show height x ≤ m from hx) (Nat.cast_le.mpr h)

theorem stage_mem {n : ℕ} {x : Space} (h : height x < n) : stage n ∈ 𝓝 x :=
  Filter.mem_of_superset ((isOpen_lt height.continuous continuous_const).mem_nhds h)
    fun _ ha ↦ le_of_lt ha

/-- The sphere as a subset of the finite stage ending at it. -/
def top (n : ℕ) : C(S, stage n) :=
  ⟨fun x ↦ ⟨level n x, (height_level n x).le⟩, (level n).continuous.subtype_mk _⟩

theorem reaches (n : ℕ) (x : stage n) :
    ∃ y, level n y = push n 0 x.val := by
  rcases x with ⟨x, hx⟩
  obtain ⟨⟨m, s, x⟩, rfl⟩ := surjective_proj x
  change (m : ℝ) + s.val ≤ n at hx
  change ∃ y, level n y = push n 0 (pt m s x)
  rw [push_pt]
  by_cases h : m < n
  · rw [ite_eq_left h]
    exact ⟨_, rfl⟩
  have h' : (n : ℝ) ≤ m := Nat.cast_le.mpr (le_of_not_gt h)
  have hs : s = 0 := Subtype.ext (show s.val = 0 by linarith [s.property.1])
  have he : m = n := by exact_mod_cast (show (m : ℝ) = n by linarith [s.property.1])
  subst s
  subst n
  exact ⟨x, by simp [level]⟩

theorem level_coord (n : ℕ) (x : S) : (level n x).val.2.1 = x.val := by
  simp [level, pt, proj, code]

/-- The retraction to the last sphere. -/
def retract (n : ℕ) : C(stage n, S) where
  toFun x := (reaches n x).choose
  continuous_toFun := by
    apply continuous_induced_rng.mpr
    have h : (fun x : stage n ↦ ((reaches n x).choose).val) =
        fun x ↦ (push n 0 x.val).val.2.1 := by
      funext x
      exact (level_coord n _).symm.trans
        (congrArg (fun p : Space ↦ p.val.2.1) (reaches n x).choose_spec)
    change Continuous (fun x : stage n ↦ ((reaches n x).choose).val)
    rw [h]
    exact (continuous_subtypeVal.comp
      ((continuous_push n).comp (continuous_const.prodMk continuous_subtypeVal))).snd.fst

theorem retract_eq (n : ℕ) (x : stage n) : level n (retract n x) = push n 0 x.val :=
  (reaches n x).choose_spec

theorem retract_level {m n : ℕ} (h : m ≤ n) (x : S) (hx : level m x ∈ stage n) :
    retract n ⟨level m x, hx⟩ = step^[n - m] x := by
  apply Subtype.ext
  rw [← level_coord n, retract_eq, push_level h, level_coord]

private theorem stays {k n : ℕ} {t : I} (h : (k : ℝ) + t ≤ n) (x : stage n) :
    push k t x.val ∈ stage n := by
  rcases x with ⟨x, hx⟩
  obtain ⟨⟨m, s, x⟩, rfl⟩ := surjective_proj x
  change push k t (pt m s x) ∈ _
  rw [push_pt]
  split
  · exact h
  split
  · next he =>
      subst m
      rcases le_total t s with hts | hst
      · rw [max_eq_right hts]
        exact hx
      · rw [max_eq_left hst]
        exact h
  · exact hx

private def advance (n k : ℕ) (h : k ≤ n) : C(stage n, stage n) where
  toFun x := ⟨push k 0 x.val, stays (by simpa using (Nat.cast_le (α := ℝ)).mpr h) x⟩
  continuous_toFun := ((continuous_push k).comp
    (continuous_const.prodMk continuous_subtypeVal)).subtype_mk _

private theorem slide (n k : ℕ) (h : k ≤ n) :
    (ContinuousMap.id (stage n)).Homotopic (advance n k h) := by
  induction k with
  | zero =>
    have he : advance n 0 h = ContinuousMap.id _ :=
      ContinuousMap.ext fun x ↦ Subtype.ext (start x.val)
    rw [he]
  | succ k ih =>
    refine (ih (by omega)).trans ⟨{
      toFun z := ⟨push k z.1 z.2.val, stays ?_ z.2⟩
      continuous_toFun := ((continuous_push k).comp
        (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
      map_zero_left := fun _ ↦ rfl
      map_one_left := fun x ↦ Subtype.ext (finish k x.val)
    }⟩
    have hk : (k : ℝ) + 1 ≤ n := by exact_mod_cast h
    exact le_trans (add_le_add_right z.1.property.2 _) hk

/-- The stage retracts by homotopy to its final sphere. -/
def equiv (n : ℕ) : ContinuousMap.HomotopyEquiv (stage n) S where
  toFun := retract n
  invFun := top n
  left_inv := by
    have he : (top n).comp (retract n) = advance n n le_rfl :=
      ContinuousMap.ext fun x ↦ Subtype.ext (retract_eq n x)
    rw [he]
    exact (slide n n le_rfl).symm
  right_inv := by
    have he : (retract n).comp (top n) = ContinuousMap.id S :=
      ContinuousMap.ext fun x ↦ by
        have hx : level n x ∈ stage n := (height_level n x).le
        change retract n ⟨level n x, hx⟩ = x
        rw [retract_level (m := n) (n := n) le_rfl, Nat.sub_self, iterate_zero_apply]
    rw [he]

theorem stage_simple (n : ℕ) : SimplyConnectedSpace (stage n) :=
  (equiv n).simplyConnectedSpace_iff.mpr (CWManifolds.euclSphere_simplyConnected 3)

end TopologyByExample.DyadicTelescope
