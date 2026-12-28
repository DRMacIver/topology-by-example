/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CodedRightRay
public import TopologyByExample.Theorems.LindelofPowers
import Mathlib.Order.WellQuasiOrder
import Mathlib.Data.Fintype.Basic

/-!
# A Lindelöf countable power of the coded right rays

There are countably many ordinary basic open sets for the sequences of codes.
Within each one, finitely many tail bounds per sequence can be reduced to finitely
many tuples of bounds by the well-quasi-ordering of each finite power of ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CodedRightRay

private theorem finite_min {Y I : Type*} [Finite I] (f : Y → I → OmegaOne) :
    ∃ F : Finset Y, ∀ y, ∃ x ∈ F, f x ≤ f y := by
  by_contra! hn
  obtain ⟨g, -, hg⟩ := exists_seq_of_forall_finset_exists (fun _ : Y ↦ True)
    (fun x y ↦ ¬f x ≤ f y) fun F _ ↦ by
      obtain ⟨y, hy⟩ := hn F
      exact ⟨y, trivial, hy⟩
  obtain ⟨i, j, hij, hij'⟩ := wellQuasiOrdered_le (fun k ↦ f (g k))
  exact hg i j hij hij'

private abbrev Key := Finset ℕ × (countableBasis (ℕ → ℝ))

private theorem basic_box {U : Set (ℕ → Space)} (ho : IsOpen U)
    {z : ℕ → Space} (hz : z ∈ U) :
    ∃ (K : Key) (a : ℕ → OmegaOne), (code ∘ z) ∈ K.2.val ∧
      (∀ i ∈ K.1, z i ∈ tail (a i)) ∧
      ∀ w : ℕ → Space, (code ∘ w) ∈ K.2.val → (∀ i ∈ K.1, w i ∈ tail (a i)) → w ∈ U := by
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp ho z hz
  choose! a W hW hz' ha ht using fun i hi ↦ (hv i hi).1 _ (hv i hi).2
  have hwo := isOpen_set_pi (s := W) F.finite_toSet hW
  obtain ⟨B, hB, hzB, hsub⟩ := (isBasis_countableBasis (ℕ → ℝ)).exists_subset_of_mem_open
    (show code ∘ z ∈ Set.pi (↑F) W from fun i hi ↦ hz' i hi) hwo
  exact ⟨⟨F, B, hB⟩, a, hzB, ha, fun _ hw hw' ↦
    hs fun i hi ↦ ht i hi ⟨hw' i hi, hsub hw i hi⟩⟩

/-- A product basis with finitely many ordinal restrictions gives countable subcovers. -/
theorem powerfullyLindelof : PowerfullyLindelof Space := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  choose p hp using fun z : ℕ → Space ↦ mem_iUnion.mp (hc (mem_univ z))
  choose K a hz ha hsub using fun z ↦ basic_box (ho (p z)) (hp z)
  let G (k : Key) := {z | K z = k}
  choose F hF using fun k : Key ↦
    finite_min fun z : G k ↦ fun i : k.1 ↦ a z.val i.val
  let P (k : Key) := (fun z : G k ↦ p z.val) '' (↑(F k) : Set (G k))
  have : Countable (countableBasis (ℕ → ℝ)) := (countable_countableBasis _).to_subtype
  refine ⟨⋃ k, P k, countable_iUnion fun k ↦
    ((F k).finite_toSet.image _).countable, fun w _ ↦ ?_⟩
  obtain ⟨z, hzF, hle⟩ := hF (K w) ⟨w, rfl⟩
  refine mem_biUnion (show p z.val ∈ ⋃ k, P k from
    mem_iUnion.mpr ⟨K w, z, hzF, rfl⟩) (hsub z.val w ?_ ?_)
  · rw [show K z.val = K w from z.property]
    exact hz w
  intro i hi
  rw [show K z.val = K w from z.property] at hi
  exact tail_anti (hle ⟨i, hi⟩) (ha w i hi)

end TopologyByExample.CodedRightRay
