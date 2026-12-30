/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalDevelopments.LocalDevelopment
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Data.Set.Card

/-!
# Local discrete decompositions on submetacompact spaces

Record the finite family of cover members containing a point. Among points
of the same multiplicity, membership in all these sets forces the same family.
Thus labels from discrete decompositions can be reused for different families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X : Type*} [TopologicalSpace X] [SubmetacompactSpace X]

theorem discrete (loc : ∀ x : X, ∃ U ∈ 𝓝 x, SigmaDiscreteSpace U) :
    SigmaDiscreteSpace X := by
  obtain ⟨V, hv, hc, hf⟩ := refinement (fun U : Set X ↦ SigmaDiscreteSpace U)
    (fun hs _ ↦ SigmaDiscreteSpace.of_injective (continuous_inclusion hs)
      (inclusion_injective hs)) loc
  let F (n : ℕ) (x : X) := {v ∈ V n | x ∈ v}
  have select : ∀ n f, ∃ D : ℕ → Set X, (∀ k, IsDiscrete (D k)) ∧
      ∀ x, F n x = f → ∃ k, x ∈ D k := by
    intro n f
    by_cases h : ∃ x, F n x = f
    · obtain ⟨x, rfl⟩ := h
      obtain ⟨v, h, hx⟩ := Refinements.member (hc n) x
      obtain ⟨D, he, hd⟩ := (hv n v h).2.out
      refine ⟨fun k ↦ Subtype.val '' D k,
        fun k ↦ (hd k).image IsEmbedding.subtypeVal.isInducing, fun y hy ↦ ?_⟩
      have hyv : v ∈ F n y := by rw [hy]; exact ⟨h, hx⟩
      let z : v := ⟨y, hyv.2⟩
      obtain ⟨k, hk⟩ := mem_iUnion.mp (he.symm ▸ mem_univ z : z ∈ ⋃ k, D k)
      exact ⟨k, z, hk, rfl⟩
    exact ⟨fun _ ↦ ∅, fun _ ↦ subsingleton_empty.isDiscrete,
      fun x hx ↦ (h ⟨x, hx⟩).elim⟩
  choose D hd hm using select
  let B (n m k : ℕ) := {x | (F n x).Finite ∧ (F n x).ncard = m ∧ x ∈ D n (F n x) k}
  refine ⟨fun i ↦ B i.unpair.1 i.unpair.2.unpair.1 i.unpair.2.unpair.2,
    eq_univ_of_forall ?_, fun i ↦ ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := hf x
    obtain ⟨k, hk⟩ := hm n _ x rfl
    apply mem_iUnion.mpr
    refine ⟨Nat.pair n (Nat.pair (F n x).ncard k), ?_⟩
    simp only [Nat.unpair_pair]
    exact ⟨hn, rfl, hk⟩
  let n := i.unpair.1
  let m := i.unpair.2.unpair.1
  let k := i.unpair.2.unpair.2
  change IsDiscrete (B n m k)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨W, hw, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n (F n x) k) x hx.2.2
  have ho : IsOpen (⋂₀ F n x) := hx.1.isOpen_sInter fun v h ↦ (hv n v h.1).1
  refine ⟨W ∩ ⋂₀ F n x, hw.inter ho, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨⟨(he.ge rfl).1, mem_sInter.mpr fun _ h ↦ h.2⟩, hx⟩)⟩
  rintro y ⟨⟨hyw, hyf⟩, hy⟩
  have hs : F n x ⊆ F n y := fun v h ↦ ⟨h.1, mem_sInter.mp hyf _ h⟩
  have hxy : F n x = F n y := eq_of_subset_of_ncard_le hs
    (by rw [hx.2.1, hy.2.1]) hy.1
  exact he.le ⟨hyw, hxy.symm ▸ hy.2.2⟩

/-- No separation assumption is needed. -/
theorem countable_discrete [LocallyCountableSpace X] : SigmaDiscreteSpace X := by
  apply discrete
  intro x
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  have := hc.to_subtype
  exact ⟨U, hu, SigmaDiscreteSpace.of_countable⟩

end TopologyByExample.HalfLineBridges
