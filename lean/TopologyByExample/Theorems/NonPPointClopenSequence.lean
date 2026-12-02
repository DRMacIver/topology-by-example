/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialPoints
public import TopologyByExample.Theorems.ParovicenkoCH

/-!
# Countable clopen sequences approaching a non-P-point

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]

/-- Failure of the P-point property is witnessed by a countable union of clopens
whose closure contains the point although the union omits it. -/
theorem exists_clopen_sequence_of_not_pPoint {p : X} (hp : ¬SpecialPoints.IsPPoint p) :
    ∃ A : ℕ → Clopens X, p ∈ closure (⋃ n, (A n : Set X)) ∧ ∀ n, p ∉ A n := by
  classical
  by_contra hn
  apply hp
  constructor
  intro S hc hSn
  let : Countable S := hc.to_subtype
  have hex (U : S) : ∃ D : Clopens X, p ∈ D ∧ (D : Set X) ⊆ U.val := by
    obtain ⟨V, hVU, hV, hpV⟩ := mem_nhds_iff.mp (hSn U.val U.property)
    obtain ⟨D, hD, hpD, hDV⟩ := exists_isClopen_mem_of_isOpen hV hpV
    exact ⟨⟨D, hD⟩, hpD, hDV.trans hVU⟩
  choose D hpD hDU using hex
  let E : Option S → Clopens X := fun i ↦ i.elim ⊥ (fun U ↦ (D U)ᶜ)
  obtain ⟨e, he⟩ := exists_surjective_nat (Option S)
  let A : ℕ → Clopens X := E ∘ e
  have hpA (n) : p ∉ A n := by
    change p ∉ E (e n)
    cases h : e n with
    | none => exact notMem_empty _
    | some U => exact fun h ↦ h (hpD U)
  have hpcl : p ∉ closure (⋃ n, (A n : Set X)) := fun h ↦ hn ⟨A, h, hpA⟩
  apply mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hpcl)
  intro x hx
  apply mem_sInter.mpr
  intro U hU
  by_contra hxU
  obtain ⟨n, hn⟩ := he (some ⟨U, hU⟩)
  have hxA : x ∈ A n := by
    change x ∈ E (e n)
    rw [hn]
    exact fun hxD ↦ hxU (hDU ⟨U, hU⟩ hxD)
  exact hx (subset_closure (mem_iUnion.mpr ⟨n, hxA⟩))

variable {X : Type} [TopologicalSpace X]

/-- CH enumerates the clopen neighborhoods of a given point in omega-one stages. -/
theorem exists_clopen_nhds_enumeration_of_ch [CompactSpace X]
    (hCH : continuum.{0} = aleph 1) (hw : WeightAtMost X continuum) (p : X) :
    ∃ C : OmegaOne → Clopens X, (∀ a, p ∈ C a) ∧
      ∀ U : Clopens X, p ∈ U → ∃ a, C a = U := by
  classical
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hw
  let C (a : OmegaOne) : Clopens X := if p ∈ A a then A a else ⊤
  refine ⟨C, fun a ↦ ?_, ?_⟩
  · dsimp [C]
    split_ifs with h
    · exact h
    · exact mem_univ _
  · intro U hpU
    obtain ⟨a, rfl⟩ := hA U
    exact ⟨a, ite_eq_left hpU⟩

end TopologyByExample.ClopenPatterns
