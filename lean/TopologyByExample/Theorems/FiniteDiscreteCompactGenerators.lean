/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDiscreteCofinal
public import TopologyByExample.Theorems.PointCountableSpread
import TopologyByExample.Theorems.BasisMultiplicityCompact
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Countably many points generating compact subsets

A point-countable base and the absence of infinite discrete subspaces guarantee
countable cofinal sets for specialisation in every subspace. Close one such set
under taking cofinal sets outside finite unions of singleton closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NoInfiniteDiscreteSubspace

variable {X : Type*} [TopologicalSpace X]

private theorem maximal_above [CompactSpace X] (x : X) :
    ∃ y, x ⤳ y ∧ ∀ z, y ⤳ z → z ⤳ y := by
  obtain ⟨V, hv, ⟨y, hy⟩, hc, hm⟩ :=
    (isClosed_closure (s := ({x} : Set X))).exists_minimal_nonempty_closed_subset
      ⟨x, subset_closure (mem_singleton _)⟩
  refine ⟨y, specializes_iff_mem_closure.mpr (hv hy), fun z h ↦
    specializes_iff_mem_closure.mpr ?_⟩
  have hz : z ∈ V := closure_minimal (singleton_subset_iff.mpr hy) hc
    (specializes_iff_mem_closure.mp h)
  rw [hm _ (closure_minimal (singleton_subset_iff.mpr hz) hc)
    ⟨z, subset_closure (mem_singleton _)⟩ isClosed_closure]
  exact hy

variable [NoInfiniteDiscreteSubspace X]

private theorem cofinal_countable (hb : HasPointCountableBase X) :
    ∃ S : Set X, S.Countable ∧ ∀ x, ∃ y ∈ S, x ⤳ y := by
  have : CountableSpread X := countableSpread
  have := hb.hereditarilyLindelof
  obtain ⟨A, ha, he⟩ := countable_saturations (X := X)
  refine ⟨⋃ n, A n, countable_iUnion fun n ↦ ?_, fun x ↦ ?_⟩
  · have := ha n
    have : NoInfiniteDiscreteSubspace (A n) := of_embedding IsEmbedding.subtypeVal
    have : NoetherianSpace (A n) := noetherian
    have hb' : HasPointCountableBase (A n) := BasisMultiplicity.pointCountable.mpr
      ((BasisMultiplicity.pointCountable.mp hb).of_isInducing IsInducing.subtypeVal)
    have := hb'.secondCountable_of_compact
    exact countable_coe_iff.mp countable_of_noetherian_of_secondCountable_of_t0
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ n, saturation (A n))
  obtain ⟨y, hy, hs⟩ := mem_saturation_iff.mp hn
  exact ⟨y, mem_iUnion.mpr ⟨n, hy⟩, specLE_iff_specializes.mp hs⟩

/-- Every subspace admits countably many cofinal points for specialisation. -/
theorem cofinal_subset (hb : HasPointCountableBase X) (S : Set X) :
    ∃ A ⊆ S, A.Countable ∧ ∀ x ∈ S, ∃ y ∈ A, x ⤳ y := by
  have : NoInfiniteDiscreteSubspace S := of_embedding IsEmbedding.subtypeVal
  have hb' : HasPointCountableBase S := BasisMultiplicity.pointCountable.mpr
    ((BasisMultiplicity.pointCountable.mp hb).of_isInducing IsInducing.subtypeVal)
  obtain ⟨A, ha, hc⟩ := cofinal_countable hb'
  refine ⟨Subtype.val '' A, image_subset_iff.mpr fun a _ ↦ a.property,
    ha.image _, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hs⟩ := hc ⟨x, hx⟩
  exact ⟨y.val, mem_image_of_mem _ hy, hs.map continuous_subtypeVal⟩

/-- For a compact subset the cofinal points may be taken maximal up to
topological indistinguishability in that subset. -/
theorem compact_cofinal (hb : HasPointCountableBase X) {K : Set X} (hk : IsCompact K) :
    ∃ A : Set X, A.Countable ∧ (∀ a ∈ A, ∀ b ∈ A, a ⤳ b → b ⤳ a) ∧
      ∀ x ∈ K, ∃ a ∈ A, x ⤳ a := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨S, hs, hc, he⟩ := cofinal_subset hb K
  choose m hm hmax using fun x : S ↦ maximal_above (⟨x.val, hs x.property⟩ : K)
  have := hc.to_subtype
  refine ⟨range fun x ↦ (m x).val, countable_range _, ?_, fun x hx ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact (hmax i (m j) (IsInducing.subtypeVal.specializes_iff.mp h)).map continuous_subtypeVal
  obtain ⟨y, hy, hy'⟩ := he x hx
  exact ⟨_, mem_range_self ⟨y, hy⟩, hy'.trans ((hm ⟨y, hy⟩).map continuous_subtypeVal)⟩

/-- A countable set of points stays cofinal outside any finite union of
closures of its own points. -/
theorem cofinal_tests (hb : HasPointCountableBase X) :
    ∃ P : Set X, P.Countable ∧ ∀ F ⊆ P, F.Finite → ∀ x, (∀ y ∈ F, ¬ y ⤳ x) →
      ∃ z ∈ P, x ⤳ z ∧ ∀ y ∈ F, ¬ y ⤳ z := by
  choose Q hq hs hc using fun F : Set X ↦ cofinal_subset hb {x | ∀ y ∈ F, ¬ y ⤳ x}
  let step (D : Set X) := D ∪ ⋃ F ∈ {F : Set X | F.Finite ∧ F ⊆ D}, Q F
  let A : ℕ → Set X := Nat.rec ∅ (fun _ ↦ step)
  have hmono : Monotone A := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨⋃ n, A n, countable_iUnion fun n ↦ ?_, fun F hf hfin x hx ↦ ?_⟩
  · induction n with
    | zero => exact countable_empty
    | succ n ih =>
      exact ih.union ((countable_ofPred_finite_subset ih).biUnion fun F _ ↦ hs F)
  obtain ⟨t, ht, he⟩ := finite_subset_iUnion hfin hf
  obtain ⟨n, hn⟩ := ht.bddAbove
  have he' : F ⊆ A n := he.trans (iUnion₂_subset fun i hi ↦ hmono (hn hi))
  obtain ⟨z, hz, hs'⟩ := hc F x hx
  refine ⟨z, mem_iUnion.mpr ⟨n + 1, ?_⟩, hs', hq F hz⟩
  exact Or.inr (mem_iUnion₂.mpr ⟨F, ⟨hfin, he'⟩, hz⟩)

end TopologyByExample.NoInfiniteDiscreteSubspace
