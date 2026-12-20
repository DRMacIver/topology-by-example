/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallNetworks
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import Mathlib.Topology.Ultrafilter
import Mathlib.Topology.Separation.Hausdorff

/-!
# Small families of open sets in core-compact spaces

We close a family of open sets of size at most the continuum under
countable intersections followed by interior, finite unions and way-below
refinements. The family also contains the complements of the closures of
countable sets. An ultrafilter carried by one Hausdorff layer has at most
one limit in that layer, allowing the family to avoid this limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.CoreWeight

universe u

/-- A family of open sets closed under operations for testing weight. -/
structure SmallBase (X : Type u) [TopologicalSpace X] where
  /-- The chosen sets. -/
  carrier : Set (Set X)
  /-- There are at most continuum many sets in the family. -/
  small : #carrier ≤ 𝔠
  /-- Every member is open. -/
  opened : ∀ U ∈ carrier, IsOpen U
  /-- The closure of each countable subset has its complement in the family. -/
  countable : ∀ A : Set X, A.Countable → (closure A)ᶜ ∈ carrier
  /-- Interiors of countable intersections belong to the family. -/
  iInter : ∀ T : ℕ → Set X, (∀ n, T n ∈ carrier) → interior (⋂ n, T n) ∈ carrier
  /-- Finite unions belong to the family. -/
  sUnion : ∀ U : Set (Set X), U ⊆ carrier → U.Finite → ⋃₀ U ∈ carrier
  /-- Every member admits way-below neighbourhoods in the family at all its points. -/
  shrink : ∀ U ∈ carrier, ∀ x ∈ U, ∃ V ∈ carrier, x ∈ V ∧ WayBelowOpen V U

variable {X : Type u} [TopologicalSpace X]

/-- A refining family witnesses the weight bound. -/
theorem SmallBase.weight (B : SmallBase X)
    (h : ∀ U, IsOpen U → ∀ x ∈ U, ∃ O ∈ B.carrier, x ∈ O ∧ O ⊆ U) :
    WeightAtMostContinuum X :=
  ⟨B.carrier, isTopologicalBasis_of_isOpen_of_nhds B.opened fun x U hx hu ↦ h U hu x hx,
    B.small⟩

/-- Binary intersections belong to the chosen family. -/
theorem SmallBase.inter (B : SmallBase X) {U V : Set X}
    (hu : U ∈ B.carrier) (hv : V ∈ B.carrier) : U ∩ V ∈ B.carrier := by
  let T (n : ℕ) := if n = 0 then U else V
  have ht : ∀ n, T n ∈ B.carrier := by
    intro n
    dsimp [T]
    split <;> assumption
  have he : (⋂ n, T n) = U ∩ V := by
    ext x
    simp only [mem_iInter, mem_inter_iff]
    constructor
    · exact fun h ↦ ⟨h 0, h 1⟩
    rintro ⟨ha, hb⟩ n
    dsimp [T]
    split <;> assumption
  have h := B.iInter T ht
  rwa [he, ((B.opened U hu).inter (B.opened V hv)).interior_eq] at h

/-- A core-compact space of cardinality at most continuum admits a small family
with the specified closure properties. -/
theorem SmallBase.exists_of_core [CoreCompactSpace X] (hc : #X ≤ 𝔠) :
    Nonempty (SmallBase X) := by
  classical
  choose! V hop hmem hway using fun (U : Set X) (hu : IsOpen U) x (hx : x ∈ U) ↦
    CoreCompactSpace.exists_wayBelowOpen U hu x hx
  let C := {A : Set X // #A ≤ ℵ₀}
  let G (A : C) := (closure A.val)ᶜ
  let F (T : ℕ → Set X) : Set (Set X) :=
    (range G ∪ range (V (T 0))) ∪ {interior (⋂ n, T n), ⋃ n, T n}
  have hC : #C ≤ 𝔠 :=
    (mk_bounded_set_le X ℵ₀).trans
      ((power_le_power_right (max_le hc aleph0_le_continuum)).trans_eq continuum_power_aleph0)
  have hF (T : ℕ → Set X) : #(F T) ≤ 𝔠 := by
    refine (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum ?_ ?_)
    · exact (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
        (mk_range_le.trans hC) (mk_range_le.trans hc))
    · exact (le_aleph0_iff_set_countable.mpr ((countable_singleton _).insert _)).trans
        aleph0_le_continuum
  obtain ⟨H, he, hsize, hclosed⟩ :=
    CardinalFunctions.CountableSpread.exists_closed_under aleph0_le_continuum
      continuum_power_aleph0 F hF ∅
  let M := {U ∈ H | IsOpen U}
  refine ⟨⟨M, (mk_le_mk_of_subset (show M ⊆ H from fun _ h ↦ h.1)).trans hsize,
    fun _ h ↦ h.2, ?_, ?_, ?_, ?_⟩⟩
  · intro A ha
    refine ⟨hclosed (fun _ ↦ ∅) (fun _ ↦ he) (Or.inl (Or.inl ?_)), isClosed_closure.isOpen_compl⟩
    exact ⟨⟨A, le_aleph0_iff_set_countable.mpr ha⟩, rfl⟩
  · intro T ht
    exact ⟨hclosed T (fun n ↦ (ht n).1) (Or.inr (mem_insert _ _)), isOpen_interior⟩
  · intro U hu hf
    refine ⟨?_, isOpen_sUnion fun O ho ↦ (hu ho).2⟩
    obtain ⟨T, ht⟩ := (hf.countable.insert ∅).exists_eq_range (insert_nonempty _ _)
    have hT : ∀ n, T n ∈ H := fun n ↦
      insert_subset he (show U ⊆ H from fun _ h ↦ (hu h).1) (ht ▸ mem_range_self n)
    have heq : ⋃₀ U = ⋃ n, T n := by rw [← sUnion_range, ← ht, sUnion_insert, empty_union]
    rw [heq]
    exact hclosed T hT (Or.inr (mem_insert_of_mem _ (mem_singleton _)))
  · intro U hu x hx
    exact ⟨V U x, ⟨hclosed (fun _ ↦ U) (fun _ ↦ hu.1) (Or.inl (Or.inr (mem_range_self x))),
      hop U hu.2 x hx⟩, hmem U hu.2 x hx, hway U hu.2 x hx⟩

end TopologyByExample.CoreWeight

open Set Filter Topology

namespace TopologyByExample.CoreWeight

variable {X : Type*} [TopologicalSpace X]

private theorem meets_of_wayBelow (P : Ultrafilter X) {O V : Set X}
    (hm : O ∈ P) (hw : WayBelowOpen O V) : ({x | ClusterPt x P} ∩ V).Nonempty := by
  by_contra hn
  let U := {W : Set X | IsOpen W ∧ Wᶜ ∈ P}
  have hc : V ⊆ ⋃₀ U := by
    intro x hx
    have hl : ¬ (P : Filter X) ≤ 𝓝 x :=
      fun h ↦ hn ⟨x, Ultrafilter.clusterPt_iff.mpr h, hx⟩
    rw [le_nhds_iff] at hl
    push Not at hl
    obtain ⟨W, hxw, hwo, hw'⟩ := hl
    exact ⟨W, ⟨hwo, Ultrafilter.compl_mem_iff_notMem.mpr hw'⟩, hxw⟩
  obtain ⟨L, hL, hf, hs⟩ := hw.2 U (fun _ h ↦ h.1) hc
  have he : ∀ᶠ x in (P : Filter X), ∀ W ∈ L, x ∉ W :=
    (eventually_all_finite hf).mpr fun W hW ↦ (hL hW).2
  obtain ⟨x, hx, hm'⟩ := (he.and (show ∀ᶠ x in (P : Filter X), x ∈ O from hm)).exists
  obtain ⟨W, hw', hmem⟩ := hs hm'
  exact hx W hw' hmem

/-- Thin a closed set to at most one point on a Hausdorff layer, retaining
contact with all sets way above the specified members of the family. -/
theorem thin_layer (B : SmallBase X) {F A T : Set X}
    (hf : IsClosed F) (ha : T2Space A)
    (h : ∀ O ∈ B.carrier, T ⊆ O → (F ∩ A ∩ O).Nonempty) :
    ∃ K : Set X, IsClosed K ∧ K ⊆ F ∧ (K ∩ A).Subsingleton ∧
      ∀ O ∈ B.carrier, T ⊆ O → ∀ V, WayBelowOpen O V → (K ∩ V).Nonempty := by
  have hu : univ ∈ B.carrier := by
    simpa using B.countable ∅ countable_empty
  let f : Filter X := {
    sets := {W | ∃ O ∈ B.carrier, T ⊆ O ∧ F ∩ A ∩ O ⊆ W}
    univ_sets := ⟨univ, hu, subset_univ _, subset_univ _⟩
    sets_of_superset := by
      rintro _ _ ⟨O, ho, ht, hs⟩ hs'
      exact ⟨O, ho, ht, hs.trans hs'⟩
    inter_sets := by
      rintro _ _ ⟨O, ho, ht, hs⟩ ⟨V, hv, ht', hs'⟩
      exact ⟨O ∩ V, B.inter ho hv, subset_inter ht ht', fun _ hx ↦
        ⟨hs ⟨hx.1, hx.2.1⟩, hs' ⟨hx.1, hx.2.2⟩⟩⟩ }
  have : f.NeBot := by
    refine neBot_iff.mpr fun he ↦ ?_
    obtain ⟨O, ho, ht, hs⟩ := show (∅ : Set X) ∈ f by rw [he]; exact mem_bot
    exact (h _ ho ht).ne_empty (subset_empty_iff.mp hs)
  let P := Ultrafilter.of f
  have hfa : F ∩ A ∈ (P : Filter X) :=
    Ultrafilter.of_le f ⟨univ, hu, subset_univ _, inter_subset_left⟩
  have hnb : NeBot (comap ((↑) : A → X) (P : Filter X)) := by
    apply Filter.comap_neBot
    intro W hw
    obtain ⟨x, hx, hxw⟩ := Filter.nonempty_of_mem (inter_mem hfa hw)
    exact ⟨⟨x, hx.2⟩, hxw⟩
  refine ⟨{x | ClusterPt x P}, isClosed_setOfPred_clusterPt, ?_, ?_, ?_⟩
  · intro x hx
    exact isClosed_iff_ultrafilter.mp hf x P (Ultrafilter.clusterPt_iff.mp hx)
      (mem_of_superset hfa inter_subset_left)
  · rintro x ⟨hx, hxa⟩ y ⟨hy, hya⟩
    suffices (⟨x, hxa⟩ : A) = ⟨y, hya⟩ by exact congrArg Subtype.val this
    apply eq_of_nhds_neBot
    rw [nhds_subtype_eq_comap, nhds_subtype_eq_comap]
    exact hnb.mono (le_inf (comap_mono (Ultrafilter.clusterPt_iff.mp hx))
      (comap_mono (Ultrafilter.clusterPt_iff.mp hy)))
  · intro O ho ht V hw
    exact meets_of_wayBelow P (Ultrafilter.of_le f ⟨O, ho, ht, inter_subset_right⟩) hw

/-- A countable-dimensional T₀ space is covered by countably many Hausdorff subspaces. -/
theorem hausdorff_layers [T0Space X] [CountableDimensionalSpace X] :
    ∃ A : ℕ → Set X, (∀ n, T2Space (A n)) ∧ ∀ x, ∃ n, x ∈ A n := by
  obtain ⟨A, hc, ha⟩ := CountableDimensionalSpace.out (X := X)
  refine ⟨A, ?_, fun x ↦ mem_iUnion.mp (hc.symm ▸ mem_univ x)⟩
  intro n
  have := ha n
  infer_instance

end TopologyByExample.CoreWeight
