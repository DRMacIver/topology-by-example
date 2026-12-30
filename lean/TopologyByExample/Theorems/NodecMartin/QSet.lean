/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Martin
public import Mathlib.Topology.Bases

/-!
# Simultaneously recognizing subsets under Martin's axiom

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal SetTheory

variable {I Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y] [T1Space Y]
  {e : I → Y} {κ : Cardinal}

omit [SecondCountableTopology Y] in
/-- On a finite family of test points we can recognize any prescribed
subset by a finite union of members of the given basis. -/
theorem finite_recognizer {B : Set (Set Y)} (hb : IsTopologicalBasis B)
    (he : Injective e) (A : Set I) (F : Finset I) :
    ∃ C : Finset B, ∀ i ∈ F, i ∈ A ↔ e i ∉ ⋃ b ∈ C, b.val := by
  classical
  let S := e '' ((F : Set I) ∩ A)
  have hs : IsClosed S := ((F.finite_toSet.inter_of_left A).image e).isClosed
  let T := (F : Set I) \ A
  have ht : T.Finite := F.finite_toSet.sdiff
  have h (i : T) : e i ∈ Sᶜ := by
    rintro ⟨j, hj, he'⟩
    exact i.property.2 ((he he') ▸ hj.2)
  choose b hm hi hb' using fun i : T ↦ hb.exists_subset_of_mem_open (h i) hs.isOpen_compl
  let f : T → B := fun i ↦ ⟨b i, hm i⟩
  have : Finite T := ht.to_subtype
  let C := (finite_range f).toFinset
  refine ⟨C, fun i hif ↦ ⟨fun hia hmem ↦ ?_, fun hmem ↦ by_contra fun hia ↦ ?_⟩⟩
  · obtain ⟨d, hd, hid⟩ := mem_iUnion₂.mp hmem
    obtain ⟨j, rfl⟩ := (finite_range f).mem_toFinset.mp hd
    exact hb' j hid (mem_image_of_mem _ ⟨hif, hia⟩)
  let j : T := ⟨i, hif, hia⟩
  exact hmem (mem_iUnion₂.mpr ⟨f j, (finite_range f).mem_toFinset.mpr
    (mem_range_self j), hi j⟩)

/-- Each subset of at most κ distinct points of a second countable
T₁ space is relatively Fσ under MA(κ), with κ infinite. -/
theorem closed_cover (hm : MartinsAxiomKappa κ) (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ)
    (he : Injective e) (A : Set I) :
    ∃ C : ℕ → Set Y, (∀ n, IsClosed (C n)) ∧ ∀ i, i ∈ A ↔ ∃ n, e i ∈ C n := by
  classical
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis Y
  have : Countable B := hc.to_subtype
  let U (F : Finset B) := ⋃ b ∈ F, b.val
  have ho (F : Finset B) : IsOpen (U F) :=
    isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hb.isOpen b.property
  let ok (i : I) (_ : ℕ) (F : Finset B) := i ∈ A ↔ e i ∉ U F
  obtain ⟨f, hf⟩ := hm.eventual_choice hk hi ok (fun _ _ ↦ True)
    (fun _ m ↦ ⟨m, le_rfl, trivial⟩) (fun F G _ _ _ _ _ ↦ finite_recognizer hb he A (F ∪ G))
  refine ⟨fun n ↦ ⋂ m ≥ n, (U (f m))ᶜ, fun n ↦ isClosed_iInter fun m ↦
    isClosed_iInter fun _ ↦ (ho _).isClosed_compl, fun i ↦ ?_⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hf i)
  constructor
  · exact fun h ↦ ⟨n, mem_iInter₂.mpr fun m hmn ↦ (hn m hmn).mp h⟩
  rintro ⟨m, h⟩
  exact (hn _ (le_max_left n m)).mpr (mem_iInter₂.mp h _ (le_max_right _ _))

end TopologyByExample.NodecMartin
