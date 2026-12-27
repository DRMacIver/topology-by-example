/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Parameters
public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Integral

/-!
# Splitting simple triples at a disconnected cut

When all entries across a cut vanish, the component parameters are
integral separately. Centrality of rotations of integral parameters
likewise passes to both subfamilies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

namespace Family

variable {I : Type} (F : Family T I)

variable [Fintype I]

/-- Underlying finite diagram of the family. -/
def diagram : Diagram I where
  C := F.matrix
  diag := F.value
  off := F.nonpos
  int := F.integral
  symm := F.zero_iff
  maximum := F.maximum

/-- Every integral parameter on this family gives a central element. -/
def Detects : Prop :=
  ∀ a : I → ℝ, F.Integral (F.sum a) → ∀ g ∈ S, Commute (rotation (F.sum a).val) g

theorem detects (hf : F.Full) (hc : IsPreconnected S.carrier) : F.Detects :=
  fun _ ↦ F.central_of_full hf hc _

/-- A cut with no edges crossing it. -/
def Cut (p : I → Prop) := ∀ i j, p i → ¬ p j → F.matrix i j = 0

omit [Fintype I] in
theorem cut_not {p : I → Prop} (h : F.Cut p) : F.Cut (fun i ↦ ¬ p i) :=
  fun i j hi hj ↦ (F.zero_iff i j).mpr (h _ _ (not_not.mp hj) hi)

/-- Restriction to the chosen vertices. -/
def part (p : I → Prop) : Family T {i // p i} := F.select Subtype.val Subtype.val_injective

omit [Fintype I] in
theorem outside {p : I → Prop} [Fintype {i // p i}] (h : F.Cut p)
    (b : {i // p i} → ℝ) {i : I} (hi : ¬ p i) :
    F.α i ((F.part p).sum b) = 0 := by
  rw [sum, map_sum]
  refine Finset.sum_eq_zero (fun j _ ↦ ?_)
  rw [map_smul]
  change b j • F.matrix i j.val = 0
  rw [(F.zero_iff _ _).mpr (h _ _ j.property hi), smul_zero]

theorem detects_part {p : I → Prop} [DecidablePred p] (h : F.Cut p)
    (hf : F.Detects) : (F.part p).Detects := by
  classical
  intro b hb
  let a (i : I) := if hi : p i then b ⟨i, hi⟩ else 0
  have e : (F.part p).sum b = F.sum a := by
    unfold sum
    have hv := Fintype.sum_subtype_add_sum_subtype p (fun i ↦ a i • F.h i)
    rw [← hv]
    have hz : ∑ i : {i // ¬ p i}, a i.val • F.h i.val = 0 :=
      Finset.sum_eq_zero fun i _ ↦ by simp [a, i.property]
    rw [hz, add_zero]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [show a i.val = b i by simp [a, i.property]]
    rfl
  rw [e]
  apply hf
  rw [← e]
  intro i
  by_cases hi : p i
  · exact hb ⟨i, hi⟩
  · rw [F.outside h b hi]
    exact .zero

theorem split (p : I → Prop) [DecidablePred p] (a : I → ℝ) :
    F.sum a = (F.part p).sum (a ∘ Subtype.val) +
      (F.part (fun i ↦ ¬ p i)).sum (a ∘ Subtype.val) :=
  (Fintype.sum_subtype_add_sum_subtype p (fun i ↦ a i • F.h i)).symm

theorem integral_part {p : I → Prop} [DecidablePred p] (h : F.Cut p) (a : I → ℝ)
    (ha : F.Integral (F.sum a)) : (F.part p).Integral ((F.part p).sum (a ∘ Subtype.val)) := by
  intro i
  have he := ha i.val
  rw [F.split p, map_add, F.outside (F.cut_not h) _ (not_not.mpr i.property), add_zero] at he
  exact he

theorem cut_of_not_joined (h : ¬ F.diagram.Joined) :
    ∃ p : I → Prop, (∃ i, p i) ∧ (∃ j, ¬ p j) ∧ F.Cut p := by
  unfold Diagram.Joined at h
  push Not at h
  obtain ⟨s, hs, ht, h⟩ := h
  refine ⟨(· ∈ s), hs, ht, fun i j hi hj ↦ ?_⟩
  exact Diagram.zero_of_not_edge (D := F.diagram)
    (show i ≠ j from fun e ↦ hj (e ▸ hi)) (h i hi j hj)

end Family

end Cartan

end TopologyByExample.MaltsevCompact.Lie
