/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Homeomorphic
public import TopologyByExample.Theorems.AlphaBranch.Deletions
import TopologyByExample.Theorems.HurewiczSelection
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Persistence after label deletion and relabelling

Borel maps to Baire space extend across any subspace inclusion.
Consequently α₁ passes to all subfamilies. For α₂ the corresponding
condition after all deletions is λ′. Allowing homeomorphic relabelling
after deletion gives exactly hereditary Hurewicz selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

open SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Extend a Borel map to Baire space along an inducing map. No
measurability assumption on the subspace is needed. -/
theorem extend_borel {p : X → Y} (hp : IsInducing p)
    {f : X → ℕ → ℕ} (hf : Measurable[borel X, borel _] f) :
    ∃ g : Y → ℕ → ℕ, Measurable[borel Y, borel _] g ∧ ∀ x, g (p x) = f x := by
  classical
  let : MeasurableSpace X := borel X
  let : MeasurableSpace Y := borel Y
  have hb : borel X ≤ MeasurableSpace.comap p (borel Y) := by
    apply MeasurableSpace.generateFrom_le
    intro U hu
    obtain ⟨V, hv, rfl⟩ := hp.isOpen_iff.mp hu
    exact ⟨V, MeasurableSpace.measurableSet_generateFrom hv, rfl⟩
  rw [← BorelSpace.measurable_eq (α := ℕ → ℕ)] at hf
  have hc (n k : ℕ) : ∃ U : Set Y, MeasurableSet U ∧ p ⁻¹' U = {x | f x n = k} :=
    hb _ ((measurable_pi_iff.mp hf n) (measurableSet_singleton k))
  choose U hm he using hc
  let V (n k) := U n k ∪ (⋃ j, U n j)ᶜ
  have hv (n) (y : Y) : ∃ k, y ∈ V n k := by
    by_cases hy : y ∈ ⋃ j, U n j
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hy
      exact ⟨k, .inl hk⟩
    exact ⟨0, .inr hy⟩
  refine ⟨fun y n ↦ Nat.find (hv n y), ?_, fun x ↦ funext fun n ↦ ?_⟩
  · rw [← BorelSpace.measurable_eq (α := ℕ → ℕ)]
    exact Measurable.of_eval fun n ↦ measurable_find (hv n) fun k ↦
      (hm n k).union (MeasurableSet.iUnion (hm n)).compl
  rcases Nat.find_spec (hv n (p x)) with h | h
  · exact (show f x n = _ from (he n _).subset h).symm
  exact (h (mem_iUnion.mpr ⟨f x n,
    (he n _).symm.subset (show x ∈ {z | f z n = f x n} from rfl)⟩)).elim

/-- Removing any labels preserves α₁ for branch compactifications. -/
theorem one_subfamily {Z : Set Bits} (h : Space .one (branches T).compactum) (hs : Z ⊆ T) :
    Space .one (branches Z).compactum := by
  refine one_iff_borel.mpr fun f hf ↦ ?_
  let p (x : Z) : T := ⟨x, hs x.property⟩
  have hp : IsInducing p :=
    (IsInducing.subtypeVal (t := T)).of_comp_iff.mp (IsInducing.subtypeVal (t := Z))
  obtain ⟨g, hg, he⟩ := extend_borel hp hf
  exact (one_iff_borel.mp h g hg).mono (range_subset_iff.mpr fun x ↦ ⟨p x, he x⟩)

/-- An arbitrary continuous image of a hereditarily Hurewicz
subspace is again hereditarily Hurewicz. -/
theorem hereditary_hurewicz_image {S : Set X}
    (h : ∀ D ⊆ S, Hurewicz D) {g : S → Y} (hg : Continuous g) :
    ∀ D ⊆ range g, Hurewicz D := by
  intro D hd
  let V := g ⁻¹' D
  let j (x : V) : X := x.val.val
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hv : Hurewicz V := (Hurewicz.invariant hj.toHomeomorph).mpr
    (h _ (range_subset_iff.mpr fun x ↦ x.val.property))
  let p (x : V) : D := ⟨g x.val, x.property⟩
  have hc : Continuous p := (hg.comp continuous_subtypeVal).subtype_mk _
  refine hv.image hc fun y ↦ ?_
  obtain ⟨x, hx⟩ := hd y.property
  exact ⟨⟨x, show g x ∈ D from hx.symm ▸ y.property⟩, Subtype.ext hx⟩

/-- All hereditarily Hurewicz sets of labels are λ′. -/
theorem lambdaPrime_of_hereditary_hurewicz (h : ∀ D ⊆ T, Hurewicz D) :
    LambdaPrime T := by
  refine lambdaPrime_iff_gdelta.mpr fun C hc ↦ ?_
  obtain ⟨G, hg, hs, hd⟩ := external_of_hurewicz (h (T \ C) sdiff_subset) C hc
    disjoint_sdiff_right
  exact ⟨G, hg, hs, fun x hx h' ↦ by_contra fun hn ↦ disjoint_left.mp hd h' ⟨hx, hn⟩⟩

/-- The hereditary Hurewicz property is exactly α₂ on branches
after arbitrary deletions and continuous relabellings. -/
theorem hereditary_hurewicz_iff :
    (∀ D ⊆ T, Hurewicz D) ↔
      ∀ D ⊆ T, ∀ g : D → Bits, Continuous g → Space .two (branches (range g)).compactum := by
  constructor
  · intro h D hd g hg
    exact two_of_lambdaPrime (lambdaPrime_of_hereditary_hurewicz
      (hereditary_hurewicz_image (fun E he ↦ h E (he.trans hd)) hg))
  intro h D hd
  refine hurewicz_of_homeomorphic_two fun Y e ↦ ?_
  have h' := h D hd _ (continuous_subtypeVal.comp e.continuous)
  rwa [range_comp, e.surjective.range_eq, image_univ, Subtype.range_coe] at h'

end TopologyByExample.Alpha.Branch
