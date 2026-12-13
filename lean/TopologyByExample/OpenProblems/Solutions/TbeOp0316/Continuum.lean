/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import all TopologyByExample.OpenProblems.Solutions.TbeOp0692.Cube
import Mathlib.Topology.UniformSpace.OfCompactT2
import Mathlib.Topology.UniformSpace.Pi

/-!
# A dimension bound for products of continua

We prove the dimension lemma of Banakh and Zdomskyy, *Closed locally path-connected
subspaces of finite-dimensional groups are locally compact*, Lemma 2.1. Each continuum
can be traversed by a function of arbitrarily small local oscillation. Composing an
open cover with the product of such functions and taking interiors gives a cover of
the cube to which the face argument of TBE-OP-0692 applies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Filter Topology Set Uniformity

/-- Join two points by a step function whose local oscillations lie in the given entourage. -/
private theorem traverse {X : Type} [UniformSpace X] [ConnectedSpace X]
    (E : Set (X × X)) (hE : E ∈ 𝓤 X) (a b : X) :
    ∃ p : unitInterval → X, p 0 = a ∧ p 1 = b ∧
      ∀ t, ∀ᶠ u in 𝓝 t, (p t, p u) ∈ E := by
  let P (x y : X) := ∃ p : unitInterval → X, p 0 = x ∧ p 1 = y ∧
    ∀ t, ∀ᶠ u in 𝓝 t, (p t, p u) ∈ E
  have near {x y : X} (h : (x, y) ∈ E) (h' : (y, x) ∈ E) : P x y := by
    refine ⟨fun t ↦ if t = 0 then x else y, ite_eq_left rfl, ite_eq_right one_ne_zero,
      fun t ↦ Eventually.of_forall fun u ↦ ?_⟩
    dsimp only
    split <;> split <;> first | assumption | exact refl_mem_uniformity hE
  refine PreconnectedSpace.induction₂' P ?_ ⟨?_⟩ a b
  · intro x
    rw [nhds_eq_comap_uniformity]
    exact mem_comap.mpr ⟨E ∩ Prod.swap ⁻¹' E, inter_mem hE (symm_le_uniformity hE),
      fun y hy ↦ ⟨near hy.1 hy.2, near hy.2 hy.1⟩⟩
  rintro x y z ⟨p, hp, hp', hpE⟩ ⟨q, hq, hq', hqE⟩
  let l (t : unitInterval) := projIcc (0 : ℝ) 1 zero_le_one (2 * t.val)
  let r (t : unitInterval) := projIcc (0 : ℝ) 1 zero_le_one (2 * t.val - 1)
  have hl : Continuous l := continuous_projIcc.comp (continuous_const.mul continuous_subtypeVal)
  have hr : Continuous r :=
    continuous_projIcc.comp ((continuous_const.mul continuous_subtypeVal).sub continuous_const)
  let g (t : unitInterval) := if 2 * t.val < 1 then p (l t) else q (r t)
  refine ⟨g, ?_, ?_, fun t ↦ ?_⟩
  · have h₀ : l 0 = 0 := by
      exact projIcc_of_le_left _ (by simp)
    simpa [g, h₀] using hp
  · have h₁ : r 1 = 1 := by
      exact projIcc_of_right_le _ (by norm_num)
    simpa [g, h₁] using hq'
  have hc : Continuous fun u : unitInterval ↦ 2 * u.val :=
    continuous_const.mul continuous_subtypeVal
  have hl' := (hl.tendsto t).eventually (hpE (l t))
  have hr' := (hr.tendsto t).eventually (hqE (r t))
  rcases lt_trichotomy (2 * t.val) 1 with h | h | h
  · filter_upwards [hl', (hc.tendsto t).eventually (gt_mem_nhds h)] with u hu hu'
    simpa only [g, ite_eq_left h, ite_eq_left (show 2 * u.val < 1 from hu')] using hu
  · have eq : p (l t) = q (r t) := by
      have h₁ : l t = 1 := projIcc_of_right_le _ h.ge
      have h₀ : r t = 0 := projIcc_of_le_left _ (by linarith)
      rw [h₁, h₀, hp', hq]
    filter_upwards [hl', hr'] with u hu hv
    simp only [g, ite_eq_right h.not_lt]
    rw [eq] at hu
    split <;> assumption
  · filter_upwards [hr', (hc.tendsto t).eventually (lt_mem_nhds h)] with u hu hu'
    have huv : 1 < 2 * u.val := hu'
    simpa only [g, ite_eq_right h.not_gt, ite_eq_right huv.not_gt] using hu

/-- Sample an open cover with the local oscillation small enough for the
interiors of the inverse images still to cover. -/
private theorem sample {d : ℕ} {X : Fin d → Type}
    [∀ i, TopologicalSpace (X i)] [∀ i, T2Space (X i)]
    [∀ i, CompactSpace (X i)] [∀ i, ConnectedSpace (X i)] (a b : ∀ i, X i)
    (V : Fin (d + 1) → Set (∀ i, X i)) (ho : ∀ i, IsOpen (V i))
    (hc : ∀ x, ∃ i, x ∈ V i) :
    ∃ p : ∀ i, unitInterval → X i, (∀ i, p i 0 = a i) ∧ (∀ i, p i 1 = b i) ∧
      ∀ x : Fin d → unitInterval, ∃ j,
        x ∈ interior ((fun y i ↦ p i (y i)) ⁻¹' V j) := by
  let _ : ∀ i, UniformSpace (X i) := fun _ ↦ uniformSpaceOfCompactR1
  obtain ⟨E, hE, he⟩ := lebesgue_number_lemma isCompact_univ ho
    (fun x _ ↦ mem_iUnion.mpr (hc x))
  rw [Pi.uniformity, mem_iInf_of_finite] at hE
  obtain ⟨t, ht, rfl⟩ := hE
  choose W hw hs using fun i ↦ mem_comap.mp (ht i)
  choose p hp hq h using
    fun i ↦ traverse (Prod.swap ⁻¹' W i) (symm_le_uniformity (hw i)) (a i) (b i)
  refine ⟨p, hp, hq, fun x ↦ ?_⟩
  obtain ⟨j, hj⟩ := he (fun i ↦ p i (x i)) (mem_univ _)
  refine ⟨j, mem_interior_iff_mem_nhds.mpr ?_⟩
  have he' : ∀ᶠ y in 𝓝 x, ∀ i, (p i (y i), p i (x i)) ∈ W i :=
    eventually_all.mpr fun i ↦ ((continuous_apply i).tendsto x).eventually (h i (x i))
  filter_upwards [he'] with y hy
  exact hj (mem_iInter.mpr fun i ↦ hs i (hy i))

/-- A continuous image separating all pairs of marked faces of a product of
continua has covering dimension at least the number of factors. -/
public theorem no_product {n : ℕ} {G : Type} [TopologicalSpace G] [T2Space G]
    (hG : CoveringDimLe n G) {X : Fin (n + 1) → Type}
    [∀ i, TopologicalSpace (X i)] [∀ i, T2Space (X i)]
    [∀ i, CompactSpace (X i)] [∀ i, ConnectedSpace (X i)]
    (a b : ∀ i, X i) (F : (∀ i, X i) → G) (hf : Continuous F)
    (hsep : ∀ (i : Fin (n + 1)) (x y : ∀ j, X j), x i = a i → y i = b i → F x ≠ F y) :
    False := by
  classical
  let d := n + 1
  let face (i : Fin d) (t : X i) := F '' {x | x i = t}
  have hface (i t) : IsClosed (face i t) :=
    ((isClosed_eq (continuous_apply i) continuous_const).isCompact.image hf).isClosed
  have hdis (i) : Disjoint (face i (a i)) (face i (b i)) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hsep i x y hx hy he.symm
  let U (j : Fin (d + 1)) :=
    (⋂ i : {i : Fin d // i.val = j.val}, (face i.val (a i.val))ᶜ) ∩
    (⋂ i : {i : Fin d // i.val < j.val}, (face i.val (b i.val))ᶜ)
  have ho (j : Fin (d + 1)) : IsOpen (U j) :=
    (isOpen_iInter_of_finite fun i : {i : Fin d // i.val = j.val} ↦
      (hface i.val (a i.val)).isOpen_compl).inter
      (isOpen_iInter_of_finite fun i : {i : Fin d // i.val < j.val} ↦
        (hface i.val (b i.val)).isOpen_compl)
  have hcov : (⋃ j, U j) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    let S := Finset.univ.filter fun i : Fin d ↦ x ∈ face i (b i)
    by_cases hs : S.Nonempty
    · let j := S.min' hs
      have hx : x ∈ face j (b j) := (Finset.mem_filter.mp (S.min'_mem hs)).2
      refine ⟨j.castSucc, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · rw [show i.val = j from Fin.ext i.property]
        exact fun h ↦ disjoint_left.mp (hdis j) h hx
      · intro hi
        exact (not_le.mpr (show i.val < j from i.property))
          (S.min'_le i.val (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩))
    · refine ⟨Fin.last d, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · exact False.elim (i.val.isLt.ne i.property)
      · exact fun h ↦ hs ⟨i.val, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩⟩
  obtain ⟨V, hVo, hVU, hVc, hV⟩ := TbeOp0692.small_cover hG U ho hcov
  obtain ⟨p, hp, hq, hv⟩ := sample a b (fun j ↦ F ⁻¹' V j)
    (fun j ↦ (hVo j).preimage hf) (fun x ↦ hVc (F x))
  let g (x : Fin d → unitInterval) (i : Fin d) := p i (x i)
  obtain ⟨x, hx⟩ := TbeOp0692.meet (d := d) (fun j ↦ interior (g ⁻¹' F ⁻¹' V j))
    (fun _ ↦ isOpen_interior) hv
    (fun i x hx h ↦ mem_iInter.mp (hVU _ (show x ∈ g ⁻¹' F ⁻¹' V _ from interior_subset h)).1
      ⟨i, rfl⟩ ⟨g x, by change p i (x i) = a i; rw [hx, hp], rfl⟩)
    (fun i x hx j hj h ↦ mem_iInter.mp (hVU _ (show x ∈ g ⁻¹' F ⁻¹' V _ from interior_subset h)).2
      ⟨i, hj⟩ ⟨g x, by change p i (x i) = b i; rw [hx, hq], rfl⟩)
  exact hV (F (g x)) fun i ↦ (show x ∈ g ⁻¹' F ⁻¹' V i from interior_subset (hx i))

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
