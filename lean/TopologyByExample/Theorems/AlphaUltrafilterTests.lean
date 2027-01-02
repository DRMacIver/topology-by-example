/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPPlus
import all TopologyByExample.Theorems.AlphaTestKernel
import all TopologyByExample.Theorems.AlphaTests

/-!
# Countable control relative to an ultrafilter

At α₂ one list of tests covers the whole family. At α₄ we can cover it
by countably many sets outside any given ultrafilter avoiding the tests.
The latter list may depend on the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.Alpha

open Tests

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P] [SecondCountableTopology P]
  {x : X} {D : Set X} {p : Ultrafilter X}

/-- A cover adapted to a single ultrafilter at an α₄ point. -/
theorem SelectsOn.cover_away (h : SelectsOn .four x D)
    (hp : ∀ U ∈ p, U ∉ testFamily x D)
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K) (B : P → Set X)
    (ho : ∀ z ∈ D, IsOpen {q | z ∈ B q}) (hf : ∀ q, B q ∈ testFamily x D) :
    ∃ E : ℕ → Set X, (∀ n, E n ∉ p) ∧ ∀ q, ∃ n, D ∩ B q ⊆ E n := by
  apply Tests.enumerate (J := {E | E ∉ p}) (show ∅ ∉ p from empty_notMem _)
  by_contra hn
  obtain ⟨K, hk, hne, hlarge⟩ := Tests.remainder hn
  have : Nonempty K := hne.to_subtype
  have : BaireSpace K := baire K hk
  obtain ⟨v, hv, hnv⟩ := Tests.basis K
  let T (n : ℕ) := {z ∈ D | ∃ q ∈ v n, z ∈ B q.val}
  have ht (n) : T n ∈ p := by
    by_contra ht
    apply hlarge (v n) (hv.isOpen (mem_range_self n)) (hnv n) _ ⟨T n, ht, rfl⟩
    rintro _ ⟨q, hq, rfl⟩ z hz
    exact ⟨hz.1, q, hq, hz.2⟩
  let U (n : ℕ) := ⋂ j ≤ n, T j
  have hu (n) : U n ∈ p :=
    (biInter_mem (finite_Iic n)).mpr fun j _ ↦ ht j
  have hd : Antitone U := fun _ _ h _ hm ↦
    mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hm i (hi.trans h)
  obtain ⟨A, ha, -, hi, hl, hu'⟩ := h.diagonal hd fun n ↦ hp _ (hu n)
  obtain ⟨V, hV, hne, hsmall⟩ :=
    Tests.uniform (B := fun q : K ↦ B q.val) (A := A)
      (fun z hz ↦ (ho z (ha hz)).preimage continuous_subtypeVal)
      (fun q ↦ hf q.val A ha hl)
  obtain ⟨_, ⟨n, rfl⟩, -, hv'⟩ := hv.exists_nonempty_subset hne hV
  refine hi (((hu' n).union hsmall).subset fun z hz ↦ ?_)
  by_cases hm : z ∈ U n
  · obtain ⟨-, q, hq, he⟩ := mem_iInter₂.mp hm n le_rfl
    exact .inr ⟨hz, q, hv' hq, he⟩
  exact .inl ⟨hz, hm⟩

end TopologyByExample.Alpha
