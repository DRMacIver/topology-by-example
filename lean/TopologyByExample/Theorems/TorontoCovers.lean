/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.LeafBundle004
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.SetTheory.Cardinal.Pigeonhole
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Open covers of Toronto spaces

At cardinality ℵ₁ every uncountable subspace is homeomorphic to the whole space. If there
are no isolated points, one choice from the first open cover leaves at most countably
many points uncovered.

In every infinite Toronto space with an isolated point, a cover by small neighbourhoods
gives a lower bound on the size of a subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.TorontoCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

private theorem countable_or_homeomorphic (hc : #X = ℵ₁) (S : Set X) :
    S.Countable ∨ Nonempty (X ≃ₜ S) := by
  rcases lt_or_ge (#S) ℵ₁ with h | h
  · exact Or.inl (le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp h))
  · exact Or.inr (TorontoSpace.out S (Cardinal.eq.mp
      (le_antisymm (hc.le.trans h) (mk_set_le _))))

/-- Separability passes to every subspace of a Toronto space of cardinality ℵ₁. -/
theorem hereditarilySeparable [SeparableSpace X] (hc : #X = ℵ₁) :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  rcases countable_or_homeomorphic hc S with h | he
  · have : Countable S := h
    infer_instance
  · obtain ⟨e⟩ := he
    exact (Homeomorph.separableSpace_iff e).mp inferInstance

/-- A nonempty open set misses at most countably many points. -/
theorem cocountable (hc : #X = ℵ₁) (hi : ¬HasIsolatedPoint X)
    {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) : Uᶜ.Countable := by
  have ht := TorontoBeta.small_closed hi ho.isClosed_compl (compl_ne_univ.mpr hn)
  exact le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp (ht.trans_eq hc))

/-- The second player wins the Rothberger game by enumerating the complement of the
first choice. -/
theorem strategicallyRothberger (hc : #X = ℵ₁) (hi : ¬HasIsolatedPoint X) :
    Wins .point .one .history X := by
  have : Uncountable X := aleph0_lt_mk_iff.mp (hc ▸ aleph0_lt_aleph_one)
  obtain ⟨p⟩ := (inferInstance : Nonempty X)
  exact strategic_of_cocountable p fun _ ho hp ↦ cocountable hc hi ho ⟨p, hp⟩

/-- The winning strategy yields a selection from any sequence of open covers. -/
theorem rothberger (hc : #X = ℵ₁) (hi : ¬HasIsolatedPoint X) :
    Wins .point .one .sequence X :=
  (strategicallyRothberger hc hi).selection

/-- Every subspace inherits a winning strategy, including the countable subspaces. -/
theorem subspace_strategicallyRothberger (hc : #X = ℵ₁) (hi : ¬HasIsolatedPoint X)
    (S : Set X) : Wins .point .one .history S := by
  rcases countable_or_homeomorphic hc S with h | he
  · have : Countable S := h
    exact markov_of_countable.strategic
  · obtain ⟨e⟩ := he
    exact (wins_iff e).mp (strategicallyRothberger hc hi)

/-- In an infinite Toronto space with an isolated point every point has an open
neighbourhood of smaller cardinality than the whole space. -/
theorem small_neighbourhood [Infinite X] [HasIsolatedPoint X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ #U < #X := by
  let D := {y : X | ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ #U < #X}
  have hd : #D = #X := by
    apply (mk_set_le D).eq_of_not_lt
    intro hs
    obtain ⟨e⟩ := TorontoSpace.out Dᶜ (Cardinal.eq.mp (mk_compl_of_infinite D hs).symm)
    let f : X → X := Subtype.val ∘ e
    have hf : Topology.IsEmbedding f := Topology.IsEmbedding.subtypeVal.comp e.isEmbedding
    obtain ⟨a, ha⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
    obtain ⟨U, ho, he⟩ := hf.isInducing.isOpen_iff.mp ha
    have hm : f a ∈ U := show a ∈ f ⁻¹' U by rw [he]; exact rfl
    have hu : U ⊆ insert (f a) D := by
      intro y hy
      by_cases h : y ∈ D
      · exact mem_insert_of_mem _ h
      obtain ⟨b, hb⟩ := e.surjective ⟨y, h⟩
      have hby : f b = y := congrArg Subtype.val hb
      have hba : b = a := show b ∈ ({a} : Set X) by
        rw [← he]
        exact show f b ∈ U by rwa [hby]
      exact Or.inl (hby.symm.trans (congrArg f hba))
    exact (e a).property ⟨U, ho, hm, (mk_le_mk_of_subset hu).trans_lt
      (mk_insert_le.trans_lt (add_one_lt_of_lt (aleph0_le_mk X) hs))⟩
  obtain ⟨e⟩ := TorontoSpace.out D (Cardinal.eq.mp hd.symm)
  obtain ⟨U, ho, hu, hs⟩ := (e x).property
  let f : X → X := Subtype.val ∘ e
  have hf : Topology.IsEmbedding f := Topology.IsEmbedding.subtypeVal.comp e.isEmbedding
  refine ⟨f ⁻¹' U, ho.preimage hf.continuous, hu, ?_⟩
  rw [← mk_image_eq hf.injective]
  exact (mk_le_mk_of_subset (image_preimage_subset f U)).trans_lt hs

/-- At the first uncountable cardinal, all smaller neighbourhoods are countable. -/
theorem locallyCountable [HasIsolatedPoint X] (hc : #X = ℵ₁) : LocallyCountableSpace X := by
  have : Infinite X := aleph0_le_mk_iff.mp (by rw [hc]; exact aleph0_lt_aleph_one.le)
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, ho, hu, hs⟩ := small_neighbourhood x
  exact ⟨U, ho.mem_nhds hu, le_aleph0_iff_set_countable.mp
    (lt_aleph_one_iff.mp (hs.trans_eq hc))⟩

/-- Some open cover has no subcover of size smaller than the cofinality of the space's
cardinality. -/
theorem cover_bound [Infinite X] [HasIsolatedPoint X] :
    ∃ U : X → Set X, (∀ x, IsOpen (U x)) ∧ (∀ x, x ∈ U x) ∧
      ∀ S : Set X, (⋃ i ∈ S, U i) = Set.univ → (#X).ord.cof ≤ #S := by
  choose U ho hu hs using small_neighbourhood (X := X)
  refine ⟨U, ho, hu, fun S hcov ↦ le_of_not_gt fun hS ↦ ?_⟩
  have h (x : X) : ∃ i : S, x ∈ U i.val := by
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (show x ∈ ⋃ i ∈ S, U i by rw [hcov]; trivial)
    exact ⟨⟨i, hi⟩, hx⟩
  choose f hf using h
  obtain ⟨i, hi⟩ := infinite_pigeonhole f (aleph0_le_mk X) hS
  have hsub : f ⁻¹' {i} ⊆ U i.val := by
    rintro x (hx : f x = i)
    exact hx ▸ hf x
  exact (hs i.val).not_ge (hi ▸ mk_le_mk_of_subset hsub)

/-- Compact Toronto spaces with isolated points are finite. -/
theorem finite_of_compact [CompactSpace X] [HasIsolatedPoint X] : Finite X := by
  by_contra hn
  have : Infinite X := ⟨hn⟩
  obtain ⟨U, ho, hu, hb⟩ := cover_bound (X := X)
  obtain ⟨S, hcov⟩ := CompactSpace.elim_nhds_subcover U fun x ↦ (ho x).mem_nhds (hu x)
  have hcf : ℵ₀ ≤ (#X).ord.cof := Ordinal.aleph0_le_cof_iff.mpr
    (Ordinal.one_lt_cof_iff.mpr (isSuccLimit_ord (aleph0_le_mk X)))
  exact S.finite_toSet.lt_aleph0.not_ge (hcf.trans (hb S hcov))

/-- A countable subcover by smaller neighbourhoods contradicts uncountable cofinality. -/
theorem not_lindelof [HasIsolatedPoint X] (hc : ℵ₀ < (#X).ord.cof) :
    ¬LindelofSpace X := by
  intro hl
  have : Infinite X := aleph0_le_mk_iff.mp (hc.le.trans (Ordinal.cof_ord_le _))
  obtain ⟨U, ho, hu, hb⟩ := cover_bound (X := X)
  obtain ⟨S, hS, hcov⟩ := LindelofSpace.elim_nhds_subcover U fun x ↦ (ho x).mem_nhds (hu x)
  exact hc.not_ge ((hb S hcov).trans (le_aleph0_iff_set_countable.mpr hS))

/-- The first uncountable cardinal has uncountable cofinality. -/
theorem not_lindelof_aleph_one [HasIsolatedPoint X] (hc : #X = ℵ₁) :
    ¬LindelofSpace X :=
  not_lindelof (by rw [hc, isRegular_aleph_one.cof_ord]; exact aleph0_lt_aleph_one)

/-- The continuum has uncountable cofinality by König's theorem. -/
theorem not_lindelof_continuum [HasIsolatedPoint X] (hc : #X = 𝔠) :
    ¬LindelofSpace X :=
  not_lindelof (by rw [hc, continuum]; exact lt_cof_ord_power le_rfl one_lt_two)

/-- The power of the continuum also has uncountable cofinality. -/
theorem not_lindelof_power_continuum [HasIsolatedPoint X] (hc : #X = 2 ^ 𝔠) :
    ¬LindelofSpace X :=
  not_lindelof (by
    rw [hc]
    exact aleph0_lt_continuum.trans (lt_cof_ord_power aleph0_lt_continuum.le one_lt_two))

end TopologyByExample.TorontoCovers
