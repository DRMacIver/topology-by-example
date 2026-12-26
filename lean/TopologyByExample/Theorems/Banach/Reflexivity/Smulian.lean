/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import TopologyByExample.Theorems.Banach.Reflexivity.Goldstine
import Mathlib.Analysis.Convex.Topology

/-!
# Šmulian's intersection characterization of reflexivity

For a bidual vector without a representative, alternate two finite selections.
On the convex hull of finitely many points, finitely many dual vectors suffice to
detect at least half the distance from the given vector. Conversely, on finitely
many dual vectors one can approximate the bidual vector by evaluation at a point.
Applying the nested intersection property inside the closed convex hull of the
points so obtained forces the distance to be zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric NormedSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A real normed space is reflexive exactly when its closed unit ball is weakly compact. -/
theorem isReflexive_iff_isCompact_weak_closedBall :
    IsReflexive E ↔ IsCompact (toWeakSpace ℝ E '' closedBall (0 : E) 1) := by
  refine ⟨fun h ↦ h.isCompact_weak_closedBall 0 1, fun hc ↦ isReflexive_of_unitBall fun Φ hΦ ↦ ?_⟩
  have hi := (hc.image (inclusionInDoubleDualWeak ℝ E).continuous).isClosed
  rw [image_image] at hi
  obtain ⟨x, _, hx⟩ := hi.closure_subset (goldstine Φ hΦ)
  exact ⟨x, StrongDual.toWeakDual.injective hx⟩

/-- If closed balls are compact in norm, as in finite dimensions, the space is reflexive. -/
theorem isReflexive_of_properSpace (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [ProperSpace E] : IsReflexive E :=
  isReflexive_iff_isCompact_weak_closedBall.mpr
    ((isCompact_closedBall (0 : E) 1).image (toWeakSpaceCLM ℝ E).continuous)

private abbrev Test (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :=
  {f : StrongDual ℝ E // ‖f‖ ≤ 1}

private theorem finite_tests (Φ : StrongDual ℝ (StrongDual ℝ E))
    (hΦ : ∀ x, inclusionInDoubleDual ℝ E x ≠ Φ) (s : Finset E) :
    ∃ t : Finset (Test E), ∀ x ∈ convexHull ℝ (s : Set E),
      ∃ f ∈ t, ‖Φ - inclusionInDoubleDual ℝ E x‖ < 2 * (Φ f.val - f.val x) := by
  let J := inclusionInDoubleDual ℝ E
  let U (f : Test E) := {x | ‖Φ - J x‖ < 2 * (Φ f.val - f.val x)}
  have ho : ∀ f, IsOpen (U f) := fun f ↦
    isOpen_lt (continuous_const.sub J.continuous).norm
      (continuous_const.mul (continuous_const.sub f.val.continuous))
  have hcover (x : E) : x ∈ ⋃ f, U f := by
    have hp := norm_pos_iff.mpr (sub_ne_zero.mpr (hΦ x).symm)
    obtain ⟨f, hf, hx⟩ := exists_lt_dual_apply (Φ - J x) (half_lt_self hp)
    change ‖Φ - J x‖ / 2 < Φ f - f x at hx
    exact mem_iUnion.mpr ⟨⟨f, hf⟩, (div_lt_iff₀' zero_lt_two).mp hx⟩
  obtain ⟨t, ht⟩ := (s.finite_toSet.isCompact_convexHull ℝ).elim_finite_subcover U ho
    (fun x _ ↦ hcover x)
  refine ⟨t, fun _ hx ↦ ?_⟩
  obtain ⟨f, hf, hfx⟩ := mem_iUnion₂.mp (ht hx)
  exact ⟨f, hf, hfx⟩

private noncomputable def tol (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem tol_antitone : Antitone tol := fun _ _ h ↦
  one_div_le_one_div_of_le (by positivity) (add_le_add_left (Nat.cast_le.mpr h) _)

private theorem realize_tests (h : HasNestedIntersection E)
    (Φ : StrongDual ℝ (StrongDual ℝ E)) (H : Set E) (hc : Convex ℝ H) (hs : IsClosed H)
    (T : ℕ → Finset (Test E)) (hT : Monotone T)
    (ha : ∀ n, ∃ x ∈ H, ‖x‖ ≤ 1 ∧ ∀ f ∈ T n, Φ f.val - tol n ≤ f.val x) :
    ∃ y ∈ H, ∀ n, ∀ f ∈ T n, Φ f.val ≤ f.val y := by
  let F (n : ℕ) := (H ∩ closedBall 0 1) ∩ ⋂ f ∈ T n, {x | Φ f.val - tol n ≤ f.val x}
  have hF : Antitone F := by
    intro n m hnm x hx
    exact ⟨hx.1, mem_iInter₂.mpr fun f hf ↦
      (sub_le_sub_left (tol_antitone hnm) (Φ f.val)).trans
        (mem_iInter₂.mp hx.2 f (hT hnm hf))⟩
  obtain ⟨y, hy⟩ := h F hF (fun n ↦ by
    obtain ⟨x, hx, hx', hx''⟩ := ha n
    refine ⟨⟨x, ⟨hx, by rwa [mem_closedBall, dist_zero_right]⟩, mem_iInter₂.mpr hx''⟩,
      (hs.inter isClosed_closedBall).inter (isClosed_iInter fun f ↦ isClosed_iInter fun _ ↦
        isClosed_le continuous_const f.val.continuous),
      (hc.inter (convex_closedBall _ _)).inter (convex_iInter₂ fun f _ ↦
        convex_halfSpace_ge f.val.toLinearMap.isLinear _),
      isBounded_closedBall.subset (fun _ hy ↦ hy.1.2)⟩)
  replace hy := mem_iInter.mp hy
  refine ⟨y, (hy 0).1.1, fun n f hf ↦ ?_⟩
  by_contra! hn
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.mpr hn)
  have hlt : tol (max n k) < Φ f.val - f.val y :=
    (tol_antitone (le_max_right n k)).trans_lt hk
  have hle : Φ f.val - tol (max n k) ≤ f.val y :=
    mem_iInter₂.mp (hy _).2 f (hT (le_max_left n k) hf)
  exact hlt.not_ge (sub_le_comm.mp hle)

/-- The sequence intersection test forces surjectivity onto the bidual.
No separate completeness assumption is needed. -/
theorem HasNestedIntersection.isReflexive (h : HasNestedIntersection E) : IsReflexive E := by
  classical
  apply isReflexive_of_unitBall
  intro Φ hΦ
  by_contra! hne
  choose t ht using finite_tests Φ hne
  have happrox (n : ℕ) (T : Finset (Test E)) :
      ∃ x : E, ‖x‖ ≤ 1 ∧ ∀ f ∈ T, Φ f.val - tol n ≤ f.val x := by
    obtain ⟨x, hx, hfx⟩ := goldstine_finset Φ hΦ (T.image Subtype.val)
      (show 0 < tol n by unfold tol; positivity)
    exact ⟨x, hx, fun f hf ↦ sub_le_comm.mp
      ((le_abs_self _).trans (hfx _ (Finset.mem_image_of_mem _ hf)).le)⟩
  choose a ha ha' using happrox
  let P : ℕ → Finset E × Finset (Test E) := Nat.rec (∅, ∅)
    (fun n p ↦ (insert (a n p.2) p.1, t p.1 ∪ p.2))
  have hP : Monotone P := monotone_nat_of_le_succ fun n ↦
    ⟨Finset.subset_insert _ _, Finset.subset_union_right⟩
  let K (n : ℕ) := convexHull ℝ ((P n).1 : Set E)
  have hK : Monotone K := fun _ _ hij ↦ convexHull_mono (Finset.coe_subset.mpr (hP hij).1)
  have hc : Convex ℝ (⋃ n, K n) :=
    hK.directed_le.convex_iUnion fun _ ↦ convex_convexHull _ _
  obtain ⟨y, hy, hy'⟩ := realize_tests h Φ _ hc.closure isClosed_closure
    (fun n ↦ (P n).2) (fun _ _ hij ↦ (hP hij).2) (fun n ↦
      ⟨a n (P n).2, subset_closure (mem_iUnion.mpr ⟨n + 1,
        subset_convexHull _ _ (Finset.mem_insert_self _ _)⟩), ha _ _, ha' _ _⟩)
  let J := inclusionInDoubleDual ℝ E
  have hbound : (⋃ n, K n) ⊆ {x | ‖Φ - J x‖ ≤ 2 * ‖y - x‖} := by
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨f, hf, hfx⟩ := ht (P n).1 x hn
    have hfy := hy' (n + 1) f (Finset.mem_union_left _ hf)
    refine hfx.le.trans (mul_le_mul_of_nonneg_left ?_ zero_le_two)
    calc
      Φ f.val - f.val x ≤ f.val y - f.val x := sub_le_sub_right hfy _
      _ = f.val (y - x) := (map_sub _ _ _).symm
      _ ≤ ‖f.val (y - x)‖ := le_abs_self _
      _ ≤ ‖y - x‖ := by simpa only [one_mul] using f.val.le_of_opNorm_le f.property (y - x)
  have hz : ‖Φ - J y‖ ≤ 2 * ‖y - y‖ := closure_minimal hbound
    (isClosed_le (continuous_const.sub J.continuous).norm
      (continuous_const.mul (continuous_const.sub continuous_id).norm)) hy
  rw [sub_self, norm_zero, mul_zero] at hz
  exact (norm_pos_iff.mpr (sub_ne_zero.mpr (hne y).symm)).not_ge hz

/-- **Šmulian's criterion.** Surjectivity of the canonical embedding is equivalent to
nonempty intersection for every decreasing sequence of nonempty closed bounded convex sets. -/
theorem isReflexive_iff_hasNestedIntersection :
    IsReflexive E ↔ HasNestedIntersection E :=
  ⟨IsReflexive.hasNestedIntersection, HasNestedIntersection.isReflexive⟩

end TopologyByExample.Banach
