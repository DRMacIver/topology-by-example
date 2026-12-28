/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiTreeEdges
import TopologyByExample.OpenProblems.Resolved.PsiSigma
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Choose

/-!
# Both the tree and its pointwise function space are Lindelöf Σ

For a real function choose an integer bound for each level and an integer
bound for the number of exceptional edges at each level and each threshold.
These data lie in a separable metrizable space. Normalizing the function by
its level bounds gives a point of a compact cube. A violation of an edge
count is witnessed by finitely many strict inequalities, so the acceptable
pairs form a closed set.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.PsiTree

private abbrev Cube := X → Icc (-1 : ℝ) 1
private abbrev Bounds := ℕ → ℕ → ℕ

private def value (p : Cube × Bounds) (x : X) : ℝ :=
  (p.1 x).val * ((p.2 (depth x) 0 : ℝ) + 1)

private theorem parameter (n k : ℕ) : Continuous (fun p : Cube × Bounds ↦ p.2 n k) :=
  (continuous_apply k).comp ((continuous_apply n).comp continuous_snd)

private theorem coord (x : X) : Continuous (fun p ↦ value p x) := by
  have hc : Continuous (fun n : ℕ ↦ (n : ℝ)) := continuous_of_discreteTopology
  exact (continuous_subtypeVal.comp ((continuous_apply x).comp continuous_fst)).mul
    ((hc.comp (parameter (depth x) 0)).add continuous_const)

private noncomputable def edges (p : Cube × Bounds) (n k : ℕ) :=
  bad (value p) n (1 / ((k : ℝ) + 1))

private theorem exception (n k : ℕ) (e : X × ℝ) :
    IsOpen {p | e ∈ edges p n k} := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro p ⟨he, x, hx, h⟩
  refine ⟨{q | 1 / ((k : ℝ) + 1) < dist (value q x) (value q e.1)}, ?_,
    isOpen_lt continuous_const ((coord x).dist (coord e.1)), h⟩
  exact fun _ h' ↦ ⟨he, x, hx, h'⟩

private def valid : Set (Cube × Bounds) :=
  {p | ∀ n k (s : Finset (X × ℝ)), (s : Set (X × ℝ)) ⊆ edges p n k →
    s.card ≤ p.2 n (k + 1)}

private theorem closed : IsClosed valid := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_)
  change ¬∀ n k (s : Finset (X × ℝ)), (s : Set (X × ℝ)) ⊆ edges p n k →
    s.card ≤ p.2 n (k + 1) at hp
  push Not at hp
  obtain ⟨n, k, s, hs, hlt⟩ := hp
  let V := ⋂ e ∈ s, {q | e ∈ edges q n k}
  have hv : IsOpen V := isOpen_biInter_finset fun e _ ↦ exception n k e
  refine ⟨V ∩ {q | q.2 n (k + 1) < s.card}, ?_,
    hv.inter (isOpen_lt (parameter n (k + 1)) continuous_const),
    mem_iInter₂.mpr (fun e he ↦ hs he), hlt⟩
  rintro q ⟨h, h'⟩ hq
  exact (not_le.mpr h') (hq n k s fun e he ↦ mem_iInter₂.mp h e he)

private theorem continuous_value (p : valid) : Continuous (value p.val) := by
  apply continuous_of_finite
  intro n k
  change (edges p.val n k).Finite
  by_contra hi
  obtain ⟨s, hs, he⟩ := (show (edges p.val n k).Infinite from hi).exists_subset_card_eq
    (p.val.2 n (k + 1) + 1)
  exact (Nat.lt_succ_self _).not_ge (he ▸ p.property n k s hs)

private theorem level_bound (f : CpSpace X) (n : ℕ) :
    ∃ m : ℕ, ∀ x, depth x = n → |f.val x| ≤ (m : ℝ) + 1 := by
  obtain ⟨M, hM⟩ := (truncation n root).exists_bound_of_continuousOn f.property.continuousOn
  obtain ⟨m, hm⟩ := exists_nat_gt M
  refine ⟨m, fun x hx ↦ ?_⟩
  rw [← Real.norm_eq_abs]
  exact (hM x ⟨above x, hx.le.trans (Nat.le_add_left _ _)⟩).trans (by linarith)

private theorem represent (f : CpSpace X) : ∃ p ∈ valid, value p = f.val := by
  classical
  choose M hM using level_bound f
  let B (n k : ℕ) := bad f.val n (1 / ((k : ℝ) + 1))
  have hB (n k) : (B n k).Finite := finite_bad f.property n (by positivity)
  let N : Bounds := fun n ↦ Nat.rec (motive := fun _ ↦ ℕ) (M n)
    (fun k _ ↦ (hB n k).toFinset.card)
  have ha (x : X) : f.val x / ((M (depth x) : ℝ) + 1) ∈ Icc (-1 : ℝ) 1 := by
    apply abs_le.mp
    rw [abs_div, abs_of_pos (by positivity : 0 < (M (depth x) : ℝ) + 1),
      div_le_iff₀ (by positivity), one_mul]
    exact hM _ x rfl
  let p : Cube × Bounds := (fun x ↦ ⟨_, ha x⟩, N)
  have he : value p = f.val := by
    ext x
    change f.val x / ((M (depth x) : ℝ) + 1) * ((M (depth x) : ℝ) + 1) = f.val x
    exact div_mul_cancel₀ _ (by positivity)
  refine ⟨p, ?_, he⟩
  intro n k s hs
  change s.card ≤ (hB n k).toFinset.card
  apply Finset.card_le_card
  intro e he'
  apply (hB n k).mem_toFinset.mpr
  have h := hs he'
  change e ∈ bad (value p) n (1 / ((k : ℝ) + 1)) at h
  rw [he] at h
  exact h

/-- The compact cube and the countable array of bounds give the required
closed-subspace presentation of the pointwise function space. -/
public theorem cp_sigma : IsLindelofSigmaSpace (CpSpace X) := by
  have : T35Space (CpSpace X) := by unfold CpSpace; infer_instance
  let φ (p : valid) : CpSpace X := ⟨value p.val, continuous_value p⟩
  refine ⟨inferInstance, Cube, Bounds, inferInstance, inferInstance, valid, φ,
    inferInstance, inferInstance, inferInstance, inferInstance, closed, ?_, ?_⟩
  · have hi : IsInducing (fun f : CpSpace X ↦ f.val) := ⟨rfl⟩
    exact hi.continuous_iff.mpr (continuous_pi fun x ↦ (coord x).comp continuous_subtypeVal)
  intro f
  obtain ⟨p, hp, he⟩ := represent f
  exact ⟨⟨p, hp⟩, Subtype.ext he⟩

/-- TBE-OP-3137. The tree is σ-compact and its function space is Lindelöf Σ,
yet no dense subspace of the tree has countable pseudocharacter. -/
public theorem op3137 : ¬TkachukBothLindelofSigmaBasePsiSeparable :=
  fun h ↦ no_psi (h X PsiLift.sigma cp_sigma)

end TopologyByExample.OpenProblems.Resolved.PsiTree
