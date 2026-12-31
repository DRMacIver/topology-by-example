/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Inward
public import TopologyByExample.Theorems.CWFixedPoints.Attachment.CollarExtension

/-!
# Deforming the map of an attached cell

Extend the original trajectories followed by activation, then align the
trajectories with the lifts and introduce the inward depth. Throughout,
the retained fixed set and a central ball are stationary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.DiskAttachment.Lifts

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Y]
  {m : ℕ} {D : DiskAttachment m Y Z} {f : C(Y, Y)} {R : Set Y}
  (L : D.Lifts f R) (H : (ContinuousMap.id Y).HomotopyRel f {y | f y = y})

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

/-- The given deformation followed by movement into the new open cell. -/
def travel : C(I × Y, Z) :=
  ⟨splice (fun p ↦ D.incl (H (delay p.1, p.2))) L.push,
    continuous_splice (D.incl.continuous.comp (H.continuous.comp
      ((delay.continuous.comp continuous_fst).prodMk continuous_snd))) L.push.continuous
      (fun y ↦ by rw [delay_one, H.apply_one, L.push_zero])⟩

theorem travel_zero (y : Y) : L.travel H (0, y) = D.incl y := by
  refine (splice_zero (fun p ↦ D.incl (H (delay p.1, p.2))) L.push y).trans ?_
  rw [delay_zero, H.apply_zero]
  rfl

theorem travel_one (y : Y) : L.travel H (1, y) = L.push (1, y) :=
  splice_one (fun p ↦ D.incl (H (delay p.1, p.2))) L.push y

theorem travel_fixed (hR : ∀ y ∈ R, f y = y) (u : I) (y : Y) (hy : y ∈ R) :
    L.travel H (u, y) = D.incl y := by
  change splice (fun p ↦ D.incl (H (delay p.1, p.2))) L.push (u, y) = _
  unfold splice
  split
  · exact congrArg D.incl (H.eq_fst _ (hR y hy))
  · rw [L.push_off _ (L.off y hy).self_of_nhds, hR y hy]

namespace Alignment

variable {L H} [NeZero m] (A : L.Alignment H)

/-- Vary the paths in the old space before activation. -/
def before : C(I × I × S, Z) :=
  ⟨_, continuous_splice_family
    (A := fun p : I × I × S ↦ D.incl (A.paths p))
    (B := fun p ↦ L.push (p.2.1, D.wall p.2.2))
    (D.incl.continuous.comp A.paths.continuous) (by fun_prop)
    (fun u s ↦ by rw [A.right, L.push_zero])⟩

theorem before_start (u : I) (s : S) : A.before (u, 0, s) = D.disk s.val := by
  refine (splice_zero (fun p ↦ D.incl (A.paths (u, p)))
    (fun p ↦ L.push (p.1, D.wall p.2)) s).trans ?_
  rw [A.left, D.seam]

theorem before_end (u : I) (s : S) : A.before (u, 1, s) = L.push (1, D.wall s) :=
  splice_one (fun p ↦ D.incl (A.paths (u, p))) (fun p ↦ L.push (p.1, D.wall p.2)) s

theorem before_zero (t : I) (s : S) : A.before (0, t, s) = L.travel H (t, D.wall s) := by
  change splice (fun p ↦ D.incl (A.paths (0, p))) (fun p ↦ L.push (p.1, D.wall p.2)) (t, s) =
    splice (fun p ↦ D.incl (H (delay p.1, p.2))) L.push (t, D.wall s)
  unfold splice
  split
  · exact congrArg D.incl (A.initial (firstTime t) s)
  rfl

theorem before_one (t : I) (s : S) : A.before (1, t, s) = A.inward (0, t, s) := by
  change splice (fun p ↦ D.incl (A.paths (1, p))) (fun p ↦ L.push (p.1, D.wall p.2)) (t, s) =
    splice (fun p ↦ A.pull (0, p)) (fun p ↦ A.advance (0, p)) (t, s)
  unfold splice
  split
  · exact (A.pull_off (A.depth_zero s) _).symm
  exact (A.advance_off (A.depth_zero s) _).symm

variable [CompactSpace Y] [T2Space Z]

/-- The extended deformation with the final prescribed collar profile. -/
theorem extend (C : Collar) (hR : ∀ y ∈ R, f y = y) :
    ∃ g : C(Z, Z),
      (ContinuousMap.id Z).HomotopicRel g (D.incl '' R ∪ D.disk '' closedBall 0 C.core) ∧
      (∀ y, g (D.incl y) = L.push (1, y)) ∧
      ∀ x, ‖x‖ ≤ 1 → g (D.disk x) =
        D.profile C A.amount (fun p ↦ A.inward (1, p)) x := by
  obtain ⟨g, hg, hgi, hgd⟩ := D.start_profile C (L.travel H)
    (L.travel_zero H) (L.travel_fixed H hR)
  let F : C(I × Y, Z) := ⟨fun p ↦ L.push (1, p.2), by fun_prop⟩
  have hf (u : I) (y : Y) : F (u, y) = g (D.incl y) :=
    (L.travel_one H y).symm.trans (hgi y).symm
  let a := ContinuousMap.const (I × S) (0 : I)
  have hb (u : I) (s : S) : A.before (u, 0, s) =
      D.disk ((1 - (a (u, s) : ℝ)) • s.val) := by
    change _ = D.disk ((1 - (0 : ℝ)) • s.val)
    rw [sub_zero, one_smul, A.before_start]
  have h₀ : (fun p : I × S ↦ A.before (0, p)) =
      fun p ↦ L.travel H (p.1, D.wall p.2) := funext fun p ↦ A.before_zero p.1 p.2
  obtain ⟨g', hg', hgi', hgd'⟩ := D.change_profile C g (K := R) F a A.before hb
    A.before_end (hf 0) (fun x hx ↦ by rw [h₀]; exact hgd x hx)
    (fun t y _ ↦ hf t y)
  have h₁ : (fun p : I × S ↦ A.before (1, p)) =
      fun p ↦ A.inward (0, p) := funext fun p ↦ A.before_one p.1 p.2
  have h₂ : (fun s ↦ A.depth (0, s)) = fun _ ↦ (0 : I) := funext A.depth_zero
  obtain ⟨g'', hg'', hgi'', hgd''⟩ := D.change_profile C g' (K := R) F A.depth A.inward
    A.inward_start A.inward_end (fun y ↦ (hgi' y).symm)
    (fun x hx ↦ by rw [h₂, ← h₁]; exact hgd' x hx)
    (fun _ y _ ↦ (hgi' y).symm)
  have h₃ : (fun s ↦ A.depth (1, s)) = A.amount := funext A.depth_one
  exact ⟨g'', (hg.trans hg').trans hg'', hgi'', fun x hx ↦ by rw [hgd'' x hx, h₃]⟩

end Alignment

end TopologyByExample.FixedPointIndex.DiskAttachment.Lifts
