/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.SignedEvaluation
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.MetricSpace.ProperSpace

/-!
# Holsztyński's theorem for isometric embeddings

On the subset of the target domain where point evaluation gives a
signed evaluation on the source, every linear isometry into the real
C₀ space acts by signed composition with a continuous surjection.
This subset is closed if the source domain is compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  (T : C₀(X, ℝ) →ₗᵢ[ℝ] C₀(Y, ℝ))

/-- Points where evaluation after T is a signed evaluation. -/
def signedEvalSet : Set Y :=
  {y | ∃ (x : X) (a : ℝ), ‖a‖ = 1 ∧ ∀ f, T f y = a * f x}

/-- For a compact source domain the set of signed evaluations is closed. -/
theorem isClosed_signedEvalSet [CompactSpace X] : IsClosed (signedEvalSet T) := by
  let A := sphere (0 : ℝ) 1
  let s : Set (Y × X × A) := ⋂ f : C₀(X, ℝ), {z | T f z.1 = z.2.2.val * f z.2.1}
  have hs : IsClosed s := isClosed_iInter fun f ↦
    isClosed_eq ((map_continuous (T f)).comp continuous_fst)
      ((continuous_snd.snd).subtypeVal.mul ((map_continuous f).comp continuous_snd.fst))
  have he : signedEvalSet T = Prod.fst '' s := by
    ext y
    constructor
    · rintro ⟨x, a, ha, he⟩
      have hm : a ∈ A := by simpa only [A, mem_sphere, dist_zero_right] using ha
      exact ⟨(y, x, ⟨a, hm⟩), mem_iInter.mpr he, rfl⟩
    rintro ⟨⟨y, x, a⟩, hy, rfl⟩
    exact ⟨x, a, by simpa only [A, mem_sphere, dist_zero_right] using a.property,
      mem_iInter.mp hy⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace s hs

variable [T2Space X] [WeaklyLocallyCompactSpace X]

/-- **Holsztyński's theorem** for functions vanishing at infinity. -/
theorem holsztynski :
    ∃ (p : C(signedEvalSet T, X)) (a : C(signedEvalSet T, ℝ)), Surjective p ∧
      (∀ y, ‖a y‖ = 1) ∧ ∀ f y, T f y.val = a y * f (p y) := by
  choose p a ha he using fun y : signedEvalSet T ↦ y.property
  have hc := continuous_of_signed_eval (p := p) ha fun f ↦ by
    simp_rw [← show ∀ y, T f y.val = a y * f (p y) from fun y ↦ he y f]
    exact (map_continuous (T f)).comp continuous_subtypeVal
  refine ⟨⟨p, hc.1⟩, ⟨a, hc.2⟩, fun x ↦ ?_, ha, fun f y ↦ he y f⟩
  obtain ⟨y, b, hb, hy⟩ := exists_signed_eval T x
  let z : signedEvalSet T := ⟨y, x, b, hb, hy⟩
  exact ⟨z, (signed_eval_injective (x := p z) (z := x) (ha z) hb
    (fun f ↦ (he z f).symm.trans (hy f))).1⟩

end TopologyByExample.BanachCK.C0
