/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCombineNetworks
public import TopologyByExample.Theorems.WeakProductMonolithicity

/-!
# Monotone κ-monolithicity of weak products

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

open Cardinal

variable {Y : Type} {κ : Cardinal.{0}}

/-- The assigned family is an external network on the closure,
is monotone, and commutes with increasing unions of length at most κ. -/
def MonolithicAt (κ : Cardinal.{0}) (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ O : Set Y → Set (Set Y),
    (∀ A : Set Y, #A ≤ κ → #(O A) ≤ #A * ℵ₀ ∧
      ∀ x ∈ closure A, ∀ U : Set Y, IsOpen U → x ∈ U → ∃ P ∈ O A, x ∈ P ∧ P ⊆ U) ∧
    (∀ A B : Set Y, #B ≤ κ → A ⊆ B → O A ⊆ O B) ∧ PreservesChains κ O

variable [TopologicalSpace Y]

theorem selector_iff (hk : ℵ₀ ≤ κ) : MonolithicAt κ Y ↔ Selectors (fun A : Set Y ↦ #A ≤ κ) := by
  constructor
  · rintro ⟨O, ho, -, hc⟩
    have he (F : Set Y) (hf : F.Finite) (h : #F ≤ κ) : (O F).Countable := by
      have := hf.to_subtype
      exact Cardinal.le_aleph0_iff_set_countable.mp ((ho F h).1.trans
        ((mul_le_mul_left mk_lt_aleph0.le ℵ₀).trans_eq aleph0_mul_aleph0))
    refine ⟨O, fun F hf ↦ he F hf (hf.countable.le_aleph0.trans hk), ?_⟩
    intro A ha x hx U hu hm
    obtain ⟨P, hp, hx', hs⟩ := (ho A ha).2 x hx U hu hm
    obtain ⟨F, hf, hff, hp'⟩ := finite_witness hc ha hp
    exact ⟨F, hf, hff, P, hp', hx', hs⟩
  rintro ⟨N, hn, he⟩
  refine ⟨collect N, fun A ha ↦ ⟨collect_bound N hn A, ?_⟩, fun _ _ _ h ↦
    collect_mono N h, collect_chains N⟩
  intro x hx U hu hm
  obtain ⟨F, hf, hff, P, hp, hx', hs⟩ := he A ha x hx U hu hm
  exact ⟨P, ⟨closure_nonempty_iff.mp ⟨x, hx⟩, F, hf, hff, hp⟩, hx', hs⟩

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

/-- If all factors are monotonically κ-monolithic, so is the weak product. -/
theorem monolithic_at [∀ i, T1Space (X i)] (hk : ℵ₀ ≤ κ)
    (h : ∀ i, MonolithicAt κ (X i)) :
    MonolithicAt κ (Space b) :=
  (selector_iff hk).mpr (restricted fun i ↦ (selector_iff hk).mp (h i))

end TopologyByExample.WeakProduct
