/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin006

/-!
# `TopologyByExample.Theorems.SparseTwin082`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OmegaEnumeration
section _Consolidated_001

/-!
# Countable subfamilies of omega covers

In a second-countable space, finite unions of members of a fixed countable
basis give countably many finite-set neighbourhoods. Choosing one cover
member above each eligible finite union produces a countable omega subcover.
This bridges arbitrary cover families to enumerated open-cover constructions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X] [SecondCountableTopology X]

/-- An open omega cover has a countable enumerated omega subcover. -/
theorem exists_omegaCover_enumeration {𝒰 : Set (Set X)} (ho : IsOpenCover 𝒰)
    (hω : IsOmegaCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ ∀ F : Finset X, ∃ n, (↑F : Set X) ⊆ U n := by
  classical
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis X
  let : Countable B := hBc.to_subtype
  let unionBasis : Finset B → Set X := fun F ↦ ⋃ b ∈ F, (b : Set X)
  let I := {F : Finset B // ∃ U ∈ 𝒰, unionBasis F ⊆ U}
  have he (i : I) : ∃ U ∈ 𝒰, unionBasis i.val ⊆ U := i.property
  choose U hU hiU using he
  have hfinite : ∀ F : Finset X, ∃ i : I, (↑F : Set X) ⊆ U i := by
    intro F
    obtain ⟨V, hV, hFV⟩ := hω.finite_subset F
    have hx : ∀ x : F, ∃ b ∈ B, x.val ∈ b ∧ b ⊆ V :=
      fun x ↦ hB.exists_subset_of_mem_open (hFV x.property) (ho.isOpen V hV)
    choose b hb hxb hbV using hx
    let G : Finset B := Finset.univ.image (fun x : F ↦ (⟨b x, hb x⟩ : B))
    have hG : unionBasis G ⊆ V := by
      intro y hy
      obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp hy
      obtain ⟨x, _, hxz⟩ := Finset.mem_image.mp hz
      subst z
      exact hbV x hyz
    let i : I := ⟨G, V, hV, hG⟩
    refine ⟨i, ?_⟩
    intro x hxF
    apply hiU i
    exact mem_iUnion₂.mpr ⟨⟨b ⟨x, hxF⟩, hb ⟨x, hxF⟩⟩,
      Finset.mem_image.mpr ⟨⟨x, hxF⟩, Finset.mem_univ _, rfl⟩, hxb ⟨x, hxF⟩⟩
  let : Nonempty I := ⟨(hfinite ∅).choose⟩
  obtain ⟨e, he⟩ := exists_surjective_nat I
  refine ⟨U ∘ e, fun n ↦ hU (e n), ?_⟩
  intro F
  obtain ⟨i, hi⟩ := hfinite F
  obtain ⟨n, hn⟩ := he i
  exact ⟨n, by simpa only [Function.comp_apply, hn] using hi⟩

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SelectionPrinciples
section _Consolidated_002

/-!
# The basic cover-selection principles

The single, finite and finite-union selection principles are stated for
classes of cover families. Their variance and singleton-selection implication
are independent of topology. Menger, Rothberger, Hurewicz and the Gerlits–Nagy
property are then defined using the actual open cover classes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u}

/-- Select one member of each input cover, with the selected family in the target class. -/
def SOne (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ 𝒜) →
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ range U ∈ ℬ

/-- Select finitely many members from each cover, with their combined family in the target. -/
def SFinite (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ 𝒜) →
    ∃ F : ℕ → Finset (Set X), (∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n) ∧
      (⋃ n, (↑(F n) : Set (Set X))) ∈ ℬ

/-- Select finite families from covers without finite subcovers, with unions in the target. -/
def UFinite (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ 𝒜) → (∀ n, NoFiniteSubcover (𝒰 n)) →
    ∃ F : ℕ → Finset (Set X), (∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n) ∧
      range (fun n ↦ ⋃₀ (↑(F n) : Set (Set X))) ∈ ℬ

/-- Single selection is contravariant in inputs and covariant in outputs. -/
theorem SOne.mono {𝒜 ℬ 𝒜' ℬ' : Set (Set (Set X))} (h : SOne 𝒜 ℬ)
    (hA : 𝒜' ⊆ 𝒜) (hB : ℬ ⊆ ℬ') : SOne 𝒜' ℬ' := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hr⟩ := h 𝒰 (fun n ↦ hA (h𝒰 n))
  exact ⟨U, hU, hB hr⟩

/-- Finite selection is contravariant in inputs and covariant in outputs. -/
theorem SFinite.mono {𝒜 ℬ 𝒜' ℬ' : Set (Set (Set X))} (h : SFinite 𝒜 ℬ)
    (hA : 𝒜' ⊆ 𝒜) (hB : ℬ ⊆ ℬ') : SFinite 𝒜' ℬ' := by
  intro 𝒰 h𝒰
  obtain ⟨F, hF, hr⟩ := h 𝒰 (fun n ↦ hA (h𝒰 n))
  exact ⟨F, hF, hB hr⟩

/-- Finite-union selection has the same variance in cover classes. -/
theorem UFinite.mono {𝒜 ℬ 𝒜' ℬ' : Set (Set (Set X))} (h : UFinite 𝒜 ℬ)
    (hA : 𝒜' ⊆ 𝒜) (hB : ℬ ⊆ ℬ') : UFinite 𝒜' ℬ' := by
  intro 𝒰 h𝒰 hn
  obtain ⟨F, hF, hr⟩ := h 𝒰 (fun n ↦ hA (h𝒰 n)) hn
  exact ⟨F, hF, hB hr⟩

/-- A single selection gives a finite selection of singleton families. -/
theorem SOne.sFinite {𝒜 ℬ : Set (Set (Set X))} (h : SOne 𝒜 ℬ) : SFinite 𝒜 ℬ := by
  classical
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hr⟩ := h 𝒰 h𝒰
  refine ⟨fun n ↦ {U n}, fun n ↦ ?_, ?_⟩
  · simpa only [Finset.coe_singleton, singleton_subset_iff] using hU n
  · simpa only [Finset.coe_singleton, iUnion_singleton_eq_range] using hr

/-- The Menger property is finite selection from open covers into open covers. -/
def Menger (X : Type u) [TopologicalSpace X] : Prop := SFinite (openCovers X) (openCovers X)

/-- The Rothberger property is single selection from open covers into open covers. -/
def Rothberger (X : Type u) [TopologicalSpace X] : Prop := SOne (openCovers X) (openCovers X)

/-- The Hurewicz property selects finite unions forming a gamma cover. -/
def Hurewicz (X : Type u) [TopologicalSpace X] : Prop := UFinite (openCovers X) (gammaCovers X)

/-- The Gerlits–Nagy gamma property selects a gamma cover from omega covers. -/
def GerlitsNagy (X : Type u) [TopologicalSpace X] : Prop := SOne (omegaCovers X) (gammaCovers X)

/-- Rothberger spaces are Menger. -/
theorem Rothberger.menger [TopologicalSpace X] (h : Rothberger X) : Menger X := h.sFinite

/-- The gamma property implies single omega-to-omega selection. -/
theorem GerlitsNagy.sOne_omega_omega [TopologicalSpace X] (h : GerlitsNagy X) :
    SOne (omegaCovers X) (omegaCovers X) :=
  h.mono subset_rfl gammaCovers_subset_omegaCovers

/-- The gamma property implies single gamma-to-gamma selection. -/
theorem GerlitsNagy.sOne_gamma_gamma [TopologicalSpace X] (h : GerlitsNagy X) :
    SOne (gammaCovers X) (gammaCovers X) :=
  h.mono gammaCovers_subset_omegaCovers subset_rfl

/-- Single omega-to-omega selection implies finite omega-to-omega selection. -/
theorem sFinite_omega_omega_of_sOne [TopologicalSpace X]
    (h : SOne (omegaCovers X) (omegaCovers X)) :
    SFinite (omegaCovers X) (omegaCovers X) := h.sFinite

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_002
