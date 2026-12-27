/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigmaDiagonal
public import TopologyByExample.Theorems.CountableNetworkProducts
public import TopologyByExample.Theorems.TinyBundle013

/-!
# Lindelöfness of a deleted square

The deleted square projects onto any nontrivial space. In the
functionally Hausdorff case a countable subcover of the deleted
square provides a separable metrizable compression.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

/-- Lindelöfness of the complement of the diagonal in the square. -/
abbrev LindelofDeletedSquare (X : Type*) [TopologicalSpace X] : Prop :=
  IsLindelof (diagonal X)ᶜ

namespace LindelofDeletedSquare

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed embedding restricts to a closed embedding of deleted squares. -/
theorem of_closedEmbedding (h : LindelofDeletedSquare Y) {f : X → Y} (hf : IsClosedEmbedding f) :
    LindelofDeletedSquare X := by
  have he : Prod.map f f ⁻¹' (diagonal Y)ᶜ = (diagonal X)ᶜ := by
    ext p
    exact not_congr hf.injective.eq_iff
  rw [LindelofDeletedSquare, ← he]
  exact (hf.prodMap hf).isLindelof_preimage h

/-- Invariance of Lindelöfness of the deleted square. -/
theorem invariant (e : X ≃ₜ Y) : LindelofDeletedSquare X ↔ LindelofDeletedSquare Y :=
  ⟨fun h ↦ of_closedEmbedding h e.symm.isClosedEmbedding,
    fun h ↦ of_closedEmbedding h e.isClosedEmbedding⟩

/-- The projection from the deleted square of any nontrivial space is onto. -/
theorem lindelof (h : LindelofDeletedSquare X) : LindelofSpace X := by
  rcases subsingleton_or_nontrivial X with hs | hn
  · infer_instance
  have he : Prod.fst '' (diagonal X)ᶜ = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy⟩ := exists_ne x
    exact ⟨(x, y), hy.symm, rfl⟩
  exact ⟨he ▸ IsLindelof.image h continuous_fst⟩

/-- The square is Lindelöf when the deleted square is. -/
theorem square (h : LindelofDeletedSquare X) : LindelofSquare X := by
  have : LindelofSpace X := h.lindelof
  exact ⟨union_compl_self (diagonal X) ▸ isLindelof_diagonal.union h⟩

/-- A countable network makes the whole square hereditarily Lindelöf. -/
theorem of_countableNetwork [CountableNetwork X] : LindelofDeletedSquare X := by
  have : CountableNetwork (X × X) := CountableNetwork.prod
  have : HereditarilyLindelofSpace (X × X) := CountableNetwork.hereditarilyLindelof
  exact HereditarilyLindelofSpace.isLindelof _

/-- Countably many real functions separate the points. -/
theorem exists_separating [FunctionallyHausdorffSpace X] (h : LindelofDeletedSquare X) :
    ∃ F : Set C(X, ℝ), F.Countable ∧ ∀ x y : X, x ≠ y → ∃ f ∈ F, f x ≠ f y := by
  let V := fun f : C(X, ℝ) ↦ {p : X × X | f p.1 ≠ f p.2}
  have ho (f) : IsOpen (V f) :=
    isOpen_ne_fun (f.continuous.comp continuous_fst) (f.continuous.comp continuous_snd)
  obtain ⟨F, hc, hf⟩ := IsLindelof.elim_countable_subcover h V ho
    (fun p hp ↦ mem_iUnion.mpr (functionallyHausdorffSpace_iff_real.mp inferInstance p.1 p.2 hp))
  refine ⟨F, hc, fun x y he ↦ ?_⟩
  obtain ⟨f, hm, hxy⟩ := mem_iUnion₂.mp (hf (show (x, y) ∈ (diagonal X)ᶜ from he))
  exact ⟨f, hm, hxy⟩

/-- A functionally Hausdorff space with Lindelöf deleted square admits
a separable metrizable compression. -/
theorem compression [FunctionallyHausdorffSpace X] (h : LindelofDeletedSquare X) :
    SeparableCompression X := by
  obtain ⟨F, hc, hf⟩ := h.exists_separating
  let := hc.to_subtype
  let g := fun x : X ↦ fun f : F ↦ f.val x
  have hi : Injective g := by
    intro x y he
    by_contra hn
    obtain ⟨f, hm, hxy⟩ := hf x y hn
    exact hxy (congrFun he ⟨f, hm⟩)
  have hg : Continuous g := continuous_pi fun f ↦ f.val.continuous
  refine ⟨⟨induced g inferInstance, continuous_iff_le_induced.mp hg, ?_⟩⟩
  let : TopologicalSpace X := induced g inferInstance
  have he : IsEmbedding g := ⟨⟨rfl⟩, hi⟩
  have := he.isInducing.secondCountableTopology
  exact ⟨he.metrizableSpace, inferInstance⟩

end LindelofDeletedSquare

end TopologyByExample
