/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.PairedLabels
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.CoordinateFamilies
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.MatchDimension
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.Realized

/-!
# Applying the coordinate matching on the original spaces

Restrict the homeomorphism to the two countable test families. At actual points its continuity
gives finite cylinders for both the original map and the rescaled inverse. Matched coordinates
then cover the image of the original output space inside its compact model.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.CoordinateDim0015
open Solutions.CompactLabels0015 Solutions.OriginalCoord0015
namespace TopologyByExample.OpenProblems.Solutions.NoncompactTransfer0015
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem ev (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

/-- The restricted homeomorphism and its rescaled inverse give paired labels on
realized sites. The inverse reading is evaluated at the original input point. -/
theorem actual_matching_frames {A : Set (CpSpace X)} {B : Set (CpSpace Y)}
    {C : Set (CpSpace (StoneCech X))} {D : Set (CpSpace (StoneCech Y))}
    (ac : Compatible A C) (bd : Compatible B D)
    (e : CpSpace X ≃ₜ CpSpace Y) (he : e '' A = B)
    {J M : Type}
    (P : Frame A (realized C) (Image C) J) (Q : Frame B (realized D) (Image D) M)
    (pv : P.p = fun f ↦ reading C f.val) (qv : Q.p = fun f ↦ reading D f.val) :
    ∃ (H : A → B) (F : ℕ → B → A),
      (∀ (k : ℕ) (b : B) (x : X), P.p (F k b) (point C x) =
        ((k : ℝ) + 2) * ((e.symm b.val).val x - (e.symm (cpConst 0)).val x)) ∧
      ∀ y : realized D, ∃ c x, (Q.ι y, P.ι x) ∈ paired P Q H F c := by
  classical
  let H (a : A) : B := ⟨_, he ▸ mem_image_of_mem e a.prop⟩
  have inv (b : B) : e.symm b.val ∈ A := by
    obtain ⟨a, ha, hb⟩ := (he.symm ▸ b.prop : b.val ∈ e '' A)
    rwa [← hb, e.symm_apply_apply]
  let G (b : B) : A := ⟨_, inv b⟩
  have sec : RightInverse G H := fun b ↦ Subtype.ext (e.apply_symm_apply b.val)
  let z : B := ⟨cpConst 0, by simpa using bd.base.const 0⟩
  let two : B := ⟨cpConst 2, by simpa using bd.base.const 2⟩
  let m (k : ℕ) : CpSpace X := cpConst ((k : ℝ) + 2)
  have mA (k : ℕ) : m k ∈ A := by simpa [m] using ac.base.const ((k : ℚ) + 2)
  let base := cpNeg (G z).val
  let F (k : ℕ) (b : B) : A := ⟨cpMul (m k) (cpAdd (G b).val base),
    ac.base.mul _ (mA k) _ (ac.base.add _ (G b).prop _ (ac.base.neg _ (G z).prop))⟩
  have pAt (a : A) (x : X) : P.p a (point C x) = a.val.val x := by
    rw [pv]; exact reading_point C _ (ac.lift_mem _ a.prop) x
  have qAt (b : B) (y : Y) : Q.p b (point D y) = b.val.val y := by
    rw [qv]; exact reading_point D _ (bd.lift_mem _ b.prop) y
  have zero (x : realized D) : Q.p z x = 0 := by
    obtain ⟨y, rfl⟩ := point_rep D x; rw [qAt]; rfl
  have scale (k : ℕ) (b : B) (x : realized C) : P.p (F k b) x =
      ((k : ℝ) + 2) * (P.p (G b) x - P.p (G z) x) := by
    obtain ⟨t, rfl⟩ := point_rep C x
    simp only [pAt, sub_eq_add_neg]; rfl
  have th (x : realized D) : Tubes P.p (fun f ↦ Q.p (H f) x) := by
    obtain ⟨y, rfl⟩ := point_rep D x
    simp only [qAt, pv]
    exact tubes_realized A C ac.lift_mem (fun f ↦ (e f).val y) ((ev y).comp e.continuous)
  have tf (k : ℕ) (x : realized C) : Tubes Q.p (fun b ↦ P.p (F k b) x) := by
    obtain ⟨t, rfl⟩ := point_rep C x
    simp only [scale, pAt, qv]
    exact tubes_realized B D bd.lift_mem
      (fun f ↦ ((k : ℝ) + 2) * ((e.symm f).val t - (G z).val.val t))
      (continuous_const.mul (((ev t).comp e.symm.continuous).sub continuous_const))
  have bump (x : realized D) (T : Finset (realized D)) (miss : x ∉ T) :
      ∃ b : B, Q.p b x = 2 ∧ ∀ t ∈ T, Q.p b t = 0 := by
    obtain ⟨b, hx, hT⟩ := Q.edit two z x T
    refine ⟨b, ?_, fun t ht ↦ (hT t ht (fun h ↦ miss (h ▸ ht))).trans (zero t)⟩
    obtain ⟨y, rfl⟩ := point_rep D x
    rw [hx, qAt]; rfl
  refine ⟨H, F, ?_, matching_point P Q H G sec z zero F scale th tf bump⟩
  intro k b x
  rw [scale, pAt, pAt]

/-- Realize the paired label theorem for compatible coordinate families. -/
theorem from_frames {A : Set (CpSpace X)} {B : Set (CpSpace Y)}
    {C : Set (CpSpace (StoneCech X))} {D : Set (CpSpace (StoneCech Y))}
    (ca : A.Countable) (cb : B.Countable) (ac : Compatible A C) (bd : Compatible B D)
    (e : CpSpace X ≃ₜ CpSpace Y) (he : e '' A = B)
    {J M : Type}
    (P : Frame A (realized C) (Image C) J) (Q : Frame B (realized D) (Image D) M)
    (pv : P.p = fun f ↦ reading C f.val) (qv : Q.p = fun f ↦ reading D f.val)
    (qi : Q.ι = Subtype.val) :
    ∃ R : ℕ → Set (Image D × Image C), (∀ j, IsClosed (R j)) ∧
      (∀ j l x y, (l, x) ∈ R j → (l, y) ∈ R j → x = y) ∧
      (∀ j x s t, (s, x) ∈ R j → (t, x) ∈ R j → s = t) ∧
      (∀ y : Y, ∃ j x, (project D (stoneCechUnit y), x) ∈ R j) := by
  classical
  obtain ⟨H, F, _, hits⟩ := actual_matching_frames ac bd e he P Q pv qv
  obtain ⟨R, cl, one, rev, cov⟩ := matching_of_points P Q H F hits
  have : Countable A := ca.to_subtype
  have : Countable B := cb.to_subtype
  have : Nonempty B := ⟨⟨cpConst 0, by simpa using bd.base.const 0⟩⟩
  have : Nonempty A := ⟨⟨cpConst 0, by simpa using ac.base.const 0⟩⟩
  obtain ⟨f, sur⟩ := exists_surjective_nat (LCode A × ℕ × LCode B)
  refine ⟨R ∘ f, fun j ↦ cl (f j), fun j ↦ one (f j), fun j ↦ rev (f j), fun y ↦ ?_⟩
  obtain ⟨j, x, hx⟩ := cov (point D y)
  obtain ⟨i, rfl⟩ := sur j
  rw [qi] at hx
  exact ⟨i, x, hx⟩

end TopologyByExample.OpenProblems.Solutions.NoncompactTransfer0015
