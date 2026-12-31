/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Collar

/-!
# Extending a boundary homotopy over one attached disk

Begin by compressing the disk relative to its centre and boundary, so
the collar maps to the boundary sphere. Then let the radius in that collar
measure time along the chosen boundary homotopy. Further deformations of
these paths may give their initial points positive depth in the disk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.DiskAttachment

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
  {m : ℕ} [NeZero m] (D : DiskAttachment m Y Z) (C : Collar)

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

/-- Map on the disk specified by a depth function and a family of paths. -/
def profile (a : S → I) (P : I × S → Z) (x : V) : Z :=
  if ‖x‖ ≤ C.start then D.disk (C.inner a x)
  else P (ramp C.start C.stop ‖x‖, direction x)

theorem profile_core (a : S → I) (P : I × S → Z) {x : V} (hx : ‖x‖ ≤ C.core) :
    D.profile C a P x = D.disk x := by
  rw [profile, ite_eq_left (hx.trans C.lt_start.le), C.inner_core a hx]

theorem profile_stop (a : S → I) (P : I × S → Z) {x : V} (hx : C.stop ≤ ‖x‖) :
    D.profile C a P x = P (1, direction x) := by
  rw [profile, ite_eq_right (C.lt_stop.trans_le hx).not_ge, ramp_one C.lt_stop hx]

theorem continuous_profile (a : C(I × S, I)) (P : C(I × I × S, Z))
    (hb : ∀ t s, P (t, 0, s) = D.disk ((1 - (a (t, s) : ℝ)) • s.val)) :
    Continuous fun p : I × V ↦ D.profile C (fun s ↦ a (p.1, s)) (fun w ↦ P (p.1, w)) p.2 := by
  unfold profile
  refine continuous_if_le continuous_snd.norm continuous_const
    (D.disk.continuous.comp (C.continuous_inner (fun t s ↦ a (t, s)) a.continuous)).continuousOn
    ?_ ?_
  · intro p hp
    have hx : p.2 ≠ 0 := norm_ne_zero_iff.mp (C.start_pos.trans_le hp).ne'
    have hd : ContinuousAt (fun w : I × V ↦ direction w.2) p :=
      (continuousAt_direction hx).comp continuousAt_snd
    exact (P.continuous.continuousAt.comp (continuousAt_fst.prodMk
      (((ramp C.start C.stop).continuous.comp continuous_snd.norm).continuousAt.prodMk hd))
      ).continuousWithinAt
  · intro p hp
    change ‖p.2‖ = C.start at hp
    rw [C.inner_start _ hp.ge, ramp_zero C.lt_stop hp.le]
    exact (hb p.1 (direction p.2)).symm

variable [CompactSpace Y] [T2Space Z]

/-- Vary the paths across the collar while holding a chosen set in the old
space and the entire central ball stationary. -/
theorem change_profile (f : C(Z, Z)) {K : Set Y} (F : C(I × Y, Z))
    (a : C(I × S, I)) (P : C(I × I × S, Z))
    (hb : ∀ t s, P (t, 0, s) = D.disk ((1 - (a (t, s) : ℝ)) • s.val))
    (he : ∀ t s, P (t, 1, s) = F (t, D.wall s))
    (hY : ∀ y, F (0, y) = f (D.incl y))
    (hD : ∀ x, ‖x‖ ≤ 1 →
      f (D.disk x) = D.profile C (fun s ↦ a (0, s)) (fun w ↦ P (0, w)) x)
    (hK : ∀ t y, y ∈ K → F (t, y) = f (D.incl y)) :
    ∃ g : C(Z, Z), f.HomotopicRel g (D.incl '' K ∪ D.disk '' closedBall 0 C.core) ∧
      (∀ y, g (D.incl y) = F (1, y)) ∧
      ∀ x, ‖x‖ ≤ 1 → g (D.disk x) = D.profile C (fun s ↦ a (1, s)) (fun w ↦ P (1, w)) x := by
  let G : C(I × V, Z) := ⟨_, D.continuous_profile C a P hb⟩
  refine D.deform f (closedBall_subset_closedBall C.core_lt.le) F G ?_ hY
    (fun x hx ↦ (hD x hx).symm) hK ?_
  · intro t s
    have hs := C.lt_one.le.trans_eq (mem_sphere_zero_iff_norm.mp s.property).symm
    change D.profile C (fun s ↦ a (t, s)) (fun w ↦ P (t, w)) s.val = _
    rw [D.profile_stop C _ _ hs, direction_unit, he]
  · intro t x hx
    have h := mem_closedBall_zero_iff.mp hx
    change D.profile C (fun s ↦ a (t, s)) (fun w ↦ P (t, w)) x = _
    rw [hD _ (h.trans C.core_lt.le), D.profile_core C _ _ h, D.profile_core C _ _ h]

/-- Extend the homotopy on the old space over a disk, using the given
boundary paths in the annular collar. -/
theorem start_profile (F : C(I × Y, Z)) {K : Set Y}
    (h₀ : ∀ y, F (0, y) = D.incl y) (hK : ∀ t y, y ∈ K → F (t, y) = D.incl y) :
    ∃ g : C(Z, Z),
      (ContinuousMap.id Z).HomotopicRel g (D.incl '' K ∪ D.disk '' closedBall 0 C.core) ∧
      (∀ y, g (D.incl y) = F (1, y)) ∧
      ∀ x, ‖x‖ ≤ 1 → g (D.disk x) =
        D.profile C (fun _ ↦ 0) (fun w ↦ F (w.1, D.wall w.2)) x := by
  let A : C(I × V, V) :=
    ⟨_, C.continuous_inner (fun (_ : I) (_ : S) ↦ 0) continuous_const⟩
  let G : C(I × V, Z) := ⟨fun p ↦ D.disk (p.2 + (p.1 : ℝ) • (A p - p.2)), by fun_prop⟩
  have hunit (t : I) (s : S) : A (t, s.val) = s.val := by
    have hs := C.start_lt.le.trans_eq (mem_sphere_zero_iff_norm.mp s.property).symm
    change C.inner (fun _ ↦ 0) s.val = _
    rw [C.inner_start _ hs, direction_unit]
    exact (congrArg (· • s.val) (sub_zero (1 : ℝ))).trans (one_smul _ _)
  have hb (t : I) (s : S) : G (t, s.val) = (D.incl.comp .snd) (t, D.wall s) := by
    change D.disk (s.val + (t : ℝ) • (A (t, s.val) - s.val)) = D.incl (D.wall s)
    rw [hunit, sub_self, smul_zero, add_zero, D.seam]
  have hd (x : V) (_ : ‖x‖ ≤ 1) : G (0, x) = D.disk x := by
    change D.disk (x + (0 : ℝ) • _) = _
    rw [zero_smul, add_zero]
  have hP (t : I) (x : V) (hx : x ∈ closedBall 0 C.core) : G (t, x) = D.disk x := by
    change D.disk (x + (t : ℝ) • (C.inner (fun _ ↦ 0) x - x)) = _
    rw [C.inner_core _ (mem_closedBall_zero_iff.mp hx), sub_self, smul_zero, add_zero]
  obtain ⟨p, hp, hpi, hpd⟩ := D.deform (.id Z) (K := K)
    (closedBall_subset_closedBall C.core_lt.le) (D.incl.comp .snd) G hb
    (fun _ ↦ rfl) hd (fun _ _ _ ↦ rfl) hP
  let P : C(I × I × S, Z) := ⟨fun w ↦ F (w.1 * w.2.1, D.wall w.2.2), by fun_prop⟩
  let a := ContinuousMap.const (I × S) (0 : I)
  have hi (t : I) (s : S) : P (t, 0, s) = D.disk ((1 - (a (t, s) : ℝ)) • s.val) := by
    change F (t * 0, D.wall s) = D.disk ((1 - (0 : ℝ)) • s.val)
    rw [mul_zero, h₀, sub_zero, one_smul, D.seam]
  have he (t : I) (s : S) : P (t, 1, s) = F (t, D.wall s) := by
    change F (t * 1, _) = _
    rw [mul_one]
  have hy (y : Y) : F (0, y) = p (D.incl y) := (h₀ y).trans (hpi y).symm
  have hx (x : V) (hx : ‖x‖ ≤ 1) :
      p (D.disk x) = D.profile C (fun s ↦ a (0, s)) (fun w ↦ P (0, w)) x := by
    rw [hpd x hx]
    change D.disk (x + (1 : ℝ) • (C.inner (fun _ ↦ 0) x - x)) = _
    rw [one_smul, add_sub_cancel, profile]
    split
    · rfl
    · rename_i h
      rw [C.inner_start _ (not_le.mp h).le]
      change D.disk ((1 - (0 : ℝ)) • (direction x).val) =
        F (0 * ramp _ _ _, D.wall (direction x))
      rw [sub_zero, one_smul, D.seam, zero_mul, h₀]
  obtain ⟨g, hg, hgi, hgd⟩ := D.change_profile C p F a P hi he hy hx
    (fun t y hy ↦ (hK t y hy).trans (hpi y).symm)
  refine ⟨g, hp.trans hg, hgi, fun x hx ↦ (hgd x hx).trans ?_⟩
  have hP' : (fun w ↦ P (1, w)) = fun w ↦ F (w.1, D.wall w.2) := by
    funext w
    change F (1 * w.1, _) = _
    rw [one_mul]
  rw [hP']
  rfl

end TopologyByExample.FixedPointIndex.DiskAttachment
