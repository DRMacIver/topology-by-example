/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeChain
public import TopologyByExample.Theorems.SparseCubeRestriction
public import TopologyByExample.Theorems.SparseCubeProximal

/-!
# Countably closed covers on Lindelöf subspaces of Σ-products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

open ChainBounds

variable {X D Y : Type} {P : Type*} [Preorder P] [TopologicalSpace X]
    [TopologicalSpace Y] [Zero Y]

omit [Preorder P] in
/-- A countable support misses some increment of an uncountable chain. -/
theorem misses_increment (f : OmegaOne → Entry P D) {A : Set D} (ha : A.Countable) :
    ∃ a, ∀ d ∈ (f a).2.val, d ∈ A → d ∈ ⋃ i : Iio a, (f i.val).2.val := by
  by_contra! h
  choose d hd ha' hn using h
  have sep {a b : OmegaOne} (hab : a < b) : d a ≠ d b := by
    intro he
    exact hn b (mem_iUnion.mpr ⟨⟨a, hab⟩, he ▸ hd a⟩)
  have hi : Injective d := by
    intro a b he
    rcases lt_trichotomy a b with h | h | h
    · exact (sep h he).elim
    · exact h
    exact (sep h he.symm).elim
  exact not_countable_univ ((ha.preimage hi).mono fun a _ ↦ ha' a)

namespace Model

variable [SecondCountableTopology Y] {M : Model X D Y}
    {U : P → Set X}

/-- Cover the part in S, then enlarge S by countably many coordinates.
The resulting condition covers every point whose support misses the increment. -/
theorem cover_step (ht : M.Truncates) (h : ChainBounds P)
    (hm : Monotone U) (ho : ∀ p, IsOpen (U p)) (hd : ∀ p x, ∃ q ≥ p, x ∈ U q)
    (p : P) (S : Set D) (hs : S.Countable) :
    ∃ u : Entry P D, p ≤ u.1 ∧
      ∀ x, (∀ d ∈ u.2.val, d ∈ support (M.f x) → d ∈ S) → x ∈ U u.1 := by
  have := M.part_second hs
  let V (q : P) := (Subtype.val : M.part S → X) ⁻¹' U q
  obtain ⟨q, hq, hv⟩ := h.second (U := V) (fun _ _ hab ↦ preimage_mono (hm hab))
    (fun a ↦ (ho a).preimage continuous_subtypeVal) (fun a z ↦ hd a z.val) p
  obtain ⟨T, hc, he⟩ := M.fewer_tests hs (ho q) (fun z hz ↦ hv ⟨z, hz⟩)
  refine ⟨⟨q, T, hc⟩, hq, fun x hx ↦ ?_⟩
  obtain ⟨z, hz⟩ := ht x S
  have hh : z ∈ M.part S := by
    change support (M.f z) ⊆ S
    rw [hz]
    exact support_indicator_subset
  refine he z hh x fun d hd ↦ ?_
  rw [hz]
  by_cases hy : d ∈ S
  · exact (indicator_of_mem hy _).symm
  rw [indicator_of_notMem hy]
  exact by_contra fun hn ↦ hy (hx d hd hn)

/-- The open-cover criterion for countably closed forcing, stated in the ground model.
Every open in the family is secured by a condition, and above each condition
every point can be covered. One condition suffices to cover the entire space. -/
theorem closed_cover [LindelofSpace X] (ht : M.Truncates) (h : ChainBounds P)
    (hm : Monotone U) (ho : ∀ p, IsOpen (U p)) (hd : ∀ p x, ∃ q ≥ p, x ∈ U q) :
    ∃ q, U q = univ := by
  obtain ⟨f, hf, hg⟩ := h.recursion
    (fun S (u : Entry P D) ↦ ∀ x, (∀ d ∈ u.2.val, d ∈ support (M.f x) → d ∈ S) →
      x ∈ U u.1) (cover_step ht h hm ho hd)
  have hc : univ ⊆ ⋃ a, U (f a).1 := by
    intro x _
    obtain ⟨a, ha⟩ := misses_increment f (M.small x)
    exact mem_iUnion.mpr ⟨a, hg a x ha⟩
  obtain ⟨B, hb, he⟩ := isLindelof_univ.elim_countable_subcover
    (fun a ↦ U (f a).1) (fun _ ↦ ho _) hc
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hb
  refine ⟨(f a).1, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨b, hB, hx⟩ := mem_iUnion₂.mp (he (mem_univ x))
  exact hm (hf (ha hB)) hx

end Model

end TopologyByExample.SparseCube
