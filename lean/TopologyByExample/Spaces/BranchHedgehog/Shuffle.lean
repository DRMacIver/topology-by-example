/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.ArmCharts
public import TopologyByExample.Spaces.BranchHedgehog.Dilation

/-!
# A finite change of arms

Exchange two arms and apply a chosen endpoint-preserving
homeomorphism to the height on one of them. The same formula
also works with a single arm. A closed cover suffices for
continuity, since only these arms change.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem continuous_change {f : Space → Space} (v w : Word)
    (ha : ∀ u, Continuous (f ∘ arm u))
    (he : ∀ x, coord v x = 0 → coord w x = 0 → f x = x) : Continuous f := by
  have hc (u) : IsClosed (range (arm u)) := (isCompact_range (continuous_arm _)).isClosed
  have ho (u) : ContinuousOn f (range (arm u)) := by
    apply ((ha u).comp (continuous_height u)).continuousOn.congr
    rintro _ ⟨t, rfl⟩
    simp
  let D := (sector v ∪ sector w)ᶜ
  have hd : IsClosed D := ((open_sector _).union (open_sector _)).isClosed_compl
  have he' : (range (arm v) ∪ range (arm w)) ∪ D = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ sector v ∪ sector w
    · exact .inl (union_subset_union (sector_in_arm v) (sector_in_arm w) hx)
    exact .inr hx
  rw [← continuousOn_univ, ← he', continuousOn_union_iff_of_isClosed ((hc v).union (hc w)) hd,
    continuousOn_union_iff_of_isClosed (hc v) (hc w)]
  exact ⟨⟨ho v, ho w⟩, continuous_id.continuousOn.congr fun x hx ↦
    he x (not_ne_iff.mp fun h ↦ hx (.inl h)) (not_ne_iff.mp fun h ↦ hx (.inr h))⟩

/-- Exchange the arms `v` and `w`, applying `e` to the heights on arm `v` only. -/
def changeArms (v w : Word) (e : I ≃ₜ I) (x : Space) : Space :=
  arm (Equiv.swap v w (label x))
    (if label x = v then e (height v x) else height (label x) x)

variable {e : I ≃ₜ I} (he : e 0 = 0) (v w : Word)

include he

theorem change_arm (u : Word) (t : I) :
    changeArms v w e (arm u t) =
      arm (Equiv.swap v w u) (if u = v then e t else t) := by
  by_cases ht : t = 0
  · subst t
    have h (k) : height k root = 0 := Subtype.ext (coord_root _)
    simp [changeArms, h, he]
  have hu : label (arm u t) = u := by
    have h := congrArg (coord u) (representation (arm u t))
    by_contra hh
    simp [Ne.symm hh, unitInterval.coe_ne_zero.mpr ht |>.symm] at h
  by_cases h : u = v
  · subst u
    simp [changeArms, hu]
  simp [changeArms, hu, h]

theorem continuous_changeArms : Continuous (changeArms v w e) := by
  apply continuous_change v w
  · intro u
    by_cases h : u = v
    · exact ((continuous_arm (Equiv.swap v w u)).comp e.continuous).congr
        (fun t ↦ by simp only [comp_apply, change_arm he, ite_eq_left h])
    exact (continuous_arm (Equiv.swap v w u)).congr
      (fun t ↦ by simp only [comp_apply, change_arm he, ite_eq_right h])
  intro x hx hy
  obtain ⟨u, t, rfl⟩ := exists_arm x
  rw [change_arm he]
  by_cases ht : t = 0
  · simp [ht, he]
  have hv : u ≠ v := fun h ↦ ht (Subtype.ext (by simpa [h] using hx))
  have hw : u ≠ w := fun h ↦ ht (Subtype.ext (by simpa [h] using hy))
  rw [ite_eq_right hv, Equiv.swap_apply_of_ne_of_ne hv hw]

theorem change_inverse :
    LeftInverse (changeArms w v e.symm) (changeArms v w e) := by
  intro x
  obtain ⟨u, t, rfl⟩ := exists_arm x
  rw [change_arm he, change_arm (e.symm_apply_eq.mpr he.symm), Equiv.swap_comm w v,
    Equiv.swap_apply_self]
  have ht : Equiv.swap v w u = w ↔ u = v := by
    exact ((Equiv.swap v w).eq_symm_apply).symm.trans (by simp)
  simp only [ht]
  split <;> simp

/-- Send arm v to arm w via e, move arm w back unchanged if distinct,
and leave all other points alone. -/
def shuffle (he : e 0 = 0) (v w : Word) : Space ≃ₜ Space :=
  ⟨⟨changeArms v w e, changeArms w v e.symm, change_inverse he v w,
     change_inverse (e.symm_apply_eq.mpr he.symm) w v⟩,
    continuous_changeArms he v w, continuous_changeArms (e.symm_apply_eq.mpr he.symm) w v⟩

theorem shuffle_arm (u : Word) (t : I) :
    shuffle he v w (arm u t) =
      arm (Equiv.swap v w u) (if u = v then e t else t) :=
  change_arm he v w u t

theorem shuffle_source (t : I) :
    shuffle he v w (arm v t) = arm w (e t) := by
  simp [shuffle_arm]

end TopologyByExample.BranchHedgehog
