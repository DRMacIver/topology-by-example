/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameStage
public import TopologyByExample.Spaces.CWFramePair
public import TopologyByExample.Spaces.CWSquareTraceProduct
import all TopologyByExample.Spaces.CWSquareTraceProduct

/-!
# Evaluating squares on the four lifted products

Lift each of the four product maps through McCord's comparison. On second
homology both axes have the prescribed value. The pairing on a single
product cycle therefore computes the square evaluations on the four images
and on all their images under a self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset DoubleCylinder McCord SquareTrace CWSquare.CylinderMV CategoryTheory Topology

/-- Realise the finite order with four distinguished products. -/
abbrev Positive := Realization P

/-- McCord's homology isomorphism followed by the upper topology identification. -/
def homologyP (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R Positive n ≃ₗ[R] SingularHomology R P n :=
  (Realization.weakComparison.homologyEquiv R n).trans
    (homotopyEquivSingularHomologyEquiv R IsUpperSet.WithUpperSetHomeomorph.toHomotopyEquiv n)

/-- The isomorphism acts by the comparison map, for every coefficient ring. -/
theorem homologyP_apply (R : Type) [CommRing R] (n : ℕ) (x : SingularHomology R Positive n) :
    homologyP R n x = singularHomologyMap R (toModel (P := P)) n x := by
  rw [toModel, singularHomologyMap_comp, ConcreteCategory.comp_apply]
  rfl

/-- The sphere class in the chosen direction, transported to the realisation. -/
def liftV (z : SingularHomology ℚ S 2) (i : Fin 4) : SingularHomology ℚ Positive 2 :=
  (homologyP ℚ 2).symm (singularHomologyMap ℚ (continuousMap (dir i)) 2 z)

private theorem lift_square (i : Fin 4) :
    ∃ k : C(Realization S × Realization S, Positive), ∀ x : SingularHomology ℚ (Realization S) 2,
      singularHomologyMap ℚ (k.comp (alongFirst (Realization.vertex o))) 2 x =
        liftV (singularHomologyMap ℚ toModel 2 x) i ∧
      singularHomologyMap ℚ (k.comp (alongSecond (Realization.vertex o))) 2 x =
        liftV (singularHomologyMap ℚ toModel 2 x) i := by
  let j := continuousMap (μ i)
  let p := toModel (P := S)
  let q := toModel (P := P)
  let b := Realization.vertex o
  have hb : p b = o := toModel_vertex o
  obtain ⟨u, hu⟩ := lift_product j ()
  let k := ContinuousMap.fst.comp u
  have h₁ : q.comp (k.comp (alongFirst b)) = (j.comp (continuousMap axis₁)).comp p := by
    apply ContinuousMap.ext
    intro x
    change q (k (x, b)) = j (p x, o)
    exact (DFunLike.congr_fun hu (x, b)).trans (congrArg (fun t ↦ j (p x, t)) hb)
  have h₂ : q.comp (k.comp (alongSecond b)) = (j.comp (continuousMap axis₂)).comp p := by
    apply ContinuousMap.ext
    intro x
    change q (k (b, x)) = j (o, p x)
    exact (DFunLike.congr_fun hu (b, x)).trans (congrArg (fun t ↦ j (t, p x)) hb)
  refine ⟨k, fun x ↦ ?_⟩
  constructor
  · apply (homologyP ℚ 2).injective
    rw [liftV, LinearEquiv.apply_symm_apply, homologyP_apply, push, h₁, ← push, ← push]
    exact μ_axis₁ ℚ i _
  · apply (homologyP ℚ 2).injective
    rw [liftV, LinearEquiv.apply_symm_apply, homologyP_apply, push, h₂, ← push, ← push]
    exact μ_axis₂ ℚ i _

/-- A common choice of four classes evaluates each square before and after applying
a self-map. The same degree-four functional works in both calculations. -/
theorem lift_eval (z : SingularHomology ℚ S 2) (f : C(Positive, Positive)) :
    ∃ w : Fin 4 → SingularHomology ℚ Positive 4, ∀ l : SingularHomology ℚ Positive 2 →ₗ[ℚ] ℚ,
      ∃ m : SingularHomology ℚ Positive 4 →ₗ[ℚ] ℚ,
        (∀ i, m (w i) = 2 * l (liftV z i) ^ 2) ∧
        (∀ i, m (singularHomologyMap ℚ f 4 (w i)) =
          2 * l (singularHomologyMap ℚ f 2 (liftV z i)) ^ 2) := by
  have := simpleS
  have : PathConnectedSpace (Realization S) := Realization.weakComparison.pathConnectedSpace_iff.mpr
    (IsUpperSet.WithUpperSetHomeomorph.symm.surjective.pathConnectedSpace
      IsUpperSet.WithUpperSetHomeomorph.symm.continuous)
  have := vanishS ℚ 1 le_rfl (by decide)
  have h₁ : Subsingleton (SingularHomology ℚ (Realization S) 1) :=
    (toModel_bijective (P := S) 1).injective.subsingleton
  obtain ⟨x, hx⟩ := (toModel_bijective (P := S) 2).surjective z
  let b := Realization.vertex o
  choose k hk using lift_square
  have axis (i : Fin 4) :
      singularHomologyMap ℚ ((k i).comp (alongFirst b)) 2 x = liftV z i := by
    rw [← hx]
    exact (hk i x).1
  have axes_eq (i : Fin 4) :
      singularHomologyMap ℚ ((k i).comp (alongSecond b)) 2 =
        singularHomologyMap ℚ ((k i).comp (alongFirst b)) 2 := by
    ext y
    exact (hk i y).2.trans (hk i y).1.symm
  obtain ⟨w, hw⟩ := square_pair Positive h₁ b x
  refine ⟨fun i ↦ singularHomologyMap ℚ (k i) 4 w, fun l ↦ ?_⟩
  obtain ⟨m, hm⟩ := hw l
  refine ⟨m, fun i ↦ ?_, fun i ↦ ?_⟩
  · rw [hm (k i) (axes_eq i), axis]
  · have e : singularHomologyMap ℚ ((f.comp (k i)).comp (alongSecond b)) 2 =
        singularHomologyMap ℚ ((f.comp (k i)).comp (alongFirst b)) 2 := by
      rw [ContinuousMap.comp_assoc, ContinuousMap.comp_assoc, singularHomologyMap_comp ℚ f,
        singularHomologyMap_comp ℚ f, axes_eq]
    rw [push, hm _ e, ContinuousMap.comp_assoc, ← push, axis]

end TopologyByExample.CWFrame
