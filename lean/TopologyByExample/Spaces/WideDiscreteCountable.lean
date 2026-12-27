/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteSmallTests
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
import all TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems

/-!
# Countable supports for closures in products with the countable chain condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

variable {I : Type} {Y : I → Type} [∀ i, TopologicalSpace (Y i)]

/-- On a product with ccc, the closure of every open set is determined
by countably many coordinates. -/
theorem closure_support (hc : ∀ S : Set (Set (∀ i, Y i)),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    {U : Set (∀ i, Y i)} (hu : IsOpen U) :
    ∃ J : Set I, J.Countable ∧ ∀ x ∈ closure U, ∀ y,
      (∀ i ∈ J, x i = y i) → y ∈ closure U := by
  classical
  let C : Set (Set (∀ i, Y i)) :=
    {V | V ⊆ U ∧ IsOpen V ∧ ∃ F : Finset I, ∃ A, V = pi (↑F) A}
  have hs : U ⊆ ⋃₀ C := by
    intro x hx
    obtain ⟨F, A, ho, hv⟩ := isOpen_pi_iff.mp hu x hx
    refine mem_sUnion.mpr ⟨pi (↑F) A, ⟨hv, ?_, F, A, rfl⟩, fun i hi ↦ (ho i hi).2⟩
    exact isOpen_set_pi F.finite_toSet fun i hi ↦ (ho i hi).1
  obtain ⟨D, hd, hn, hh⟩ := CompactHausdorff.ccc_exists_countable_dense_subfamily hc
    (fun V hV ↦ (show V ∈ C from hV).2.1)
  have : Countable D := hn.to_subtype
  choose F A he using fun V : D ↦ (hd V.property).2.2
  let J := ⋃ V : D, (F V : Set I)
  refine ⟨J, countable_iUnion fun V ↦ (F V).finite_toSet.countable, ?_⟩
  intro x hx y h
  let g (z : ∀ i, Y i) := fun i ↦ if i ∈ J then z i else y i
  have hg : Continuous g := by
    apply continuous_pi
    intro i
    by_cases hi : i ∈ J
    · simpa only [g, ite_eq_left hi] using
        (continuous_apply i : Continuous (fun z : ∀ j, Y j ↦ z i))
    · simp only [g, ite_eq_right hi]
      exact continuous_const
  have hm : MapsTo g (⋃₀ D) U := by
    rintro z ⟨V, hv, hz⟩
    let v : D := ⟨V, hv⟩
    apply (hd hv).1
    change g z ∈ v.val
    change z ∈ v.val at hz
    rw [he v] at hz ⊢
    intro i hi
    change (if i ∈ J then z i else y i) ∈ _
    rw [ite_eq_left (show i ∈ J from mem_iUnion.mpr ⟨v, hi⟩)]
    exact hz i hi
  have hy : g x = y := funext fun i ↦ by
    by_cases hi : i ∈ J <;> simp [g, hi, h]
  rw [← hy]
  exact hm.closure hg (closure_minimal (hs.trans hh) isClosed_closure hx)

end TopologyByExample.WideDiscrete
