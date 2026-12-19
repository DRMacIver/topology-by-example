/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Theorems.InfinitePermutation
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Homeomorphism-group values of the ultrafilter topology on `ℕ`

In the ultrafilter topology on `ℕ` (open sets: the members of an ultrafilter, and `∅`) every
permutation fixing each point of a member of the ultrafilter is a homeomorphism. One of the even
and the odd numbers is such a member, and the permutations of the other (infinite) half give an
uncountable, non-torsion homeomorphism group.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample

namespace UltrafilterTopology

variable {F : Ultrafilter ℕ}

/-- A map fixing every point of a member of the ultrafilter is continuous. -/
theorem continuous_of_eqOn {σ : UltrafilterTopology F → UltrafilterTopology F}
    {A : Set (UltrafilterTopology F)} (hA : A ∈ filter F) (hfix : ∀ x ∈ A, σ x = x) :
    Continuous σ := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff.2 ?_
  rcases isOpen_iff.1 hU with hU | rfl
  · refine Or.inl (Filter.mem_of_superset (Filter.inter_mem hU hA) fun x hx ↦ ?_)
    rw [mem_preimage, hfix x hx.2]
    exact hx.1
  · exact Or.inr (preimage_empty)

/-- A permutation fixing every point of a member of the ultrafilter, as a homeomorphism. -/
def homeomorphOfPerm (σ : Equiv.Perm (UltrafilterTopology F)) {A : Set (UltrafilterTopology F)}
    (hA : A ∈ filter F) (hfix : ∀ x ∈ A, σ x = x) :
    UltrafilterTopology F ≃ₜ UltrafilterTopology F where
  toEquiv := σ
  continuous_toFun := continuous_of_eqOn hA hfix
  continuous_invFun := continuous_of_eqOn hA fun x hx ↦ by
    change σ.symm x = x
    rw [Equiv.symm_apply_eq]
    exact (hfix x hx).symm

/-- Some infinite set has its complement in the ultrafilter. -/
theorem exists_infinite_compl_mem :
    ∃ Z : Set (UltrafilterTopology F), Z.Infinite ∧ Zᶜ ∈ filter F := by
  let E : Set (UltrafilterTopology F) := equivNat F ⁻¹' {n | Even n}
  have hE : E.Infinite := infinite_of_injective_forall_mem (f := fun n ↦ (equivNat F).symm (2 * n))
    (fun a b h ↦ by simpa using h) fun n ↦ by simp [E]
  have hO : Eᶜ.Infinite :=
    infinite_of_injective_forall_mem (f := fun n ↦ (equivNat F).symm (2 * n + 1))
      (fun a b h ↦ by simpa using h) fun n ↦ by simp [E]
  rcases Ultrafilter.mem_or_compl_mem (filter F) E with h | h
  · exact ⟨Eᶜ, hO, by rwa [compl_compl]⟩
  · exact ⟨E, hE, h⟩

/-- The ultrafilter topology does not have a torsion homeomorphism group. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup (UltrafilterTopology F) :=
  fun ⟨h⟩ ↦ by
  classical
  obtain ⟨Z, hZ, hZc⟩ := exists_infinite_compl_mem (F := F)
  have : Infinite Z := hZ.to_subtype
  obtain ⟨σ, hσ⟩ := exists_perm_iterate_ne_id Z
  let τ : Equiv.Perm (UltrafilterTopology F) := Equiv.Perm.ofSubtype σ
  have hfix : ∀ x ∈ Zᶜ, τ x = x := fun x hx ↦ Equiv.Perm.ofSubtype_apply_of_not_mem σ hx
  obtain ⟨n, hn, hid⟩ := h (homeomorphOfPerm τ hZc hfix)
  have key : ∀ (k : ℕ) (z : Z), (τ : _ → _)^[k] z = ((σ : Z → Z)^[k] z : Z) := by
    intro k
    induction k with
    | zero => intro z; rfl
    | succ k ih =>
      intro z
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact Equiv.Perm.ofSubtype_apply_coe σ _
  refine hσ n hn (funext fun z ↦ Subtype.ext ?_)
  rw [← key]
  exact congrFun hid z

/-- The ultrafilter topology does not have a countable homeomorphism group. -/
theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup (UltrafilterTopology F) :=
  fun ⟨h⟩ ↦ by
  classical
  obtain ⟨Z, hZ, hZc⟩ := exists_infinite_compl_mem (F := F)
  have : Infinite Z := hZ.to_subtype
  let Φ : Equiv.Perm Z → (UltrafilterTopology F ≃ₜ UltrafilterTopology F) := fun σ ↦
    homeomorphOfPerm (Equiv.Perm.ofSubtype σ) hZc
      fun x hx ↦ Equiv.Perm.ofSubtype_apply_of_not_mem σ hx
  have hΦ : Function.Injective Φ := fun σ τ hστ ↦ Equiv.Perm.ofSubtype_injective
    (Equiv.ext fun x ↦ congrArg (fun g : UltrafilterTopology F ≃ₜ UltrafilterTopology F ↦ g x) hστ)
  have hc : Countable (Equiv.Perm Z) := hΦ.countable
  have hle : #(Equiv.Perm Z) ≤ ℵ₀ := mk_le_aleph0
  rw [mk_perm_eq_two_power, mk_eq_aleph0] at hle
  exact (cantor ℵ₀).not_ge hle

end UltrafilterTopology

end TopologyByExample
