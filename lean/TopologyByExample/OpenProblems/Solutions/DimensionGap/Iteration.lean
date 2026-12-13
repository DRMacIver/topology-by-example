/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.ClopenLimit
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.CubePieces
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Intervals

/-!
# Lifting the cube one sequence at a time

Pull back each sequence of supports to the space reached so far. After the
corresponding extension, its relative clopen cuts lift to unions of clopen
sets, a property preserved by subsequent pullbacks. Two sequences for each
coordinate suffice to give the final space a clopen basis. Throughout the
iteration the finite cover by spaces with discrete codes also persists.
For the lower bound we allow a fixed auxiliary factor `Z` in the product.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

/-- One lifting step. -/
def LiftStep (Z : Type) [TopologicalSpace Z] : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [MetrizableSpace X] (U : ℕ → Set X),
    (∀ n, IsOpen (U n)) →
      (∀ i j, i < j → Disjoint (frontier (U i)) (closure (U j))) →
        ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : MetrizableSpace Y) (p : Y → X),
          Continuous p ∧ RelativeClopens p ∧
          (∀ n V W, IsOpen V → IsOpen W → Disjoint V W → V ∪ W = U n →
            ∀ y, p y ∈ V → ∃ S, IsClopen S ∧ y ∈ S ∧ S ⊆ p ⁻¹' V) ∧
          (∀ d, CoveringDimLe d (Y × Z) → CoveringDimLe d (X × Z)) ∧
          (∀ m, CodedCover X m → CodedCover Y m)

variable {Z : Type} [TopologicalSpace Z]

private theorem lift_finset (step : LiftStep Z)
    {I X : Type} [TopologicalSpace X] [MetrizableSpace X] (U : I → ℕ → Set X)
    (ho : ∀ a n, IsOpen (U a n))
    (hd : ∀ a i j, i < j → Disjoint (frontier (U a i)) (closure (U a j))) (s : Finset I) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : MetrizableSpace Y) (p : Y → X),
      Continuous p ∧ RelativeClopens p ∧
      (∀ a ∈ s, ∀ n V W, IsOpen V → IsOpen W → Disjoint V W → V ∪ W = U a n →
        ∀ y, p y ∈ V → ∃ S, IsClopen S ∧ y ∈ S ∧ S ⊆ p ⁻¹' V) ∧
      (∀ d, CoveringDimLe d (Y × Z) → CoveringDimLe d (X × Z)) ∧
      (∀ m, CodedCover X m → CodedCover Y m) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨X, inferInstance, inferInstance, id, continuous_id, relativeClopens_id,
      fun a ha ↦ (Finset.notMem_empty a ha).elim, fun _ h ↦ h, fun _ ↦ id⟩
  | @insert a s _ ih =>
    obtain ⟨Y, _, _, p, hp, hr, hcuts, hdim, hcode⟩ := ih
    obtain ⟨Y', _, _, q, hq, hs, hnew, hdim', hcode'⟩ := step Y (fun n ↦ p ⁻¹' U a n)
      (fun n ↦ (ho a n).preimage hp) (fun i j hij ↦
        ((hd a i j hij).preimage p).mono (hp.frontier_preimage_subset _)
          (hp.closure_preimage_subset _))
    refine ⟨Y', inferInstance, inferInstance, p ∘ q, hp.comp hq, hr.comp hs hq, ?_,
      fun d h ↦ hdim d (hdim' d h), fun m ↦ hcode' m ∘ hcode m⟩
    intro b hb n V W hv hw hvw he z hz
    rcases Finset.mem_insert.mp hb with rfl | hb
    · exact hnew n (p ⁻¹' V) (p ⁻¹' W) (hv.preimage hp) (hw.preimage hp) (hvw.preimage p)
        (by rw [← preimage_union, he]) z hz
    · obtain ⟨S, hS, hzS, hsub⟩ := hcuts b hb n V W hv hw hvw he (q z) hz
      exact ⟨q ⁻¹' S, hS.preimage hq, hzS, preimage_mono hsub⟩

/-- Replace the cube in a product by a metrizable space with a clopen basis
without decreasing the covering dimension of the product. -/
theorem exists_cube_lift (step : LiftStep Z) (k : ℕ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), MetrizableSpace Y ∧ SmallInductiveDimLe 0 Y ∧
      CodedCover Y (k + 1) ∧
      ∀ d, CoveringDimLe d (Y × Z) → CoveringDimLe d ((Fin k → unitInterval) × Z) := by
  obtain ⟨U, ho, hd, hsep⟩ := exists_interval_system
  let e (i : Fin k) (x : Fin k → unitInterval) := x i
  have hc (i : Fin k) : Continuous (e i) := continuous_apply i
  let B (a : Fin k × Bool) (n : ℕ) := e a.1 ⁻¹' U a.2 n
  obtain ⟨Y, _, _, p, -, hr, hcuts, hdim, hcode⟩ := lift_finset step B
    (fun a n ↦ (ho a.2 n).preimage (hc a.1))
    (fun a i j hij ↦ ((hd a.2 i j hij).preimage (e a.1)).mono
      ((hc a.1).frontier_preimage_subset _) ((hc a.1).closure_preimage_subset _)) Finset.univ
  refine ⟨Y, inferInstance, inferInstance, smallInductiveDimLe_zero_of_separates hr ?_,
    hcode _ (cube_pieces k), hdim⟩
  intro y x hxy
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hxy
  obtain ⟨b, n, V, W, hv, hw, hvw, he, hy, hx⟩ := hsep _ _ hi
  obtain ⟨S, hS, hyS, hsub⟩ := hcuts (i, b) (Finset.mem_univ _) n (e i ⁻¹' V) (e i ⁻¹' W)
    (hv.preimage (hc i)) (hw.preimage (hc i)) (hvw.preimage (e i))
    (by rw [← preimage_union, he]) y hy
  exact ⟨S, e i ⁻¹' V, hS, hyS, hsub, fun hx' ↦ hx ((hc i).closure_preimage_subset V hx')⟩

end TopologyByExample.OpenProblems.DimensionGap
