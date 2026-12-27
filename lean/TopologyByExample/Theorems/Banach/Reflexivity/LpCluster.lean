/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.LpDual

/-!
# Coordinates of weak-star cluster points in ℓᵖ sums

If the image of a set under a coordinate projection is relatively
weakly compact, the corresponding coordinate of any bidual cluster
point belongs to the original summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set NormedSpace
open scoped ENNReal

namespace TopologyByExample.Banach

/-- Identify a family of evaluations of a weak-star cluster point via
a relatively weakly compact image of the original set. -/
theorem exists_eval_of_isCompact_weak_image {E F : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {s : Set E} {Φ : WeakDual ℝ (StrongDual ℝ E)}
    (hΦ : Φ ∈ closure (inclusionInDoubleDualWeak ℝ E '' (toWeakSpace ℝ E '' s)))
    {f : E → F} (hc : IsCompact (closure (toWeakSpace ℝ F '' (f '' s))))
    (g : StrongDual ℝ F → StrongDual ℝ E) (h : ∀ x ∈ s, ∀ ψ, g ψ x = ψ (f x)) :
    ∃ y : F, toWeakSpace ℝ F y ∈ closure (toWeakSpace ℝ F '' (f '' s)) ∧ ∀ ψ, Φ (g ψ) = ψ y := by
  let A (z : WeakDual ℝ (StrongDual ℝ E)) (ψ : StrongDual ℝ F) := z (g ψ)
  let B (y : WeakSpace ℝ F) (ψ : StrongDual ℝ F) := WeakSpace.pairing ℝ F y ψ
  have ha : Continuous A := continuous_pi fun ψ ↦ WeakDual.continuous_eval continuous_id (g ψ)
  have hb : Continuous B := continuous_pi fun _ ↦ by unfold B; fun_prop
  have hs : A Φ ∈ B '' closure (toWeakSpace ℝ F '' (f '' s)) := by
    apply (hc.image hb).isClosed.closure_subset
    refine closure_mono ?_ (image_closure_subset_closure_image ha (mem_image_of_mem _ hΦ))
    rintro _ ⟨_, ⟨_, ⟨x, hx, rfl⟩, rfl⟩, rfl⟩
    exact ⟨_, subset_closure (mem_image_of_mem _ (mem_image_of_mem _ hx)),
      funext fun ψ ↦ (h x hx ψ).symm⟩
  obtain ⟨y, hy, he⟩ := hs
  exact ⟨(toWeakSpace ℝ F).symm y, hy, fun ψ ↦ congrFun he.symm ψ⟩

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  [∀ i, NormedSpace ℝ (E i)] {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)]
  [p.HolderConjugate q]

/-- Pairing against a functional supported at one coordinate. -/
theorem lpDualPairing_single [DecidableEq ι] (i : ι) (f : StrongDual ℝ (E i))
    (x : lp E p) : lpDualPairing E p q (lp.single q i f) x = f (x i) := by
  rw [lpDualPairing_apply, tsum_eq_single i, lp.single_apply_self]
  intro j hj
  rw [lp.single_apply_ne (E := fun i ↦ StrongDual ℝ (E i)) q i f hj]
  rfl

/-- A weakly compact coordinate closure ensures that the associated
bidual coordinate of a cluster point comes from the original space. -/
theorem exists_eval_lp_coordinate {s : Set (lp E p)}
    {Φ : WeakDual ℝ (StrongDual ℝ (lp E p))}
    (hΦ : Φ ∈ closure (inclusionInDoubleDualWeak ℝ (lp E p) '' (toWeakSpace ℝ (lp E p) '' s)))
    {u : lp (fun i ↦ StrongDual ℝ (StrongDual ℝ (E i))) p}
    (hu : lpDualPairing _ q p u = Φ.toStrongDual.comp (lpDualPairing E p q)) (i : ι)
    (hc : IsCompact (closure (toWeakSpace ℝ (E i) '' ((fun x : lp E p ↦ x i) '' s)))) :
    ∃ x : E i, inclusionInDoubleDual ℝ (E i) x = u i := by
  classical
  obtain ⟨y, _, hy⟩ := exists_eval_of_isCompact_weak_image hΦ hc
    (fun f ↦ lpDualPairing E p q (lp.single q i f)) (fun x _ f ↦ lpDualPairing_single i f x)
  refine ⟨y, ContinuousLinearMap.ext fun f ↦ ?_⟩
  have he := DFunLike.congr_fun hu (lp.single q i f)
  rw [lpDualPairing_apply, tsum_eq_single i, lp.single_apply_self] at he
  · exact (hy f).symm.trans he.symm
  · intro j hj
    rw [lp.single_apply_ne (E := fun i ↦ StrongDual ℝ (E i)) q i f hj, map_zero]

end TopologyByExample.Banach
