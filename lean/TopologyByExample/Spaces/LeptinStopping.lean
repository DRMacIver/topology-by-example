/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPCenters

/-!
# Choosing centres by the first successful prefix

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {X T : Type} [TopologicalSpace X]

/-- An assignment can be handled by a locally constant choice
if each point belongs to some prefix class contained in the
assigned set of one of its members. -/
theorem stopping [Nonempty X] (U : X → Set X) (a : ℕ → X → T)
    (hm : ∀ m n, m ≤ n → ∀ x y, a n x = a n y → a m x = a m y)
    (ho : ∀ n x, {y | a n y = a n x} ∈ 𝓝 x)
    (hs : ∀ x, ∃ n y, a n y = a n x ∧ ∀ z, a n z = a n x → z ∈ U y) :
    ∃ r : X → X, (∀ x, x ∈ U (r x)) ∧ (∀ x, r (r x) = r x) ∧
      ∀ x, IsOpen {y | r y = r x} := by
  classical
  let P (n : ℕ) (t : T) := ∃ y, a n y = t ∧ ∀ z, a n z = t → z ∈ U y
  choose! p hp ht using fun n t (h : P n t) ↦ h
  let N (x : X) := Nat.find (hs x)
  have hn (x) : P (N x) (a (N x) x) := Nat.find_spec (hs x)
  let r (x) := p (N x) (a (N x) x)
  have le (x y) (h : a (N x) y = a (N x) x) : N y ≤ N x :=
    Nat.find_min' (hs y) (show P (N x) (a (N x) y) from h.symm ▸ hn x)
  have common (x y) (h : a (N x) y = a (N x) x) : r y = r x := by
    have hle := le x y h
    have he := hle.antisymm (le y x (hm _ _ hle _ _ h.symm))
    unfold r
    rw [he, h]
  refine ⟨r, fun x ↦ ht _ _ (hn x) _ rfl, fun x ↦ common x _ (hp _ _ (hn x)),
    fun x ↦ isOpen_iff_mem_nhds.mpr ?_⟩
  intro y hy
  exact mem_of_superset (ho (N y) y) fun z hz ↦ (common y z hz).trans hy

/-- Any countable set of rows is exhausted by nested finite sets. -/
theorem prefixes (J : Type) [Countable J] :
    ∃ P : ℕ → Finset J, Monotone P ∧ ∀ R : Finset J, ∃ n, R ⊆ P n := by
  classical
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat J
  let h (n : ℕ) := (finite_Iic n).preimage hf.injOn
  refine ⟨fun n ↦ (h n).toFinset, fun _ _ hle _ hj ↦ ?_, fun R ↦ ⟨R.sup f, ?_⟩⟩
  · exact (h _).mem_toFinset.mpr ((show f _ ≤ _ from (h _).mem_toFinset.mp hj).trans hle)
  exact fun _ hj ↦ (h _).mem_toFinset.mpr (Finset.le_sup (f := f) hj)

end TopologyByExample.Leptin
