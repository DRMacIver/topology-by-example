/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularOpenFiniteness
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.ClosureCovers
import Mathlib.Tactic.TypeStar

/-!
# Consequences of finite cellularity

A finite decomposition into irreducible components gives a finite
choice with dense union from any open cover. If the space is Hausdorff,
each of the components is a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A choice of one point per disjoint open set gives a discrete subspace. -/
theorem NoInfiniteDiscreteSubspace.noCellularSequence [h : NoInfiniteDiscreteSubspace X] :
    NoCellularSequence X := by
  intro U ho hn hd
  choose f hf using hn
  have hi : Function.Injective f := by
    intro i j he
    by_contra hne
    exact disjoint_left.mp (hd hne) (hf i) (he.symm ▸ hf j)
  refine (infinite_range_of_injective hi) (h.out _ ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨_, ho i, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hf i, mem_range_self _⟩)⟩
  rintro _ ⟨hj, j, rfl⟩
  have he : i = j := by
    by_contra hne
    exact disjoint_left.mp (hd hne) hj (hf j)
  subst j
  rfl

/-- Countability of the regular open algebra follows already from finiteness
of all discrete subspaces. -/
theorem NoInfiniteDiscreteSubspace.regularOpens [NoInfiniteDiscreteSubspace X] :
    CountablyManyRegularOpenSets X :=
  NoInfiniteDiscreteSubspace.noCellularSequence.countablyManyRegularOpenSets

namespace CountablyManyRegularOpenSets

/-- A hyperconnected space has no two disjoint nonempty open sets. -/
theorem of_preirreducible [PreirreducibleSpace X] : CountablyManyRegularOpenSets X := by
  apply NoCellularSequence.countablyManyRegularOpenSets
  intro U ho hn hd
  obtain ⟨x, hx, hx'⟩ := nonempty_preirreducible_inter (ho 0) (ho 1) (hn 0) (hn 1)
  exact disjoint_left.mp (hd Nat.zero_ne_one) hx hx'

variable [h : CountablyManyRegularOpenSets X]

/-- Every disjoint family of nonempty open sets is finite. -/
theorem finite_cellular (S : Set (Set X)) (ho : ∀ U ∈ S, IsOpen U ∧ U.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Finite := by
  by_contra hn
  let f := Set.Infinite.natEmbedding S hn
  refine noCellularSequence (fun n ↦ (f n).val) (fun n ↦ (ho _ (f n).property).1)
    (fun n ↦ (ho _ (f n).property).2) ?_
  exact fun i j hij ↦ hd (f i).property (f j).property
    (fun e ↦ hij (f.injective (Subtype.ext e)))

/-- In particular the countable chain condition holds. -/
theorem ccc (S : Set (Set X)) (ho : ∀ U ∈ S, IsOpen U ∧ U.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable :=
  (finite_cellular S ho hd).countable

/-- A Hausdorff space with finite cellularity is finite. -/
theorem finite_of_t2 [T2Space X] : Finite X := by
  have hc := countablyManyRegularOpenSets_iff_components.mp h
  have hfin := hc.sUnion fun Z hz ↦ hz.1.2.subsingleton.finite
  rwa [sUnion_irreducibleComponents, finite_univ_iff] at hfin

/-- Choose one cover member meeting each component.
The closures of the finitely many sets chosen cover the space. -/
theorem quasiHClosed : QuasiHClosedSpace X := by
  intro 𝒰 ho hcov
  have hc := countablyManyRegularOpenSets_iff_components.mp h
  have : Finite (irreducibleComponents X) := hc.to_subtype
  have hit (Z : irreducibleComponents X) :
      ∃ U ∈ 𝒰, Z.val ⊆ closure U := by
    obtain ⟨z, hz⟩ := Z.property.1.1
    obtain ⟨U, hu, hz'⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ z : z ∈ ⋃₀ 𝒰)
    exact ⟨U, hu, (subset_closure_inter_of_isPreirreducible_of_isOpen
      Z.property.1.2 (ho U hu) ⟨z, hz, hz'⟩).trans (closure_mono inter_subset_right)⟩
  choose U hU hs using hit
  refine ⟨range U, range_subset_iff.mpr hU, finite_range _, fun x ↦ ?_⟩
  let Z : irreducibleComponents X :=
    ⟨irreducibleComponent x, irreducibleComponent_mem_irreducibleComponents x⟩
  exact ⟨_, mem_range_self Z, hs Z mem_irreducibleComponent⟩

end CountablyManyRegularOpenSets

/-- Equivalent forms of finiteness for the regular open algebra. -/
theorem finite_regularOpen_iffs :
    (CountablyManyRegularOpenSets X ↔ {U : Set X | IsRegularOpen U}.Finite) ∧
    (CountablyManyRegularOpenSets X ↔ (irreducibleComponents X).Finite) ∧
    (CountablyManyRegularOpenSets X ↔ ∀ S : Set (Set X),
      (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Finite) := by
  refine ⟨⟨fun _ ↦ CountablyManyRegularOpenSets.finite, fun h ↦ h.countable.to_subtype⟩,
    countablyManyRegularOpenSets_iff_components,
    ⟨fun _ ↦ CountablyManyRegularOpenSets.finite_cellular, fun h ↦ ?_⟩⟩
  apply NoCellularSequence.countablyManyRegularOpenSets
  intro U ho hn hd
  have hi : Function.Injective U := by
    intro i j he
    by_contra hne
    obtain ⟨x, hx⟩ := hn i
    exact disjoint_left.mp (hd hne) hx (he ▸ hx)
  apply infinite_range_of_injective hi
  apply h
  · rintro _ ⟨n, rfl⟩
    exact ⟨ho n, hn n⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact hd (fun he ↦ hne (congrArg U he))

end TopologyByExample
