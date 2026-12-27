/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsPowers
public import TopologyByExample.Spaces.RealExtensions

/-!
# Separating rows with a countable set of columns

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DiamondRows

open Tsaban

variable {X : Set Cantor}

/-- Lindelöfness off the diagonal gives a countable set of columns
that distinguishes every two rows. -/
theorem Matching.separates (h : Matching X) :
    ∃ D : Set Ω, D.Countable ∧ Function.Injective (fun x : X ↦ fun i : D ↦ x.val i) := by
  have := h.power ℕ
  let A := {z : ℕ → X | z 0 ≠ z 1}
  let U (i : Ω) := {z : ℕ → X | (z 0).val i ≠ (z 1).val i}
  have hl := HereditarilyLindelofSpace.isLindelof A
  have hc (i : Ω) (n : ℕ) : Continuous fun z : ℕ → X ↦ (z n).val i :=
    (continuous_apply i).comp (continuous_subtypeVal.comp (continuous_apply n))
  have ha : A ⊆ ⋃ i, U i := by
    intro z hz
    by_contra hn
    exact hz (Subtype.ext (funext fun i ↦ not_not.mp fun he ↦
      hn (mem_iUnion.mpr ⟨i, he⟩)))
  obtain ⟨D, hd, hu⟩ := hl.elim_countable_subcover U
    (fun i ↦ isOpen_ne_fun (hc i 0) (hc i 1)) ha
  refine ⟨D, hd, ?_⟩
  intro x y he
  by_contra hn
  let z (n : ℕ) := if n = 0 then x else y
  have hz : z ∈ A := by simpa [A, z] using hn
  obtain ⟨i, hi, hne⟩ := mem_iUnion₂.mp (hu hz)
  exact hne (by simpa [z] using congrFun he ⟨i, hi⟩)

/-- The separating columns give a continuous injection from a countable
power into a metrizable binary cube. -/
theorem Matching.submetrizable (h : Matching X) (J : Type) [Countable J] :
    SubmetrizableSpace (J → X) := by
  obtain ⟨D, hd, hi⟩ := h.separates
  have := hd.to_subtype
  let f : (J → X) → J → D → Bool := fun z j i ↦ (z j).val i
  apply RealExtension.submetrizableSpace_of_continuous_injective (f := f)
  · exact continuous_pi fun j ↦ continuous_pi fun i ↦
      (continuous_apply i.val).comp (continuous_subtypeVal.comp (continuous_apply j))
  exact fun _ _ he ↦ funext fun j ↦ hi (congrFun he j)

namespace Construction

/-- Every countable power is submetrizable. -/
theorem submetrizable (C : Construction) (J : Type) [Countable J] :
    SubmetrizableSpace (J → C.Space) :=
  Matching.submetrizable C.matched.hasMatching J

end Construction

end TopologyByExample.DiamondRows
