/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Grid.Models
public import TopologyByExample.Theorems.AlphaProductsBound
import all TopologyByExample.Theorems.AlphaProductsBound
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Realising convergence tests in products

The default value in a coordinate need only have a neighbourhood
missing some other value. Neither separation nor uniformity of the
factors is required.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Grid

open CardinalCharacteristics

open TopologicalSpace

variable {R I K : Type} {Y : K → Type*} [∀ i, TopologicalSpace (Y i)]
  [Nonempty (∀ i, Y i)]

/-- Realise each test in one coordinate of a product. Extra singleton
tests separate all the grid points. -/
theorem models_pi [Nonempty R] (E : I → Set (R × ℕ))
    (hc : #(I ⊕ (R × ℕ)) ≤ #{i : K | NontrivialTopology (Y i)}) :
    ∃ (x : ∀ i, Y i) (p : R × ℕ → ∀ i, Y i), Models x p E := by
  classical
  obtain ⟨e⟩ := hc
  let j (i : I ⊕ (R × ℕ)) := (e i).val
  have hj : Injective j := Subtype.val_injective.comp e.injective
  let q := invFun j
  have hq : LeftInverse q j := leftInverse_invFun hj
  let F : I ⊕ (R × ℕ) → Set (R × ℕ) := Sum.elim E fun a ↦ {a}
  obtain ⟨y⟩ := ‹Nonempty (∀ i, Y i)›
  choose a b V hb ha using fun i ↦ two_values (y i)
  let p (z : R × ℕ) (i : K) := if z ∈ F (q i) then a i else b i
  have test (z : R × ℕ) (t : I ⊕ (R × ℕ)) :
      p z (j t) ∉ V (j t) ↔ z ∈ F t := by
    simp only [p, hq t]
    split
    · exact iff_of_true (ha _ (e t).property) (by assumption)
    exact iff_of_false (not_not.mpr (mem_of_mem_nhds (hb _))) (by assumption)
  have hp : Injective p := by
    intro z w h
    have hm := (test z (.inr z)).mpr (show z ∈ ({z} : Set (R × ℕ)) from rfl)
    rw [h] at hm
    exact Eq.symm ((test w (.inr z)).mp hm)
  refine ⟨b, p, hp, fun A ↦ ⟨?_, ?_⟩⟩
  · intro h t
    let i := j (.inl t)
    have hv : eval i ⁻¹' V i ∈ 𝓝 b := (continuous_apply i).continuousAt (hb i)
    refine ((h _ hv).preimage hp.injOn).subset fun z hz ↦ ?_
    exact ⟨mem_image_of_mem p hz.1, (test z (.inl t)).mpr hz.2⟩
  intro h
  have fin (t) : (A ∩ F t).Finite := by
    cases t with
    | inl i => exact h i
    | inr z => exact (finite_singleton z).subset inter_subset_right
  apply converges_pi
  intro i U hu
  refine ((fin (q i)).image p).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
  refine ⟨z, ⟨hz, of_not_not fun hh ↦ hn ?_⟩, rfl⟩
  change p z i ∈ U
  rw [show p z i = b i from ite_eq_right hh]
  exact mem_of_mem_nhds hu

/-- A nonempty product with at least 𝔟 non-indiscrete factors can
model any family of at most 𝔟 tests on a countable grid. -/
theorem models_large_pi [Nonempty R] [Countable R] (E : I → Set (R × ℕ))
    (hi : #I ≤ boundingNumber)
    (hc : boundingNumber ≤ #{i : K | NontrivialTopology (Y i)}) :
    ∃ (x : ∀ i, Y i) (p : R × ℕ → ∀ i, Y i), Models x p E := by
  apply models_pi
  have hb := aleph0_lt_boundingNumber.le
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hi (mk_le_aleph0.trans hb)).trans ((add_eq_self hb).le.trans hc)

end TopologyByExample.Alpha.Transversal.Grid
