/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Space

/-!
# The first power that fails to be Lindelöf

The projected words omit the all-zero word at every coordinate
below the common height. Above a given tuple of points, joint
markings produce all-zero coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I : Type} {n : ℕ}

namespace Family

variable (P : Family I)

/-- Each bit of the common binary code is continuous on the sum. -/
theorem continuous_bit (a : OmegaOne) : Continuous (fun x ↦ P.code x a) :=
  continuous_sigma_iff.mpr fun i ↦ (continuous_apply a).comp (P.part i).continuous_code

/-- Every finite tuple of points has a bit where all entries are zero. -/
theorem zero_word {J : Type} [Finite J] (x : J → P.X) :
    ∃ a, ∀ j, P.code (x j) a = false := by
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable (countable_range (P.rank ∘ x))
  let v : Node := (levels.symm (Order.succ b),0)
  obtain ⟨a,ha,he⟩ := P.fresh (fun _ ↦ v) b
  have h (y : P.X) (hy : P.rank y ≤ b) : P.code y a = false := by
    obtain ⟨i,y⟩ := y
    change (P.part i).tree.height y ≤ b at hy
    have hm : (P.part i).mark a = P.pt i v := by
      change P.pt i (P.marks a i) = _
      rw [he]
    have hn : (P.part i).mark a ≠ y := by
      intro e
      rw [← e,hm,P.pt_height] at hy
      exact (Order.lt_succ b).not_ge ((levels.apply_symm_apply _).symm.le.trans hy)
    unfold code Data.code Data.bit
    rw [ite_eq_right (hy.trans ha).not_gt]
    rw [decide_eq_false_iff_not]
    exact hn
  exact ⟨a,fun j ↦ h _ (hb (mem_range_self j))⟩

/-- With one point from every projection, countably many bit
positions can all avoid the zero word. -/
theorem avoid {S : Set OmegaOne} (hs : S.Countable) :
    ∃ x : I → P.X, ∀ a ∈ S, ∃ i, P.code (x i) a = true := by
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable hs
  let u : Node := (levels.symm (Order.succ b),0)
  refine ⟨fun i ↦ ⟨i,P.pt i u⟩,fun a ha ↦ ?_⟩
  have hi : a < levels u.1 :=
    (hb ha).trans_lt ((Order.lt_succ _).trans_eq (levels.apply_symm_apply _).symm)
  obtain ⟨i,he⟩ := P.omitted (ProjectiveParity.label P.rows u a)
  exact ⟨i,(P.cone_bit (P.mem_cone i (Le.refl u)) hi).trans he⟩

/-- The power indexed by all the summands is not Lindelöf. -/
theorem negative [Finite I] : ¬ LindelofSpace (I → P.X) := by
  intro h
  let U (a : OmegaOne) := ⋂ i : I,
    (fun x : I → P.X ↦ P.code (x i) a) ⁻¹' {false}
  have ho (a) : IsOpen (U a) := isOpen_iInter_of_finite fun i ↦
    (isOpen_discrete _).preimage ((P.continuous_bit a).comp (continuous_apply i))
  have hc : univ ⊆ ⋃ a, U a := by
    intro x _
    obtain ⟨a,ha⟩ := P.zero_word x
    exact mem_iUnion.mpr ⟨a,mem_iInter.mpr ha⟩
  obtain ⟨S,hs,hcov⟩ := isLindelof_univ.elim_countable_subcover U ho hc
  obtain ⟨x,hx⟩ := P.avoid hs
  obtain ⟨a,ha,hm⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  obtain ⟨i,hi⟩ := hx a ha
  exact Bool.false_ne_true ((show P.code (x i) a = false from mem_iInter.mp hm i).symm.trans hi)

end Family

end TopologyByExample.ProjectivePowers
