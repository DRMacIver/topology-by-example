/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreSymmetry.Charts
public import TopologyByExample.Theorems.CoreSymmetry.Chains
public import Mathlib.Topology.DenseEmbedding

/-!
# Every homeomorphism is determined by one base point

Specialization identifies the initial point of each labelled chain and
its remaining length. The two base predecessors at the second point
force equivariance under the right translations used as labels.
With dense labels the action on the base must be a left translation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.CoreSymmetry

namespace Space

variable {G : Type*} [Group G] [TopologicalSpace G] [ContinuousMul G] [T2Space G]
  {w : ℕ → G} (h : Space w ≃ₜ Space w)

/-- Action of a homeomorphism on the base level. -/
def onBase (x : G) := coord (h (base x))

theorem map_base (x : G) : h (base x) = base (onBase h x) := by
  have hm := (minimal_base x).image h
  unfold onBase
  cases he : h (base x) with
  | base => rfl
  | arm y k i =>
    rw [he] at hm
    exact (not_minimal y k i hm).elim

theorem onBase_injective : Injective (onBase h) := by
  intro x y he
  have : h (base x) = h (base y) := by rw [map_base, map_base, he]
  exact base.inj (h.injective this)

theorem onBase_continuous : Continuous (onBase h) := by
  apply (embedding w none).isInducing.continuous_iff.mpr
  have he : chart w none ∘ onBase h = h ∘ chart w none :=
    funext fun x ↦ (map_base h x).symm
  rw [he]
  exact h.continuous.comp (continuous_chart _ _)

private theorem image_arm (x : G) (k : ℕ) (i : Fin (k + 2)) :
    ∃ y l j, h (arm x k i) = arm y l j := by
  cases he : h (arm x k i) with
  | arm y l j => exact ⟨y, l, j, rfl⟩
  | base y => exact (not_base_image h x k i (he.symm ▸ minimal_base y)).elim

private theorem start_pred {p : Space w} {x : G} {k : ℕ}
    (hn : ¬Minimal p) (hp : p ⤳ arm x k 0) : p = arm x k 0 := by
  cases p with
  | base => exact (hn (minimal_base _)).elim
  | arm y l j =>
    obtain ⟨rfl, rfl, hj⟩ := spec.mp hp
    rw [show j = 0 from Fin.ext (Nat.eq_zero_of_le_zero hj)]

private theorem lengths {x y : G} {k l : ℕ} {i : Fin (k + 2)} {j : Fin (l + 2)}
    (he : h (arm x k i) = arm y l j) : k + j.val = l + i.val := by
  have ht (n : ℕ) := rise_iff h (arm x k i) n
  simp only [he, rise_arm] at ht
  have := ht (l + 1 - j.val)
  have := ht (k + 1 - i.val)
  omega

theorem map_start (x : G) (k : ℕ) :
    h (arm x k 0) = arm (onBase h x) k 0 := by
  obtain ⟨y, l, j, he⟩ := image_arm h x k 0
  have hs : arm y l 0 ⤳ h (arm x k 0) := by
    rw [he]
    exact spec.mpr ⟨rfl, rfl, Nat.zero_le _⟩
  have hp := hs.map h.symm.continuous
  rw [h.symm_apply_apply] at hp
  have hi := congrArg h (start_pred (not_base_image h.symm y l 0) hp)
  rw [h.apply_symm_apply] at hi
  have hk : k = l := by simpa using lengths h hi.symm
  subst l
  have hx : base (w := w) x ⤳ arm x k 0 := spec.mpr (Or.inl rfl)
  have hy := hx.map h.continuous
  rw [map_base, ← hi, spec] at hy
  have : onBase h x = y := by simpa [Below] using hy
  rw [this, hi]

theorem map_arm (x : G) (k : ℕ) (i : Fin (k + 2)) :
    h (arm x k i) = arm (onBase h x) k i := by
  obtain ⟨y, l, j, he⟩ := image_arm h x k i
  have hs : arm (w := w) x k 0 ⤳ arm x k i := spec.mpr ⟨rfl, rfl, Nat.zero_le _⟩
  have hu := hs.map h.continuous
  rw [map_start, he, spec] at hu
  obtain ⟨hx, rfl, -⟩ := hu
  have hij : j = i := Fin.ext (Nat.add_left_cancel (lengths h he))
  rw [he, hx, hij]

theorem onBase_mul (x : G) (k : ℕ) : onBase h (x * w k) = onBase h x * w k := by
  have hs : base (w := w) (x * w k) ⤳ arm x k 1 := spec.mpr (Or.inr ⟨by simp, rfl⟩)
  have hu := hs.map h.continuous
  rw [map_base, map_arm, spec] at hu
  rcases hu with he | ⟨_, he⟩
  · have hw : w k = 1 := mul_left_cancel ((onBase_injective h he).trans (mul_one x).symm)
    simp [hw]
  exact he

theorem onBase_eq (hw : DenseRange w) : onBase h = fun x ↦ onBase h 1 * x := by
  refine hw.equalizer (onBase_continuous h) (continuous_const.mul continuous_id) ?_
  exact funext fun k ↦ by simpa using onBase_mul h 1 k

end Space

end TopologyByExample.CoreSymmetry
