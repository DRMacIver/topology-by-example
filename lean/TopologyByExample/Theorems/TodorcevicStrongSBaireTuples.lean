/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSMeetingSets
public import Mathlib.Topology.Bases

/-!
# Countable ambient approximations of ordinal tuples

Finite tuples are mapped into the ordinary product of Baire spaces. Every
family has a countable subfamily whose ambient closure contains it. Fixed
finite prefixes are genuine open cylinders, so they are realized in that
countable subfamily whenever they occur in the original family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.TodorcevicStrongS

/-- Apply a Baire-space code to every coordinate of a tuple. -/
def tupleCode {ι : Type*} (u : OmegaOne → ℕ → ℕ) (x : ι → OmegaOne) : ι → ℕ → ℕ :=
  fun i ↦ u (x i)

/-- An injective code remains injective on tuples. -/
theorem injective_tupleCode {ι : Type*} {u : OmegaOne → ℕ → ℕ}
    (hu : Function.Injective u) : Function.Injective (tupleCode (ι := ι) u) := by
  intro x y h
  funext i
  exact hu (congrFun h i)

/-- Every tuple family has a countable subfamily with the same ambient closure. -/
theorem exists_countable_ambient_dense_tuples {ι : Type*} [Finite ι]
    (u : OmegaOne → ℕ → ℕ) (hu : Function.Injective u) (F : Set (ι → OmegaOne)) :
    ∃ D ⊆ F, D.Countable ∧ tupleCode u '' F ⊆ closure (tupleCode u '' D) := by
  obtain ⟨E, hEc, hEF, hFE⟩ := exists_countable_dense_subset (tupleCode u '' F)
  let D := F ∩ tupleCode u ⁻¹' E
  have hDc : D.Countable :=
    (hEc.preimage (injective_tupleCode hu)).mono inter_subset_right
  have him : tupleCode u '' D = E := by
    apply Subset.antisymm
    · rintro _ ⟨x, hx, rfl⟩
      exact hx.2
    · intro y hy
      obtain ⟨x, hx, rfl⟩ := hEF hy
      exact ⟨x, ⟨hx, hy⟩, rfl⟩
  exact ⟨D, inter_subset_left, hDc, him.symm ▸ hFE⟩

/-- The open set of tuples with prescribed finite coordinate prefixes. -/
def prefixBox {ι : Type*} (m : ι → ℕ) (t : ∀ i, Fin (m i) → ℕ) :
    Set (ι → ℕ → ℕ) := ⋂ i, ⋂ k : Fin (m i), {y | y i k = t i k}

/-- Membership in a prefix box is precisely agreement with all prescribed prefixes. -/
theorem mem_prefixBox {ι : Type*} (m : ι → ℕ) (t : ∀ i, Fin (m i) → ℕ)
    (y : ι → ℕ → ℕ) : y ∈ prefixBox m t ↔ ∀ i, ∀ k : Fin (m i), y i k = t i k := by
  simp only [prefixBox, mem_iInter, mem_ofPred_eq]

/-- A finite tuple of finite prefixes defines an open subset of the ordinary Baire product. -/
theorem isOpen_prefixBox {ι : Type*} [Finite ι]
    (m : ι → ℕ) (t : ∀ i, Fin (m i) → ℕ) : IsOpen (prefixBox m t) := by
  apply isOpen_iInter_of_finite
  intro i
  apply isOpen_iInter_of_finite
  intro k
  have hc : Continuous (fun y : ι → ℕ → ℕ ↦ y i k.val) :=
    (continuous_apply k.val).comp (continuous_apply i)
  exact (isOpen_discrete ({t i k} : Set ℕ)).preimage hc

/-- Every prefix box through an ambient closure point meets the original tuple family. -/
theorem exists_tuple_prefix_of_mem_closure {ι : Type*} [Finite ι]
    (u : OmegaOne → ℕ → ℕ) {D : Set (ι → OmegaOne)} {x : ι → OmegaOne}
    (hx : tupleCode u x ∈ closure (tupleCode u '' D))
    (m : ι → ℕ) (t : ∀ i, Fin (m i) → ℕ)
    (hprefix : ∀ i, ∀ k : Fin (m i), u (x i) k = t i k) :
    ∃ d ∈ D, ∀ i, ∀ k : Fin (m i), u (d i) k = t i k := by
  obtain ⟨y, hy, d, hd, rfl⟩ := mem_closure_iff.1 hx (prefixBox m t)
    (isOpen_prefixBox m t) ((mem_prefixBox m t _).2 hprefix)
  exact ⟨d, hd, (mem_prefixBox m t _).1 hy⟩

end TopologyByExample.TodorcevicStrongS
