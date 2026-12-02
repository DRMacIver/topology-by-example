/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointedClopenExtension
public import TopologyByExample.Theorems.ClopenBackAndForth

/-!
# Countable clopen correspondences with distinguished points

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every pair in the clopen correspondence agrees at the distinguished points. -/
def PreservesPoint (R : Set (Clopens X × Clopens Y)) (p : X) (q : Y) : Prop :=
  ∀ C ∈ R, p ∈ C.1 ↔ q ∈ C.2

/-- A pointed correspondence gives equal signatures of its distinguished points. -/
theorem PreservesPoint.signature {R : Set (Clopens X × Clopens Y)} {p : X} {q : Y}
    (h : PreservesPoint R p q) :
    signature (fun i : R ↦ i.val.1) p = signature (fun i : R ↦ i.val.2) q := by
  classical
  funext i
  change decide (p ∈ i.val.1) = decide (q ∈ i.val.2)
  exact decide_eq_decide.mpr (h i.val i.property)

/-- Adding a clopen to a countable correspondence can preserve the distinguished P-point. -/
theorem Corresponds.extend_left_pointed [CompactSpace Y] [ZeroDimensionalSpace Y]
    [T1Space Y] [PerfectSpace Y] (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    {p : X} {q : Y} (hpq : PreservesPoint R p q) (hq : SpecialPoints.IsPPoint q)
    (U : Clopens X) :
    ∃ V : Clopens Y, Corresponds (insert (U, V) R) ∧ PreservesPoint (insert (U, V) R) p q := by
  let := hc.to_subtype
  obtain ⟨V, hV, hpV⟩ := exists_matching_clopen_pointed hS hG hR.samePatterns hpq.signature hq U
  refine ⟨V, hR.insert_of_matching hV, ?_⟩
  intro C hC
  rcases mem_insert_iff.mp hC with rfl | hC
  · exact hpV
  · exact hpq C hC

/-- Swapping the two spaces also swaps the distinguished-point condition. -/
theorem PreservesPoint.swap {R : Set (Clopens X × Clopens Y)} {p : X} {q : Y}
    (h : PreservesPoint R p q) : PreservesPoint (Prod.swap '' R) q p := by
  rintro _ ⟨C, hC, rfl⟩
  exact (h C hC).symm

/-- The right extension step preserves the distinguished source P-point. -/
theorem Corresponds.extend_right_pointed [CompactSpace X] [ZeroDimensionalSpace X]
    [T1Space X] [PerfectSpace X] (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    {p : X} {q : Y} (hpq : PreservesPoint R p q) (hp : SpecialPoints.IsPPoint p)
    (V : Clopens Y) :
    ∃ U : Clopens X, Corresponds (insert (U, V) R) ∧ PreservesPoint (insert (U, V) R) p q := by
  obtain ⟨U, hU, hpU⟩ := hR.swap.extend_left_pointed hS hG (hc.image _) hpq.swap hp V
  have he : Prod.swap '' insert (V, U) (Prod.swap '' R) = insert (U, V) R := by
    rw [image_insert_eq, image_image]
    simp only [Prod.swap_prod_mk, Prod.swap_swap, image_id']
  exact ⟨U, he ▸ hU.swap, he ▸ hpU.swap⟩

/-- A countable clopen correspondence together with its distinguished-point invariant. -/
structure PointedState (p : X) (q : Y) extends State X Y where
  /-- Membership in every paired clopen agrees at the two points. -/
  preservesPoint : PreservesPoint pairs p q

namespace PointedState

variable (p : X) (q : Y)

/-- The empty pointed correspondence. -/
def empty : PointedState p q := by
  letI : Nonempty X := ⟨p⟩
  letI : Nonempty Y := ⟨q⟩
  exact ⟨State.empty, fun _ h ↦ h.elim⟩

variable {p q}

/-- Two pointed extension steps satisfy one prescribed clopen requirement on each side. -/
theorem exists_extend [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace X] [PerfectSpace Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hp : SpecialPoints.IsPPoint p) (hq : SpecialPoints.IsPPoint q)
    (S : PointedState p q) (U : Clopens X) (V : Clopens Y) :
    ∃ T : PointedState p q, S.pairs ⊆ T.pairs ∧
      (∃ W, (U, W) ∈ T.pairs) ∧ (∃ W, (W, V) ∈ T.pairs) := by
  obtain ⟨V', hV', hpV'⟩ :=
    S.corresponds.extend_left_pointed hSY hGY S.countable S.preservesPoint hq U
  obtain ⟨U', hU', hpU'⟩ :=
    hV'.extend_right_pointed hSX hGX (S.countable.insert _) hpV' hp V
  refine ⟨⟨⟨insert (U', V) (insert (U, V') S.pairs),
    (S.countable.insert _).insert _, hU'⟩, hpU'⟩, ?_, ?_, ?_⟩
  · exact (subset_insert _ _).trans (subset_insert _ _)
  · exact ⟨V', mem_insert_of_mem _ (mem_insert _ _)⟩
  · exact ⟨U', mem_insert _ _⟩

end PointedState
end TopologyByExample.ClopenPatterns
