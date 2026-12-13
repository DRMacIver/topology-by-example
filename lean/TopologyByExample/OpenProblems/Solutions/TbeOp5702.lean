/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import all TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

/-!
# TBE-OP-5702: the rational affine plane co-line space has a homeomorphism of infinite order

We disprove `FrontierMined.PartialMatchRationalAffinePlaneCoLineSpaceHasTorsionHomeomorphismGroup`.
The space is `ℚ × ℚ` with the complements of affine lines as a subbasis. The translation by
`(1, 0)` maps lines to lines, so it and its inverse are continuous; its `n`-th iterate is the
translation by `(n, 0)`, which moves every point when `n > 0`. So the homeomorphism group is not
torsion. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5702

open TopologyByExample TopologyByExample.OpenProblems Set TopologicalSpace
open TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

/-- Translation by `v` is continuous for the co-line topology on `Space`. -/
private theorem continuous_translate (v : ℚ × ℚ) :
    Continuous fun x : Space ↦ (⟨x.val + v⟩ : Space) := by
  refine continuous_induced_rng.2 ?_
  change @Continuous Space Plane _ planeTopology fun x : Space ↦ x.val + v
  refine continuous_generateFrom_iff.2 fun U hU ↦ ?_
  obtain ⟨a, b, hab⟩ := hU
  have hpre : (fun y : Plane ↦ y + v) ⁻¹' U = (spanLine (a - v) (b - v))ᶜ := by
    have hU' : U = (spanLine a b)ᶜ := by rw [← hab, compl_compl]
    rw [hU', preimage_compl]
    congr 1
    let e : Plane ≃ᵃ[ℚ] Plane := AffineEquiv.constVAdd ℚ Plane v
    have he : (fun y : Plane ↦ y + v) = e := by
      funext y
      simp [e, add_comm]
    rw [he]
    change ((line[ℚ, a, b]).comap (e : Plane →ᵃ[ℚ] Plane) : Set Plane) = _
    rw [AffineSubspace.comap_span]
    simp only [spanLine, ← e.image_symm]
    congr 2
    simp [e, Set.image_insert_eq, sub_eq_neg_add]
  have hopen : @IsOpen Plane planeTopology ((fun y : Plane ↦ y + v) ⁻¹' U) := by
    rw [hpre]
    exact GenerateOpen.basic _ (show IsLine (spanLine (a - v) (b - v))ᶜᶜ by
      rw [compl_compl]; exact ⟨_, _, rfl⟩)
  exact ⟨_, hopen, rfl⟩

/-- Translation by `v` as a homeomorphism of `Space`. -/
private def translate (v : ℚ × ℚ) : Space ≃ₜ Space where
  toFun x := ⟨x.val + v⟩
  invFun x := ⟨x.val + -v⟩
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := continuous_translate v
  continuous_invFun := continuous_translate (-v)

private theorem iterate_translate (n : ℕ) (x : Space) :
    (translate (1, 0) : Space → Space)^[n] x = ⟨x.val + ((n : ℚ), 0)⟩ := by
  induction n generalizing x with
  | zero => cases x; simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    change (⟨x.val + ((n : ℚ), 0) + (1, 0)⟩ : Space) = _
    congr 1
    ext <;> simp [add_assoc]

/-- TBE-OP-5702 fails: the translation by `(1, 0)` is a homeomorphism of infinite order. -/
theorem disproved :
    ¬FrontierMined.PartialMatchRationalAffinePlaneCoLineSpaceHasTorsionHomeomorphismGroup := by
  intro h
  obtain ⟨n, hn, hid⟩ := h.out (translate (1, 0))
  have := congrArg Prod.fst (congrArg Space.val (congrFun hid ⟨0⟩))
  rw [iterate_translate] at this
  simp at this
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5702
