/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.DoubleDual
public import Mathlib.Analysis.LocallyConvex.WeakSpace
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Analysis.Normed.Operator.Completeness
import Mathlib.Analysis.Normed.Module.RCLike.Basic

/-!
# Reflexive real spaces

Surjectivity of evaluation gives completeness, weak compactness of closed bounded
convex sets and nonempty intersections of downward directed families of such sets.
The weak space is a countable union of compact balls.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric NormedSpace Bornology

namespace TopologyByExample.Banach

/-- A real normed space is reflexive if its canonical map into the bidual is onto. -/
def IsReflexive (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  Function.Surjective (inclusionInDoubleDual ℝ E)

/-- The nested intersection property for closed bounded convex sets. -/
def HasNestedIntersection (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∀ F : ℕ → Set E, Antitone F →
    (∀ n, (F n).Nonempty ∧ IsClosed (F n) ∧ Convex ℝ (F n) ∧ IsBounded (F n)) →
    (⋂ n, F n).Nonempty

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Evaluation at vectors represents every member of the bidual. -/
theorem isReflexive_iff_forall_exists :
    IsReflexive E ↔ ∀ Φ : StrongDual ℝ (StrongDual ℝ E),
      ∃ x : E, ∀ f : StrongDual ℝ E, Φ f = f x := by
  constructor
  · intro h Φ
    obtain ⟨x, rfl⟩ := h Φ
    exact ⟨x, fun _ ↦ rfl⟩
  · intro h Φ
    obtain ⟨x, hx⟩ := h Φ
    exact ⟨x, ContinuousLinearMap.ext fun f ↦ (hx f).symm⟩

/-- It suffices to represent the unit ball of the bidual. -/
theorem isReflexive_of_unitBall
    (h : ∀ Φ : StrongDual ℝ (StrongDual ℝ E), ‖Φ‖ ≤ 1 →
      ∃ x, inclusionInDoubleDual ℝ E x = Φ) : IsReflexive E := by
  intro Φ
  by_cases hΦ : Φ = 0
  · exact ⟨0, (map_zero _).trans hΦ.symm⟩
  obtain ⟨x, hx⟩ := h (‖Φ‖⁻¹ • Φ) (norm_smul_inv_norm (𝕜 := ℝ) hΦ).le
  exact ⟨‖Φ‖ • x, by rw [map_smul, hx, smul_inv_smul₀ (norm_ne_zero_iff.mpr hΦ)]⟩

/-- A reflexive normed space is automatically complete. -/
theorem IsReflexive.completeSpace (h : IsReflexive E) : CompleteSpace E :=
  ((inclusionInDoubleDualLi (E := E) ℝ).isometry.isUniformInducing.completeSpace_congr h).mpr
    inferInstance

/-- A norm-closed real convex set is weakly closed. -/
theorem isClosed_weak_image {s : Set E} (hs : IsClosed s) (hc : Convex ℝ s) :
    IsClosed (toWeakSpace ℝ E '' s) := by
  rw [← closure_eq_iff_isClosed, ← hc.toWeakSpace_closure ℝ, hs.closure_eq]

/-- The weak closure of a norm-bounded set in a reflexive space is compact. -/
theorem IsReflexive.isCompact_weak_closure (h : IsReflexive E) {s : Set E}
    (hb : IsBounded s) : IsCompact (closure (toWeakSpace ℝ E '' s)) := by
  apply NormedSpace.isCompact_closure_of_isBounded
  · rwa [(toWeakSpace ℝ E).injective.preimage_image]
  intro Φ _
  obtain ⟨x, hx⟩ := h Φ.toStrongDual
  exact ⟨toWeakSpace ℝ E x, congrArg StrongDual.toWeakDual hx⟩

/-- Closed bounded convex sets in a reflexive space are weakly compact. -/
theorem IsReflexive.isCompact_weak_image (h : IsReflexive E) {s : Set E}
    (hs : IsClosed s) (hc : Convex ℝ s) (hb : IsBounded s) :
    IsCompact (toWeakSpace ℝ E '' s) := by
  simpa only [(isClosed_weak_image hs hc).closure_eq] using h.isCompact_weak_closure hb

/-- All closed norm balls in a reflexive space are weakly compact. -/
theorem IsReflexive.isCompact_weak_closedBall (h : IsReflexive E) (x : E) (r : ℝ) :
    IsCompact (toWeakSpace ℝ E '' closedBall x r) :=
  h.isCompact_weak_image isClosed_closedBall (convex_closedBall x r) isBounded_closedBall

/-- The weak topology on a reflexive space is σ-compact. -/
theorem IsReflexive.sigmaCompactSpace (h : IsReflexive E) :
    SigmaCompactSpace (WeakSpace ℝ E) := by
  refine ⟨fun n ↦ toWeakSpace ℝ E '' closedBall 0 n, fun n ↦ h.isCompact_weak_closedBall _ _,
    eq_univ_of_forall fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := (toWeakSpace ℝ E).surjective y
  obtain ⟨n, hn⟩ := exists_nat_ge ‖x‖
  exact mem_iUnion.mpr ⟨n, mem_image_of_mem _ (by rwa [mem_closedBall, dist_zero_right])⟩

/-- Downward directed nonempty closed bounded convex sets in a reflexive space
have nonempty intersection, with no countability assumption on the index set. -/
theorem IsReflexive.nonempty_iInter (h : IsReflexive E) {ι : Type*} [Nonempty ι]
    (F : ι → Set E) (hF : Directed (· ⊇ ·) F)
    (hs : ∀ i, (F i).Nonempty ∧ IsClosed (F i) ∧ Convex ℝ (F i) ∧ IsBounded (F i)) :
    (⋂ i, F i).Nonempty := by
  let W (i : ι) := toWeakSpace ℝ E '' F i
  have hW : Directed (· ⊇ ·) W := by
    intro i j
    obtain ⟨k, hi, hj⟩ := hF i j
    exact ⟨k, image_mono hi, image_mono hj⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed W hW
    (fun i ↦ (hs i).1.image _)
    (fun i ↦ h.isCompact_weak_image (hs i).2.1 (hs i).2.2.1 (hs i).2.2.2)
    (fun i ↦ isClosed_weak_image (hs i).2.1 (hs i).2.2.1)
  obtain ⟨x, rfl⟩ := (toWeakSpace ℝ E).surjective y
  exact ⟨x, mem_iInter.mpr fun i ↦ (toWeakSpace ℝ E).injective.mem_set_image.mp
    (mem_iInter.mp hy i)⟩

/-- Reflexivity gives the nested intersection property. -/
theorem IsReflexive.hasNestedIntersection (h : IsReflexive E) : HasNestedIntersection E :=
  fun F hF ↦ h.nonempty_iInter F hF.directed_ge

end TopologyByExample.Banach
