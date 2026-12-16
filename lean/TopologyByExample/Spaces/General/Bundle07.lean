/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.List.OfFn
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Logic.Equiv.List
public import Mathlib.NumberTheory.Divisors
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.NotNormal
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle04
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.General.Bundle07`

Consolidated from 27 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DivisorTopology
section _Consolidated_001

/-!
# The divisor topology

The *divisor topology* is the set `{2, 3, 4, …}` of natural numbers at least `2` whose open sets
are the sets closed under taking divisors (at least `2`): a set `U` is open if `m ∣ n` and
`n ∈ U` imply `m ∈ U`. These are the lower sets of the divisibility order, so the space is
Mathlib's lower set topology of that partial order, and the smallest neighbourhood of `n` is the
set of its divisors.

## Choice of type

`TopologyByExample.DivisorTopology` is a structure wrapping a natural number `val` with
`2 ≤ val`, so that the usual order of `ℕ` does not leak in. It carries the divisibility order
(`TopologyByExample.DivisorTopology.le_def`) and the topology `Topology.lowerSet`, with the
instance `Topology.IsLowerSet`.

## The values

* `TopologyByExample.DivisorTopology.instAlexandrovDiscrete` (Alexandrov, by instance),
  `instCountable`, `anticompactSpace` (compact sets are finite);
* `ultraconnectedSpace`: the closures of `m` and `n` meet at `m * n`;
* `scatteredSpace`: a divisibility-minimal element of a set is isolated in it;
* `not_preirreducibleSpace`: `{2}` and `{3}` are disjoint open sets;
* `not_completelyNormalSpace`: `4` and `6` are separated but every neighbourhood of either
  contains `2`;
* `not_semiregularSpace`: the interior of the closure of `{2, 4}` contains `8`;
* `not_countablyParacompactSpace`: the cover by the sets of divisors has no locally finite open
  refinement;
* `not_locallyRelativelyCompactSpace`: the closure of every neighbourhood of `2` contains the
  even numbers, which form an infinite closed set.

## Results

* `TopologyByExample.DivisorTopology.closure_singleton`: the closure of `n` is the set of its
  multiples;
* `TopologyByExample.DivisorTopology.isOpen_singleton_iff`: the isolated points are the primes.

## References

The space is π-Base's S000049 (CC BY 4.0) and Example 57 of *Counterexamples in Topology*.

## Tags

divisor topology, Alexandrov topology, lower set topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The divisor topology: the natural numbers at least `2`, ordered by divisibility, whose open
sets are the sets closed under taking divisors (the lower set topology). -/
@[ext]
structure DivisorTopology : Type where
  /-- The natural number. -/
  val : ℕ
  /-- It is at least `2`. -/
  two_le : 2 ≤ val

namespace DivisorTopology

/-- An element is determined by its number. -/
theorem val_injective : Function.Injective val := fun _ _ ↦ DivisorTopology.ext

/-- Every element is positive. -/
theorem val_pos (a : DivisorTopology) : 0 < a.val := by have := a.two_le; omega

/-- The divisibility order. -/
instance : PartialOrder DivisorTopology where
  le a b := a.val ∣ b.val
  le_refl _ := dvd_refl _
  le_trans _ _ _ := dvd_trans
  le_antisymm _ _ h h' := DivisorTopology.ext (Nat.dvd_antisymm h h')

/-- The order is divisibility. -/
theorem le_def {a b : DivisorTopology} : a ≤ b ↔ a.val ∣ b.val := Iff.rfl

/-- The topology whose open sets are the sets closed under taking divisors. -/
instance : TopologicalSpace DivisorTopology := Topology.lowerSet DivisorTopology

/-- The topology is the lower set topology of divisibility. -/
instance : Topology.IsLowerSet DivisorTopology := ⟨rfl⟩

/-- The divisor topology is nonempty: it contains `2`. -/
instance : Nonempty DivisorTopology := ⟨⟨2, le_rfl⟩⟩

/-- The divisor topology is countable. -/
instance instCountable : Countable DivisorTopology := val_injective.countable

/-- The divisor topology is Alexandrov: open sets are the lower sets. -/
instance instAlexandrovDiscrete : AlexandrovDiscrete DivisorTopology := inferInstance

/-- The point `2`. -/
def two : DivisorTopology := ⟨2, le_rfl⟩

/-- The open sets are the sets closed under taking divisors. -/
theorem isOpen_iff {s : Set DivisorTopology} :
    IsOpen s ↔ ∀ a b : DivisorTopology, a.val ∣ b.val → b ∈ s → a ∈ s :=
  Topology.IsLowerSet.isOpen_iff_isLowerSet.trans
    ⟨fun h _ _ hab hb ↦ h hab hb, fun h _ _ hab hb ↦ h _ _ hab hb⟩

/-- The set of divisors of `a` (the closed initial ray `Iic a`) is open. -/
theorem isOpen_Iic (a : DivisorTopology) : IsOpen (Iic a) :=
  Topology.IsLowerSet.isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic a)

/-- The set of divisors of `a` is finite. -/
theorem finite_Iic (a : DivisorTopology) : (Iic a).Finite :=
  ((a.val.divisors.finite_toSet).preimage val_injective.injOn).subset fun _ hx ↦
    Nat.mem_divisors.2 ⟨le_def.1 hx, a.val_pos.ne'⟩

/-- The closure of a point `a` is the set of its multiples. -/
theorem closure_singleton (a : DivisorTopology) :
    closure {a} = {b : DivisorTopology | a.val ∣ b.val} :=
  Topology.IsLowerSet.closure_singleton

/-- The isolated points of the divisor topology are exactly the primes. -/
theorem isOpen_singleton_iff (a : DivisorTopology) : IsOpen ({a} : Set DivisorTopology) ↔
    a.val.Prime := by
  rw [isOpen_iff, Nat.prime_def]
  refine ⟨fun h ↦ ⟨a.two_le, fun m hm ↦ ?_⟩, fun h b c hbc hc ↦ ?_⟩
  · rcases Nat.lt_or_ge m 2 with hm2 | hm2
    · obtain rfl | rfl : m = 0 ∨ m = 1 := by omega
      · exact absurd (Nat.eq_zero_of_zero_dvd hm) a.val_pos.ne'
      · exact Or.inl rfl
    · exact Or.inr (congrArg val (h ⟨m, hm2⟩ a hm rfl))
  · rw [mem_singleton_iff] at hc ⊢
    subst hc
    rcases h.2 b.val hbc with h1 | h1
    · exact absurd b.two_le (by omega)
    · exact DivisorTopology.ext h1

/-- Every compact subset of the divisor topology is finite. -/
theorem anticompactSpace : AnticompactSpace DivisorTopology :=
  ⟨fun _ hs ↦ Topology.IsLowerSet.finite_of_isCompact finite_Iic hs⟩

/-- The divisor topology is ultraconnected: the closures of `a` and `b` meet at `a * b`. -/
theorem ultraconnectedSpace : UltraconnectedSpace DivisorTopology := by
  refine ⟨fun a b ↦ ⟨⟨a.val * b.val, ?_⟩, ?_, ?_⟩⟩
  · have := a.two_le; have := b.two_le; nlinarith
  · rw [closure_singleton]; exact Dvd.intro _ rfl
  · rw [closure_singleton]; exact Dvd.intro_left _ rfl

/-- Divisibility is well-founded on the divisor topology: a proper divisor is smaller. -/
instance : WellFoundedLT DivisorTopology :=
  StrictMono.wellFoundedLT (f := val) fun _ b h ↦
    lt_of_le_of_ne (Nat.le_of_dvd b.val_pos (le_def.1 h.le)) fun he ↦ h.ne (DivisorTopology.ext he)

/-- The divisor topology is scattered: a divisibility-minimal element of a nonempty set is
isolated in it. -/
theorem scatteredSpace : ScatteredSpace DivisorTopology := Topology.IsLowerSet.scatteredSpace

/-- The divisor topology is not hyperconnected: `{2}` and `{3}` are disjoint nonempty open
sets. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace DivisorTopology := fun h ↦ by
  let three : DivisorTopology := ⟨3, by norm_num⟩
  obtain ⟨z, -, hz2, hz3⟩ := h.isPreirreducible_univ (Iic two) (Iic three) (isOpen_Iic _)
    (isOpen_Iic _) ⟨two, trivial, mem_Iic.2 le_rfl⟩ ⟨three, trivial, mem_Iic.2 le_rfl⟩
  have h2 : z.val ∣ 2 := hz2
  have h3 : z.val ∣ 3 := hz3
  have := Nat.le_of_dvd (by norm_num) h2
  have hz : z.val = 2 := by have := z.two_le; omega
  rw [hz] at h3
  norm_num at h3

/-- The divisor topology is not completely normal: `{4}` and `{6}` are separated, but every
neighbourhood of either contains `2`. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace DivisorTopology := fun h ↦ by
  let a : DivisorTopology := ⟨4, by norm_num⟩
  let b : DivisorTopology := ⟨6, by norm_num⟩
  have hab : Disjoint (closure {a}) {b} := by
    rw [closure_singleton, disjoint_singleton_right]
    change ¬(4 ∣ 6)
    decide
  have hba : Disjoint ({a} : Set DivisorTopology) (closure {b}) := by
    rw [closure_singleton, disjoint_singleton_left]
    change ¬(6 ∣ 4)
    decide
  have := h.completely_normal hab hba
  rw [nhdsSet_singleton, nhdsSet_singleton, Topology.IsLowerSet.nhds_eq_principal_Iic,
    Topology.IsLowerSet.nhds_eq_principal_Iic, disjoint_principal_principal] at this
  exact this.ne_of_mem (show two ≤ a from (by decide : (2 : ℕ) ∣ 4))
    (show two ≤ b from (by decide : (2 : ℕ) ∣ 6)) rfl

/-- The divisor topology is not semiregular: the only open set containing `4` inside the set
`{2, 4}` of its divisors is that set, and the interior of its closure contains `8`. -/
theorem not_semiregularSpace : ¬SemiregularSpace DivisorTopology := fun h ↦ by
  let a : DivisorTopology := ⟨4, by norm_num⟩
  let e : DivisorTopology := ⟨8, by norm_num⟩
  obtain ⟨t, ht, hat, hts⟩ :=
    h.isTopologicalBasis.mem_nhds_iff.1 ((isOpen_Iic a).mem_nhds (mem_Iic.2 le_rfl))
  have ht' : interior (closure t) = t := ht
  have hto : IsOpen t := ht' ▸ isOpen_interior
  have htwo : two ∈ t :=
    Topology.IsLowerSet.isOpen_iff_isLowerSet.1 hto
      (show two ≤ a from (by decide : (2 : ℕ) ∣ 4)) hat
  have he : e ∈ interior (closure t) := by
    rw [mem_interior_iff_mem_nhds, Topology.IsLowerSet.nhds_eq_principal_Iic, mem_principal,
      Topology.IsLowerSet.closure_eq_upperClosure]
    intro x hx
    have hx8 : x.val ∣ 8 := hx
    refine mem_upperClosure.2 ⟨two, htwo, ?_⟩
    change 2 ∣ x.val
    obtain ⟨k, -, hk⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 (show x.val ∣ 2 ^ 3 from hx8)
    have hk0 : k ≠ 0 := by
      rintro rfl
      have := x.two_le
      rw [hk, pow_zero] at this
      omega
    rw [hk]
    exact dvd_pow_self 2 hk0
  rw [ht'] at he
  have : (8 : ℕ) ∣ 4 := hts he
  norm_num at this

/-- The even numbers, the multiples of `2`, form an infinite set. -/
theorem infinite_Ici_two : (Ici two).Infinite :=
  infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (⟨2 * (n + 1), by omega⟩ : DivisorTopology))
    (fun m n h ↦ by have := congrArg val h; simp at this; omega)
    fun n ↦ show (2 : ℕ) ∣ 2 * (n + 1) from Dvd.intro _ rfl

/-- The divisor topology is not countably paracompact: in a locally finite open refinement of
the countable cover by the sets of divisors every member is finite, and every member containing
an even number contains `2`, so finitely many finite members would cover the even numbers. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace DivisorTopology := fun h ↦ by
  obtain ⟨V, hVo, hVU, hlf, hVref⟩ := h.locallyFinite_refinement (range Iic) (countable_range _)
    (by rintro _ ⟨a, rfl⟩; exact isOpen_Iic a)
    (eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨Iic x, mem_range_self x, mem_Iic.2 le_rfl⟩)
  have hfin : ∀ v ∈ V, v.Finite := fun v hv ↦ by
    obtain ⟨_, ⟨a, rfl⟩, hva⟩ := hVref v hv
    exact (finite_Iic a).subset hva
  obtain ⟨s, hs, hsfin⟩ := hlf two
  have h2s : two ∈ s := mem_of_mem_nhds hs
  refine infinite_Ici_two ((hsfin.biUnion fun i _ ↦ hfin i i.property).subset fun x hx ↦ ?_)
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 (hVU ▸ mem_univ x)
  refine mem_iUnion₂.2 ⟨⟨v, hvV⟩, ⟨two, ?_, h2s⟩, hxv⟩
  exact Topology.IsLowerSet.isOpen_iff_isLowerSet.1 (hVo v hvV) hx hxv

/-- The divisor topology is not locally relatively compact: the closure of a neighbourhood of
`2` contains the even numbers, a closed infinite set, and compact sets are finite. -/
theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace DivisorTopology :=
  fun h ↦ by
  obtain ⟨U, -, hU2, hU⟩ := h.exists_isOpen_isCompact_closure two
  have hsub : Ici two ⊆ closure U := by
    rw [← Topology.IsLowerSet.closure_singleton]
    exact closure_mono (singleton_subset_iff.2 hU2)
  have hK : IsCompact (Ici two) := hU.of_isClosed_subset
    (Topology.IsLowerSet.closure_singleton (a := two) ▸ isClosed_closure) hsub
  exact infinite_Ici_two (anticompactSpace.finite_of_isCompact _ hK)

end DivisorTopology

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DivisorMetacompactness
section _Consolidated_002

/-!
# Covering obstruction for the divisor topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.DivisorTopology

/-- The divisor cover has no point-finite open refinement: the members meeting the
multiples of two all contain two, but each refinement member is finite. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace DivisorTopology := by
  intro h
  obtain ⟨V, hVo, hVU, hpf, hVref⟩ := h.pointFinite_refinement (range Iic) (countable_range _)
    (by rintro _ ⟨a, rfl⟩; exact isOpen_Iic a)
    (eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨Iic x, mem_range_self x, mem_Iic.2 le_rfl⟩)
  have hfin : ∀ v ∈ V, v.Finite := fun v hv ↦ by
    obtain ⟨_, ⟨a, rfl⟩, hva⟩ := hVref v hv
    exact (finite_Iic a).subset hva
  refine infinite_Ici_two (((hpf two).biUnion fun i _ ↦ hfin i i.property).subset
    fun x hx ↦ ?_)
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 (hVU ▸ mem_univ x)
  refine mem_iUnion₂.2 ⟨⟨v, hvV⟩, ?_, hxv⟩
  exact Topology.IsLowerSet.isOpen_iff_isLowerSet.1 (hVo v hvV) hx hxv

end TopologyByExample.DivisorTopology

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.Ellentuck
section _Consolidated_003

/-!
# The Ellentuck topology on infinite subsets of the natural numbers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Filter TopologicalSpace
namespace TopologyByExample

/-- Infinite subsets of the natural numbers, with the Ellentuck topology below. -/
def Ellentuck := {A : Set ℕ // A.Infinite}

namespace Ellentuck

/-- The infinite set represented by a point. -/
def val (A : Ellentuck) : Set ℕ := Subtype.val A

/-- The underlying set of a point is infinite. -/
theorem infinite_val (A : Ellentuck) : (val A).Infinite := A.property

/-- A point is determined by its underlying set. -/
theorem val_injective : Function.Injective val := Subtype.val_injective

/-- A finite stem and an upper reservoir determine a basic set. -/
def basic (s : Finset ℕ) (A : Set ℕ) : Set Ellentuck :=
  {B | (s : Set ℕ) ⊆ val B ∧ val B ⊆ A}

/-- Openness is witnessed by a finite stem at each infinite set. -/
instance : TopologicalSpace Ellentuck where
  IsOpen U := ∀ B ∈ U, ∃ s : Finset ℕ, (s : Set ℕ) ⊆ val B ∧ basic s (val B) ⊆ U
  isOpen_univ := fun B _ ↦ ⟨∅, by simp, subset_univ _⟩
  isOpen_inter := by
    intro U V hU hV B hB
    obtain ⟨s, hs, hsU⟩ := hU B hB.1
    obtain ⟨t, ht, htV⟩ := hV B hB.2
    refine ⟨s ∪ t, ?_, fun C hC ↦ ⟨hsU ⟨?_, hC.2⟩, htV ⟨?_, hC.2⟩⟩⟩
    · simpa using union_subset hs ht
    · exact fun k hk ↦ hC.1 (Finset.mem_union_left t hk)
    · exact fun k hk ↦ hC.1 (Finset.mem_union_right s hk)
  isOpen_sUnion := by
    intro S hS B hB
    obtain ⟨U, hU, hBU⟩ := mem_sUnion.mp hB
    obtain ⟨s, hs, hsU⟩ := hS U hU B hBU
    exact ⟨s, hs, hsU.trans (subset_sUnion_of_mem hU)⟩

/-- The interval basic sets are open. -/
theorem isOpen_basic (s : Finset ℕ) (A : Set ℕ) : IsOpen (basic s A) := by
  intro B hB
  exact ⟨s, hB.1, fun C hC ↦ ⟨hC.1, hC.2.trans hB.2⟩⟩

/-- The finite stems give a neighborhood basis at each point. -/
theorem hasBasis (B : Ellentuck) :
    (𝓝 B).HasBasis (fun s : Finset ℕ ↦ (s : Set ℕ) ⊆ val B) (fun s ↦ basic s (val B)) := by
  refine ⟨fun U ↦ ⟨?_, ?_⟩⟩
  · intro hU
    obtain ⟨V, hVU, hVo, hBV⟩ := mem_nhds_iff.mp hU
    obtain ⟨s, hs, hsV⟩ := hVo B hBV
    exact ⟨s, hs, hsV.trans hVU⟩
  · rintro ⟨s, hs, hsU⟩
    exact mem_of_superset ((isOpen_basic s (val B)).mem_nhds ⟨hs, subset_rfl⟩) hsU

/-- There are only countably many finite stems. -/
instance : FirstCountableTopology Ellentuck :=
  ⟨fun B ↦ (hasBasis B).isCountablyGenerated⟩

/-- Every interval basic set is closed. -/
theorem isClosed_basic (s : Finset ℕ) (A : Set ℕ) : IsClosed (basic s A) := by
  classical
  apply isOpen_compl_iff.mp
  intro B hB
  by_cases hs : (s : Set ℕ) ⊆ val B
  · have hn : ¬ val B ⊆ A := fun h ↦ hB ⟨hs, h⟩
    obtain ⟨k, hkB, hkA⟩ := not_subset.mp hn
    refine ⟨{k}, by simpa using (singleton_subset_iff.mpr hkB), ?_⟩
    intro C hC hCA
    exact hkA (hCA.2 (hC.1 (by simp)))
  · refine ⟨∅, by simp, ?_⟩
    intro C hC hCA
    exact hs (hCA.1.trans hC.2)

/-- The clopen interval sets form a base. -/
instance : ZeroDimensionalSpace Ellentuck := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun (U : Set Ellentuck) (h : IsClopen U) ↦ h.isOpen)
  intro B U hBU hU
  obtain ⟨s, hs, hsU⟩ := hU B hBU
  exact ⟨basic s (val B), ⟨isClosed_basic _ _, isOpen_basic _ _⟩,
    ⟨hs, subset_rfl⟩, hsU⟩

/-- Singletons are closed. -/
instance : T1Space Ellentuck := by
  constructor
  intro A
  apply isOpen_compl_iff.mp
  intro B hB
  by_cases hAB : val A ⊆ val B
  · have hBA : ¬ val B ⊆ val A := fun h ↦ hB (val_injective (Subset.antisymm h hAB))
    obtain ⟨k, hkB, hkA⟩ := not_subset.mp hBA
    refine ⟨{k}, by simpa using (singleton_subset_iff.mpr hkB), ?_⟩
    rintro C hC rfl
    exact hkA (hC.1 (by simp))
  · refine ⟨∅, by simp, ?_⟩
    rintro C hC rfl
    exact hAB hC.2

/-- The whole set of natural numbers is an Ellentuck point. -/
def whole : Ellentuck := ⟨univ, infinite_univ⟩

instance : Nonempty Ellentuck := ⟨whole⟩

/-- No infinite subset is isolated: remove a point beyond the finite stem. -/
theorem not_isOpen_singleton (B : Ellentuck) : ¬ IsOpen ({B} : Set Ellentuck) := by
  intro h
  obtain ⟨s, hs, hsub⟩ := h B rfl
  obtain ⟨k, hkB, hks⟩ := (infinite_val B).exists_notMem_finite s.finite_toSet
  let C : Ellentuck := ⟨val B \ {k}, (infinite_val B).sdiff (finite_singleton k)⟩
  have hCB : C ∈ basic s (val B) := by
    refine ⟨fun j hj ↦ ⟨hs hj, ?_⟩, sdiff_subset⟩
    intro he
    exact hks (mem_singleton_iff.mp he ▸ hj)
  have he : C = B := hsub hCB
  have hk : k ∉ val C := by simp [C, val]
  exact hk (he.symm ▸ hkB)

/-- Initial-segment basic sets in the source's convention. -/
def prefixBasic (s : Finset ℕ) (A : Set ℕ) : Set Ellentuck :=
  {B | (s : Set ℕ) ⊆ val B ∧ val B ⊆ (s : Set ℕ) ∪ A ∧
    ∀ k ∈ val B, k ∉ s → ∀ j ∈ s, j < k}

/-- The source's initial-segment basic sets are open. -/
theorem isOpen_prefixBasic (s : Finset ℕ) (A : Set ℕ) : IsOpen (prefixBasic s A) := by
  intro B hB
  exact ⟨s, hB.1, fun C hC ↦ ⟨hC.1, hC.2.trans hB.2.1,
    fun k hk hks j hj ↦ hB.2.2 k (hC.2 hk) hks j hj⟩⟩

/-- Initial-segment basic sets form a neighborhood basis for the defined topology. -/
theorem exists_prefixBasic_subset {B : Ellentuck} {U : Set Ellentuck}
    (hU : IsOpen U) (hBU : B ∈ U) :
    ∃ s : Finset ℕ, B ∈ prefixBasic s (val B) ∧ prefixBasic s (val B) ⊆ U := by
  classical
  obtain ⟨t, ht, htU⟩ := hU B hBU
  obtain ⟨n, hn⟩ := t.exists_nat_subset_range
  let s := (Finset.range n).filter (fun k ↦ k ∈ val B)
  have hsB : (s : Set ℕ) ⊆ val B := fun k hk ↦ (Finset.mem_filter.mp hk).2
  have hts : (t : Set ℕ) ⊆ s := by
    intro k hk
    exact Finset.mem_filter.mpr ⟨hn hk, ht hk⟩
  refine ⟨s, ⟨hsB, subset_union_right, ?_⟩, ?_⟩
  · intro k hk hks j hjs
    have hjn := Finset.mem_range.mp (Finset.mem_filter.mp hjs).1
    have hkn : n ≤ k := by
      by_contra! hkn
      exact hks (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hkn, hk⟩)
    exact hjn.trans_le hkn
  · intro C hC
    apply htU
    exact ⟨hts.trans hC.1, hC.2.1.trans (union_subset hsB subset_rfl)⟩

/-- The Ellentuck topology has no isolated point. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Ellentuck := by
  rintro ⟨B, hB⟩
  exact not_isOpen_singleton B hB

/-- Coding an arbitrary set on odd numbers while retaining every even number. -/
def code (A : Set ℕ) : Ellentuck :=
  ⟨range (fun n : ℕ ↦ 2 * n) ∪ (fun n : ℕ ↦ 2 * n + 1) '' A,
    (Set.infinite_range_of_injective (show Function.Injective (fun n : ℕ ↦ 2 * n) from by
      intro a b h; dsimp at h; omega)).mono
      subset_union_left⟩

/-- Odd membership recovers the coded set. -/
theorem odd_mem_code (A : Set ℕ) (n : ℕ) : 2 * n + 1 ∈ val (code A) ↔ n ∈ A := by
  change (2 * n + 1 ∈ range (fun k : ℕ ↦ 2 * k) ∪ (fun k : ℕ ↦ 2 * k + 1) '' A) ↔ n ∈ A
  constructor
  · rintro (⟨k, hk⟩ | ⟨k, hk, he⟩)
    · dsimp at hk; omega
    · have : k = n := by dsimp at he; omega
      simpa [this] using hk
  · intro hn
    exact Or.inr ⟨n, hn, rfl⟩

/-- Different subsets give different infinite coded sets. -/
theorem code_injective : Function.Injective code := by
  intro A B h
  ext n
  rw [← odd_mem_code A n, ← odd_mem_code B n, h]

/-- The infinite-subset carrier has continuum cardinality. -/
theorem cardinality_continuum : CardinalityContinuum Ellentuck := by
  have he : Cardinal.mk (Set ℕ) = Cardinal.continuum := by
    rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
  exact le_antisymm ((Cardinal.mk_le_of_injective val_injective).trans_eq he)
    (he ▸ Cardinal.mk_le_of_injective code_injective)

end Ellentuck
end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.EllentuckAlmostDisjoint
section _Consolidated_004

/-!
# Almost disjoint branches in the Ellentuck space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.Ellentuck

/-- The first n bits of a binary sequence. -/
def bitPrefix (x : ℕ → Bool) (n : ℕ) : List Bool := List.ofFn (fun i : Fin n ↦ x i)

/-- Code a finite binary bitPrefix by a natural number. -/
def prefixCode (x : ℕ → Bool) (n : ℕ) : ℕ := Encodable.encode (bitPrefix x n)

/-- Prefix codes remember their lengths. -/
theorem prefixCode_length {x y : ℕ → Bool} {m n : ℕ}
    (h : prefixCode x m = prefixCode y n) : m = n := by
  have he : bitPrefix x m = bitPrefix y n := Encodable.encode_injective h
  simpa [bitPrefix] using congrArg List.length he

/-- The codes along one branch are distinct. -/
theorem prefixCode_injective (x : ℕ → Bool) : Function.Injective (prefixCode x) :=
  fun _ _ h ↦ prefixCode_length h

/-- An infinite set of codes along one binary branch. -/
def branch (x : ℕ → Bool) : Ellentuck :=
  ⟨range (prefixCode x), Set.infinite_range_of_injective (prefixCode_injective x)⟩

/-- Equal bitPrefix codes agree at every earlier coordinate. -/
theorem prefixCode_agree {x y : ℕ → Bool} {m n k : ℕ}
    (h : prefixCode x m = prefixCode y n) (hk : k < m) : x k = y k := by
  have he := prefixCode_length h
  subst n
  have hl : bitPrefix x m = bitPrefix y m := Encodable.encode_injective h
  have hb := congrArg (fun l : List Bool ↦ l[k]?) hl
  simpa [bitPrefix, hk] using hb

/-- Different branches have finite intersection. -/
theorem finite_inter_branch {x y : ℕ → Bool} (hxy : x ≠ y) :
    (val (branch x) ∩ val (branch y)).Finite := by
  classical
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hxy
  apply ((finite_Iic k).image (prefixCode x)).subset
  rintro a ⟨⟨m, rfl⟩, ⟨n, hn⟩⟩
  refine ⟨m, ?_, rfl⟩
  exact le_of_not_gt fun hkm ↦ hk (prefixCode_agree hn.symm hkm)

/-- Infinite reservoirs with finite intersection give disjoint basic sets. -/
theorem disjoint_basic_of_finite_inter {A B : Set ℕ} (h : (A ∩ B).Finite) :
    Disjoint (basic ∅ A) (basic ∅ B) := by
  apply Set.disjoint_left.mpr
  intro C hCA hCB
  exact (infinite_val C) (h.subset (subset_inter hCA.2 hCB.2))

/-- The branch neighborhoods are pairwise disjoint and nonempty. -/
theorem pairwise_disjoint_branch_basic :
    Pairwise (fun x y : ℕ → Bool ↦ Disjoint (basic ∅ (val (branch x)))
      (basic ∅ (val (branch y)))) :=
  fun _ _ h ↦ disjoint_basic_of_finite_inter (finite_inter_branch h)

/-- The Ellentuck space has uncountably many disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬ ∀ S : Set (Set Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  classical
  intro h
  let f : (ℕ → Bool) → Set Ellentuck := fun x ↦ basic ∅ (val (branch x))
  have hne (x : ℕ → Bool) : (f x).Nonempty := ⟨branch x, by simp [f, basic]⟩
  have hfi : Function.Injective f := by
    intro x y he
    by_contra hxy
    have hd := pairwise_disjoint_branch_basic hxy
    obtain ⟨B, hB⟩ := hne x
    have hBy : B ∈ f y := by rw [← he]; exact hB
    exact Set.disjoint_left.mp hd hB hBy
  have hc := h (range f) (by
    rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_basic _ _, hne x⟩) (by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
      exact pairwise_disjoint_branch_basic (fun he ↦ hxy (congrArg f he)))
  have hcu : (univ : Set (ℕ → Bool)).Countable :=
    countable_of_injective_of_countable_image hfi.injOn (by simpa only [image_univ] using hc)
  have hcount : Countable (ℕ → Bool) := countable_univ_iff.mp hcu
  have hle := @Cardinal.mk_le_aleph0 (ℕ → Bool) hcount
  rw [← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.two_power_aleph0] at hle
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum) hle

end TopologyByExample.Ellentuck

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.EllentuckCompactness
section _Consolidated_005

/-!
# Compactness obstructions in the Ellentuck topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.Ellentuck

/-- Requiring membership of one natural number is an open condition. -/
theorem isOpen_mem (k : ℕ) : IsOpen {B : Ellentuck | k ∈ val B} := by
  intro B hB
  exact ⟨{k}, by simpa using (singleton_subset_iff.mpr hB), fun C hC ↦ hC.1 (by simp)⟩

/-- A nonempty basic set is not countably compact. -/
theorem not_isCountablyCompact_basic {s : Finset ℕ} {A : Set ℕ} (hne : (basic s A).Nonempty) :
    ¬ IsCountablyCompact (basic s A) := by
  classical
  intro hc
  let U : ℕ → Set Ellentuck := fun k ↦ {B | k ∉ s ∧ k ∈ val B}
  have hUo (k : ℕ) : IsOpen (U k) := by
    by_cases hk : k ∈ s
    · have he : U k = ∅ := by ext B; simp [U, hk]
      rw [he]; exact isOpen_empty
    · simpa [U, hk] using isOpen_mem k
  have hcover : basic s A ⊆ ⋃ k, U k := by
    intro B _
    obtain ⟨k, hkB, hks⟩ := (infinite_val B).exists_notMem_finite s.finite_toSet
    exact mem_iUnion.mpr ⟨k, hks, hkB⟩
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover hUo hcover
  obtain ⟨B, hsB, hBA⟩ := hne
  let C : Ellentuck := ⟨val B \ ((t \ s : Finset ℕ) : Set ℕ),
    (infinite_val B).sdiff (t \ s).finite_toSet⟩
  have hC : C ∈ basic s A := by
    refine ⟨fun k hk ↦ ⟨hsB hk, ?_⟩, sdiff_subset.trans hBA⟩
    intro h
    exact (Finset.mem_sdiff.mp h).2 hk
  obtain ⟨k, hkt, hku⟩ := mem_iUnion₂.mp (ht hC)
  exact hku.2.2 (Finset.mem_sdiff.mpr ⟨hkt, hku.1⟩)

/-- The Ellentuck space is not countably compact. -/
theorem not_countablyCompactSpace : ¬ CountablyCompactSpace Ellentuck := by
  intro h
  have he : basic ∅ (univ : Set ℕ) = (univ : Set Ellentuck) := by
    ext B; simp [basic]
  apply not_isCountablyCompact_basic (s := ∅) (A := univ)
    ⟨whole, by simp [basic]⟩
  rw [he]
  exact h.isCountablyCompact_univ

/-- No point has a compact neighborhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Ellentuck := by
  intro h
  obtain ⟨K, hK, hKB⟩ := h.exists_compact_mem_nhds whole
  obtain ⟨s, hs, hsK⟩ := (hasBasis whole).mem_iff.mp hKB
  exact not_isCountablyCompact_basic ⟨whole, hs, subset_rfl⟩
    (hK.of_isClosed_subset (isClosed_basic _ _) hsK).isCountablyCompact

/-- The least element of an infinite set. -/
noncomputable def minimum (B : Ellentuck) : ℕ := by
  classical
  exact Nat.find (infinite_val B).nonempty

/-- The least element belongs to its set. -/
theorem minimum_mem (B : Ellentuck) : minimum B ∈ val B := by
  classical
  exact Nat.find_spec _

/-- Every member is at least the least element. -/
theorem minimum_le {B : Ellentuck} {n : ℕ} (hn : n ∈ val B) : minimum B ≤ n := by
  classical
  exact Nat.find_min' _ hn

/-- The minimum is constant on the neighborhood that retains it. -/
theorem minimum_eq_of_mem_basic {B C : Ellentuck}
    (h : C ∈ basic {minimum B} (val B)) : minimum C = minimum B :=
  le_antisymm (minimum_le (h.1 (by simp))) (minimum_le (h.2 (minimum_mem C)))

/-- The least-element function is a continuous real-valued map. -/
noncomputable def minimumFunction : C(Ellentuck, ℝ) where
  toFun B := minimum B
  continuous_toFun := by
    apply continuous_def.mpr
    intro U _ B hB
    refine ⟨{minimum B}, by simpa using (singleton_subset_iff.mpr (minimum_mem B)), ?_⟩
    intro C hC
    change (minimum C : ℝ) ∈ U
    rw [minimum_eq_of_mem_basic hC]
    exact hB

/-- An infinite tail of the natural numbers. -/
def tail (n : ℕ) : Ellentuck := ⟨Ici n, Set.Ici_infinite n⟩

/-- The least element of a tail is its endpoint. -/
theorem minimum_tail (n : ℕ) : minimum (tail n) = n :=
  le_antisymm (minimum_le (B := tail n) (mem_Ici.mpr le_rfl)) (minimum_mem (tail n))

/-- The least-element function is unbounded, so the space is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Ellentuck := by
  intro h
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range minimumFunction).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hm := hM (mem_range_self (tail n))
  change (minimum (tail n) : ℝ) ≤ M at hm
  rw [minimum_tail] at hm
  exact (not_le_of_gt hn) hm

end TopologyByExample.Ellentuck

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.EllentuckNormality
section _Consolidated_006

/-!
# A closed separable nonnormal subspace of the Ellentuck space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.Ellentuck

/-- The fixed odd part of the reservoirs. -/
def odds : Set ℕ := {k | k % 2 = 1}

/-- The fixed odd part is infinite. -/
theorem infinite_odds : odds.Infinite := by
  apply (Set.infinite_range_of_injective
    (show Function.Injective (fun n : ℕ ↦ 2 * n + 1) from by intro a b h; dsimp at h; omega)).mono
  rintro _ ⟨n, rfl⟩
  change (2 * n + 1) % 2 = 1
  omega

/-- The subspace of all reservoirs containing every odd number. -/
def oddSupersets : Set Ellentuck := {B | odds ⊆ val B}

/-- The supersets subspace is closed. -/
theorem isClosed_oddSupersets : IsClosed oddSupersets := by
  apply isOpen_compl_iff.mp
  intro B hB
  refine ⟨∅, by simp, ?_⟩
  intro C hC hCF
  exact hB (hCF.trans hC.2)

/-- Add a finite set to the fixed odd part. -/
def finiteExtension (s : Finset ℕ) : oddSupersets :=
  ⟨⟨odds ∪ (s : Set ℕ), infinite_odds.mono subset_union_left⟩, subset_union_left⟩

/-- Finite extensions of the odd part are dense in its supersets subspace. -/
theorem dense_finiteExtension : Dense (range finiteExtension) := by
  apply dense_iff_inter_open.mpr
  intro U hU ⟨B, hBU⟩
  obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.mp hU
  have hBV : B.val ∈ V := by
    change B ∈ Subtype.val ⁻¹' V
    rw [hVU]
    exact hBU
  obtain ⟨s, hs, hsV⟩ := hVo B.val hBV
  refine ⟨finiteExtension s, ?_, mem_range_self s⟩
  rw [← hVU]
  apply hsV
  exact ⟨subset_union_right, union_subset B.property hs⟩

/-- The supersets subspace is separable. -/
instance : SeparableSpace oddSupersets :=
  ⟨⟨range finiteExtension, countable_range _, dense_finiteExtension⟩⟩

/-- Choose exactly one element of each even pair, retaining all odds. -/
def choiceReservoir (x : ℕ → Bool) : Ellentuck :=
  ⟨odds ∪ range (fun n ↦ 4 * n + if x n then 2 else 0), infinite_odds.mono subset_union_left⟩

/-- The zero choice in a pair belongs exactly when the corresponding bit is false. -/
theorem zero_mem_choice (x : ℕ → Bool) (n : ℕ) :
    4 * n ∈ val (choiceReservoir x) ↔ x n = false := by
  change (4 * n ∈ odds ∪ range (fun m ↦ 4 * m + if x m then 2 else 0)) ↔ _
  constructor
  · rintro (h | ⟨m, hm⟩)
    · change (4 * n) % 2 = 1 at h; omega
    · dsimp at hm
      split_ifs at hm with hx
      · omega
      · have : m = n := by omega
        simpa [this] using hx
  · intro hx
    exact Or.inr ⟨n, by simp [hx]⟩

/-- The other choice in a pair belongs exactly when the bit is true. -/
theorem two_mem_choice (x : ℕ → Bool) (n : ℕ) :
    4 * n + 2 ∈ val (choiceReservoir x) ↔ x n = true := by
  change (4 * n + 2 ∈ odds ∪ range (fun m ↦ 4 * m + if x m then 2 else 0)) ↔ _
  constructor
  · rintro (h | ⟨m, hm⟩)
    · change (4 * n + 2) % 2 = 1 at h; omega
    · dsimp at hm
      split_ifs at hm with hx
      · have : m = n := by omega
        simpa [this] using hx
      · omega
  · intro hx
    exact Or.inr ⟨n, by simp [hx]⟩

/-- The closed family whose even pairs each contain precisely one choice. -/
def choiceFamily : Set Ellentuck :=
  {B | B ∈ oddSupersets ∧ ∀ n, (4 * n ∈ val B ↔ 4 * n + 2 ∉ val B)}

/-- Binary choice reservoirs belong to the family. -/
theorem choiceReservoir_mem (x : ℕ → Bool) : choiceReservoir x ∈ choiceFamily := by
  refine ⟨subset_union_left, fun n ↦ ?_⟩
  rw [zero_mem_choice, two_mem_choice]
  cases x n <;> simp

/-- The family is closed: a finite stem witnesses failure of the choice conditions. -/
theorem isClosed_choiceFamily : IsClosed choiceFamily := by
  classical
  apply isOpen_compl_iff.mp
  intro B hB
  by_cases ho : B ∈ oddSupersets
  · have hn : ∃ n, ¬ (4 * n ∈ val B ↔ 4 * n + 2 ∉ val B) := by
      by_contra! h
      exact hB ⟨ho, h⟩
    obtain ⟨n, hn⟩ := hn
    by_cases hzero : 4 * n ∈ val B
    · have htwo : 4 * n + 2 ∈ val B := by tauto
      refine ⟨{4 * n, 4 * n + 2}, ?_, ?_⟩
      · intro k hk
        simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hk
        rcases hk with rfl | rfl <;> assumption
      · intro C hC hCD
        exact ((hCD.2 n).mp (hC.1 (by simp))) (hC.1 (by simp))
    · have htwo : 4 * n + 2 ∉ val B := by tauto
      refine ⟨∅, by simp, ?_⟩
      intro C hC hCD
      exact hzero (hC.2 ((hCD.2 n).mpr (fun hk ↦ htwo (hC.2 hk))))
  · refine ⟨∅, by simp, ?_⟩
    intro C hC hCD
    exact ho (hCD.1.trans hC.2)

/-- Two members of the family cannot be properly included in one another. -/
theorem choiceFamily_antichain {B C : Ellentuck} (hB : B ∈ choiceFamily)
    (hC : C ∈ choiceFamily) (hCB : val C ⊆ val B) : C = B := by
  apply val_injective
  apply subset_antisymm hCB
  intro k hk
  have hc : k % 2 = 1 ∨ k = 4 * (k / 4) ∨ k = 4 * (k / 4) + 2 := by omega
  rcases hc with ho | hz | ht
  · exact hC.1 ho
  · rw [hz] at hk ⊢
    apply (hC.2 _).mpr
    intro hn
    exact ((hB.2 _).mp hk) (hCB hn)
  · rw [ht] at hk ⊢
    by_contra hn
    exact ((hB.2 _).mp (hCB ((hC.2 _).mpr hn))) hk

/-- The family is a discrete subspace. -/
instance : DiscreteTopology choiceFamily := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro B
  have he : ({B} : Set choiceFamily) = Subtype.val ⁻¹' basic ∅ (val B.val) := by
    ext C
    constructor
    · rintro rfl
      exact ⟨by simp, subset_rfl⟩
    · intro hC
      exact Subtype.ext (choiceFamily_antichain B.property C.property hC.2)
  rw [he]
  exact (isOpen_basic _ _).preimage continuous_subtypeVal

/-- The binary choices can be recovered from their reservoirs. -/
theorem choiceReservoir_injective : Function.Injective choiceReservoir := by
  intro x y h
  funext n
  have he : (x n = true) ↔ (y n = true) := by
    rw [← two_mem_choice, ← two_mem_choice, h]
  cases hx : x n <;> cases hy : y n <;> simp_all

/-- The choice family, regarded inside the closed separable subspace. -/
def relativeChoices : Set oddSupersets := Subtype.val ⁻¹' choiceFamily

/-- The relative choice family is closed. -/
theorem isClosed_relativeChoices : IsClosed relativeChoices :=
  isClosed_choiceFamily.preimage continuous_subtypeVal

/-- The relative choice family is discrete. -/
instance : DiscreteTopology relativeChoices := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro B
  have he : ({B} : Set relativeChoices) =
      (fun C : relativeChoices ↦ C.val.val) ⁻¹' basic ∅ (val B.val.val) := by
    ext C
    constructor
    · rintro rfl
      exact ⟨by simp, subset_rfl⟩
    · intro hC
      exact Subtype.ext (Subtype.ext
        (choiceFamily_antichain B.property C.property hC.2))
  rw [he]
  exact (isOpen_basic _ _).preimage (continuous_subtypeVal.comp continuous_subtypeVal)

/-- Continuum many binary choices belong to the relative family. -/
theorem continuum_le_relativeChoices : Cardinal.continuum ≤ Cardinal.mk relativeChoices := by
  let f : (ℕ → Bool) → relativeChoices := fun x ↦
    ⟨⟨choiceReservoir x, (choiceReservoir_mem x).1⟩, choiceReservoir_mem x⟩
  have hf : Function.Injective f := by
    intro x y h
    exact choiceReservoir_injective (congrArg (fun z : relativeChoices ↦ z.val.val) h)
  have hc := Cardinal.mk_le_of_injective hf
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_aleph0,
    Cardinal.lift_ofNat, Cardinal.two_power_aleph0] at hc
  exact hc

/-- The Ellentuck space is not normal. -/
theorem not_normalSpace : ¬ NormalSpace Ellentuck := by
  intro h
  let := h
  let : NormalSpace oddSupersets := isClosed_oddSupersets.isClosedEmbedding_subtypeVal.normalSpace
  exact isClosed_relativeChoices.not_normal_of_continuum_le_mk continuum_le_relativeChoices
    inferInstance

/-- No sigma-locally finite base exists on the Ellentuck space. -/
theorem not_sigmaLocallyFiniteBase : ¬ SigmaLocallyFiniteBase Ellentuck := by
  intro h
  let := h
  let : SecondCountableTopology oddSupersets :=
    secondCountableTopology_of_sigmaLocallyFiniteBase_of_separableSpace
  have hc : Countable relativeChoices := separableSpace_iff_countable.mp inferInstance
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
    (continuum_le_relativeChoices.trans (@Cardinal.mk_le_aleph0 relativeChoices hc))

/-- The same closed separable subspace excludes countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace Ellentuck := by
  intro h
  let := h
  let : CountablyParacompactSpace oddSupersets :=
    isClosed_oddSupersets.isClosedEmbedding_subtypeVal.countablyParacompactSpace
  exact isClosed_relativeChoices.not_countablyParacompactSpace_of_continuum_le_mk
    continuum_le_relativeChoices inferInstance

end TopologyByExample.Ellentuck

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.FiniteSupportExtension
section _Consolidated_007

/-!
# Ultraconnected extensions by finite supports

Adjoin a vertex for each finite subset of a space. A neighbourhood of a vertex contains
its support and all the vertices of subsets. The original space embeds openly, any two
points have a common specialisation, and a compact set meets only finitely many vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample

/-- The finite support extension of a space. -/
inductive FiniteSupportExtension (Y : Type*)
  /-- A point in the original open subspace. -/
  | base (y : Y)
  /-- A vertex indexed by a finite subset of the original space. -/
  | vertex (F : Finset Y)

namespace FiniteSupportExtension

variable {Y : Type*}

/-- The underlying sum of points and vertices. -/
def equivSum : FiniteSupportExtension Y ≃ Y ⊕ Finset Y where
  toFun
    | base y => .inl y
    | vertex F => .inr F
  invFun := Sum.elim base vertex
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

instance : Nonempty (FiniteSupportExtension Y) := ⟨vertex ∅⟩

instance [Nonempty Y] : Nontrivial (FiniteSupportExtension Y) :=
  ⟨⟨base (Classical.arbitrary Y), vertex ∅, by simp⟩⟩

instance [Infinite Y] : Infinite (FiniteSupportExtension Y) :=
  Infinite.of_injective base (fun _ _ ↦ base.inj)

instance [Countable Y] : Countable (FiniteSupportExtension Y) :=
  equivSum.injective.countable

/-- The extension preserves infinite cardinality. -/
theorem mk_eq [Infinite Y] : #(FiniteSupportExtension Y) = #Y := by
  rw [mk_congr equivSum, mk_sum, lift_id, lift_id, mk_finset_of_infinite, add_mk_eq_self]

/-- The finite subset associated with a point of the extension. -/
def support : FiniteSupportExtension Y → Finset Y
  | base y => {y}
  | vertex F => F

/-- An original point has singleton support. -/
@[simp] theorem support_base (y : Y) : support (base y) = {y} := rfl

/-- The support of a vertex is its index. -/
@[simp] theorem support_vertex (F : Finset Y) : support (vertex F) = F := rfl

/-- All original points and the vertices whose supports lie in a fixed finite set. -/
def chart (A : Finset Y) : Set (FiniteSupportExtension Y) :=
  {x | match x with
    | base _ => True
    | vertex F => F ⊆ A}

/-- Every chart contains all the original points. -/
@[simp] theorem mem_chart_base (y : Y) (A : Finset Y) : base y ∈ chart A := trivial

/-- Membership of a vertex in a chart. -/
@[simp] theorem vertex_mem_chart {F A : Finset Y} : vertex F ∈ chart A ↔ F ⊆ A := Iff.rfl

/-- The charts are increasing in their finite index. -/
theorem monotone_chart : Monotone (chart (Y := Y)) := by
  rintro A B h (_ | F) hF
  · trivial
  · exact Finset.Subset.trans hF h

variable [TopologicalSpace Y]

instance : TopologicalSpace (FiniteSupportExtension Y) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ F, vertex F ∈ U → ∀ x, support x ⊆ F → x ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hU hV :=
    ⟨hU.1.inter hV.1, fun F h x hx ↦ ⟨hU.2 F h.1 x hx, hV.2 F h.2 x hx⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun F h x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hF⟩ := h
      exact mem_sUnion.mpr ⟨U, hU, (hS U hU).2 F hF x hx⟩

/-- A set is open exactly when its trace is open and it respects the vertex supports. -/
theorem isOpen_iff {U : Set (FiniteSupportExtension Y)} :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧ ∀ F, vertex F ∈ U → ∀ x, support x ⊆ F → x ∈ U :=
  Iff.rfl

/-- The inclusion of the original space is continuous. -/
theorem continuous_base : Continuous (base : Y → FiniteSupportExtension Y) :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1

/-- The original space embeds as an open subspace. -/
theorem isOpenEmbedding_base : IsOpenEmbedding (base : Y → FiniteSupportExtension Y) := by
  have hi : Function.Injective (base : Y → FiniteSupportExtension Y) := fun _ _ ↦ base.inj
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_base, hi, fun U hU ↦ isOpen_iff.mpr ⟨?_, ?_⟩⟩
  · rwa [preimage_image_eq _ hi]
  · rintro F ⟨y, -, h⟩
    cases h

/-- The vertex with empty support is isolated. -/
theorem isOpen_empty_vertex : IsOpen ({vertex ∅} : Set (FiniteSupportExtension Y)) := by
  refine isOpen_iff.mpr ⟨?_, ?_⟩
  · simp [preimage]
  rintro F h x hx
  obtain rfl : F = ∅ := vertex.inj h
  cases x with
  | base y => simp at hx
  | vertex G => simp_all

/-- Points specialise to every vertex whose index contains their support. -/
theorem specializes_vertex {x : FiniteSupportExtension Y} {F : Finset Y} (h : support x ⊆ F) :
    x ⤳ vertex F :=
  specializes_iff_forall_open.mpr fun _ ho hF ↦ (isOpen_iff.mp ho).2 F hF x h

instance : UltraconnectedSpace (FiniteSupportExtension Y) := by
  classical
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨vertex (support x ∪ support y), specializes_vertex ?_, specializes_vertex ?_⟩
  · exact Finset.subset_union_left
  · exact Finset.subset_union_right

/-- With at least one original point, the extension fails the T₁ axiom. -/
theorem not_t1 [Nonempty Y] : ¬ T1Space (FiniteSupportExtension Y) := by
  intro h
  let x := base (Classical.arbitrary Y)
  have he := (specializes_vertex (x := x) (F := support x) (Finset.Subset.refl _)).eq
  simp [x] at he

/-- Charts are open in the extension. -/
theorem isOpen_chart (A : Finset Y) : IsOpen (chart A) := by
  refine isOpen_iff.mpr ⟨isOpen_univ, fun F hF x hx ↦ ?_⟩
  cases x with
  | base _ => trivial
  | vertex _ => exact Finset.Subset.trans hx hF

/-- A compact set lies in a single chart. -/
theorem exists_chart {K : Set (FiniteSupportExtension Y)} (h : IsCompact K) :
    ∃ A, K ⊆ chart A := by
  classical
  refine h.elim_directed_cover chart isOpen_chart ?_ monotone_chart.directed_le
  rintro (y | F) _
  · exact mem_iUnion.mpr ⟨∅, trivial⟩
  · exact mem_iUnion.mpr ⟨F, Finset.Subset.refl F⟩

/-- A compact set meets only finitely many vertices. -/
theorem finite_vertices {K : Set (FiniteSupportExtension Y)} (h : IsCompact K) :
    (vertex ⁻¹' K).Finite := by
  obtain ⟨A, hA⟩ := exists_chart h
  exact A.powerset.finite_toSet.subset fun _ hF ↦ Finset.mem_powerset.mpr
    (vertex_mem_chart.mp (hA hF))

/-- The points whose supports lie in an open set form an open set. -/
theorem isOpen_support_subset {U : Set Y} (h : IsOpen U) :
    IsOpen {x : FiniteSupportExtension Y | (support x : Set Y) ⊆ U} := by
  refine isOpen_iff.mpr ⟨?_, fun _ hF _ hx ↦ Set.Subset.trans (Finset.coe_subset.mpr hx) hF⟩
  simpa [preimage]

/-- The union of the supports of a compact set is compact in the original space. -/
theorem isCompact_supports {K : Set (FiniteSupportExtension Y)} (h : IsCompact K) :
    IsCompact (⋃ x ∈ K, (support x : Set Y)) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  let V (s : Finset ι) := {x : FiniteSupportExtension Y | (support x : Set Y) ⊆ ⋃ i ∈ s, U i}
  have hV (s) : IsOpen (V s) := isOpen_support_subset (isOpen_biUnion fun i _ ↦ ho i)
  have hm : Monotone V := fun _ _ hst _ hx ↦ Set.Subset.trans hx (biUnion_subset_biUnion_left hst)
  have hcov : K ⊆ ⋃ s, V s := by
    intro x hx
    exact mem_iUnion.mpr ((support x).finite_toSet.isCompact.elim_finite_subcover U ho
      ((subset_biUnion_of_mem hx).trans hc))
  obtain ⟨s, hs⟩ := h.elim_directed_cover V hV hcov hm.directed_le
  exact ⟨s, iUnion₂_subset fun _ hx ↦ hs hx⟩

/-- Anticompactness passes to the extension because the union of supports and the
set of vertices of a compact set are both finite. -/
instance [AnticompactSpace Y] : AnticompactSpace (FiniteSupportExtension Y) where
  finite_of_isCompact K hK := by
    have h := AnticompactSpace.finite_of_isCompact _ (isCompact_supports hK)
    refine ((h.image base).union ((finite_vertices hK).image vertex)).subset ?_
    rintro (y | F) hx
    · exact .inl ⟨y, mem_iUnion₂.mpr ⟨base y, hx, by simp⟩, rfl⟩
    · exact .inr ⟨F, hx, rfl⟩

end FiniteSupportExtension

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.FiniteSupportSequences
section _Consolidated_008

/-!
# Eventually-zero real sequences

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The linear subspace of eventually-zero real sequences. -/
def finiteSupportSequences : Submodule ℝ (ℕ → ℝ) where
  carrier := {f | ∃ N, ∀ n, N ≤ n → f n = 0}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro f g ⟨N, hN⟩ ⟨M, hM⟩
    exact ⟨max N M, fun n hn ↦ by simp [hN n (le_trans (le_max_left _ _) hn),
      hM n (le_trans (le_max_right _ _) hn)]⟩
  smul_mem' := by
    rintro a f ⟨N, hN⟩
    exact ⟨N, fun n hn ↦ by simp [hN n hn]⟩

/-- Eventually-zero sequences with the topology induced from the countable product. -/
abbrev FiniteSupportSequences := finiteSupportSequences

namespace FiniteSupportSequences

/-- Sequences supported strictly below a fixed index. -/
def initialSupport (N : ℕ) : Submodule ℝ FiniteSupportSequences where
  carrier := {f | ∀ n, N ≤ n → (f : ℕ → ℝ) n = 0}
  zero_mem' := by simp
  add_mem' := by intro f g hf hg n hn; simp [hf n hn, hg n hn]
  smul_mem' := by intro a f hf n hn; simp [hf n hn]

/-- A sequence with one nonzero coordinate. -/
def unitSequence (N : ℕ) : FiniteSupportSequences :=
  ⟨fun n ↦ if n = N then 1 else 0, ⟨N + 1, fun n hn ↦ by
    have : n ≠ N := by omega
    simp [this]⟩⟩

/-- Bounded initial supports form closed subspaces. -/
theorem isClosed_initialSupport (N : ℕ) :
    IsClosed (initialSupport N : Set FiniteSupportSequences) := by
  have he : (initialSupport N : Set FiniteSupportSequences) =
      ⋂ n, ⋂ (_ : N ≤ n), {f : FiniteSupportSequences | (f : ℕ → ℝ) n = 0} := by
    ext f
    simp [initialSupport]
  rw [he]
  exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply n).comp continuous_subtypeVal) continuous_const

/-- No fixed initial segment supports every eventually-zero sequence. -/
theorem initialSupport_ne_top (N : ℕ) : initialSupport N ≠ ⊤ := by
  intro h
  have hx : unitSequence N ∈ initialSupport N := h ▸ Submodule.mem_top
  have he := hx N le_rfl
  simp [unitSequence] at he

/-- Each bounded-support subspace is nowhere dense. -/
theorem nowhereDense_initialSupport (N : ℕ) :
    IsNowhereDense (initialSupport N : Set FiniteSupportSequences) := by
  apply (isClosed_initialSupport N).isNowhereDense_iff.mpr
  by_contra h
  exact initialSupport_ne_top N ((initialSupport N).eq_top_of_nonempty_interior'
    (Set.ne_empty_iff_nonempty.mp h))

/-- The whole sequence space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set FiniteSupportSequences) := by
  have he : (⋃ N, (initialSupport N : Set FiniteSupportSequences)) = univ := by
    apply eq_univ_of_forall
    intro f
    obtain ⟨N, hN⟩ := f.property
    exact mem_iUnion.mpr ⟨N, hN⟩
  rw [← he]
  exact isMeagre_iUnion fun N ↦ (nowhereDense_initialSupport N).isMeagre

/-- The sequence space is not of second category. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set FiniteSupportSequences) :=
  fun h ↦ h isMeagre_univ

/-- This sequence space is not a Baire space. -/
theorem not_baireSpace : ¬BaireSpace FiniteSupportSequences := by
  intro h
  exact not_isMeagre_of_isOpen isOpen_univ (Set.univ_nonempty) isMeagre_univ

/-- Straight segments give injective paths between distinct sequences. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace FiniteSupportSequences :=
  injectivelyPathConnectedSpace_of_real_vector_space

/-- The inherited countable-product topology is metrizable. -/
theorem metrizableSpace : MetrizableSpace FiniteSupportSequences :=
  (IsEmbedding.subtypeVal :
    IsEmbedding (fun f : FiniteSupportSequences ↦ (f : ℕ → ℝ))).metrizableSpace

/-- A countable base restricts from the ambient countable product. -/
theorem secondCountableTopology : SecondCountableTopology FiniteSupportSequences :=
  (IsEmbedding.subtypeVal :
    IsEmbedding (fun f : FiniteSupportSequences ↦ (f : ℕ → ℝ))).secondCountableTopology

/-- Extend a finite tuple by zero. -/
def fromInitial (N : ℕ) (f : Fin N → ℝ) : FiniteSupportSequences :=
  ⟨fun n ↦ if h : n < N then f ⟨n, h⟩ else 0,
    ⟨N, fun n hn ↦ by simp [not_lt.mpr hn]⟩⟩

/-- Extending finite tuples by zero is continuous. -/
theorem continuous_fromInitial (N : ℕ) : Continuous (fromInitial N) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro n
  by_cases h : n < N
  · simpa [fromInitial, h] using (continuous_apply (⟨n, h⟩ : Fin N))
  · simpa [fromInitial, h] using (continuous_const : Continuous (fun _ : Fin N → ℝ ↦ (0 : ℝ)))

/-- The finite-dimensional subspaces give a countable σ-compact cover. -/
theorem sigmaCompactSpace : SigmaCompactSpace FiniteSupportSequences := by
  apply isSigmaCompact_univ_iff.mp
  have he : (⋃ N, range (fromInitial N)) = univ := by
    apply eq_univ_of_forall
    intro f
    obtain ⟨N, hN⟩ := f.property
    refine mem_iUnion.mpr ⟨N, (fun n ↦ (f : ℕ → ℝ) n), ?_⟩
    apply Subtype.ext
    funext n
    by_cases h : n < N
    · simp [fromInitial, h]
    · simp [fromInitial, h, hN n (Nat.le_of_not_lt h)]
  rw [← he]
  exact isSigmaCompact_iUnion _ fun N ↦ isSigmaCompact_range (continuous_fromInitial N)

/-- Convex neighbourhoods supply local arcs. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    FiniteSupportSequences := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, ⟨hV, hconv⟩, hsub⟩ :=
    (LocallyConvexSpace.convex_basis (𝕜 := ℝ) x).mem_iff.mp (hU.mem_nhds hx)
  exact ⟨interior V, isOpen_interior, mem_interior_iff_mem_nhds.mpr hV,
    interior_subset.trans hsub, injectivelyPathConnectedSpace_of_convex hconv.interior⟩

/-- No complete metric induces this topology. -/
theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace FiniteSupportSequences :=
  fun _ ↦ not_baireSpace baireSpace_of_isCompletelyMetrizableSpace

/-- The zero sequence and a unit sequence are distinct. -/
instance : Nontrivial FiniteSupportSequences := by
  refine ⟨⟨0, unitSequence 0, ?_⟩⟩
  intro h
  have := congrArg (fun f : FiniteSupportSequences ↦ (f : ℕ → ℝ) 0) h
  simp [unitSequence] at this

end FiniteSupportSequences
end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.GillmanJerisonLambda
section _Consolidated_009

/-!
# The deleted Stone–Čech space Λ

The carrier removes the closure of the natural numbers except for the natural numbers
themselves. This expresses the deletion inside the actual Stone–Čech compactification of ℝ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The natural-number points inside the Stone–Čech compactification of the real line. -/
noncomputable def lambdaNat (n : ℕ) : StoneCech ℝ := stoneCechUnit (n : ℝ)

/-- Delete the natural-number remainder from the Stone–Čech compactification of the real line. -/
def GillmanJerisonLambda :=
  {p : StoneCech ℝ // p ∉ closure (range lambdaNat) \ range lambdaNat}

namespace GillmanJerisonLambda

instance : TopologicalSpace GillmanJerisonLambda := inferInstanceAs (TopologicalSpace (Subtype _))

instance : T2Space GillmanJerisonLambda := inferInstanceAs (T2Space (Subtype _))

instance : T35Space GillmanJerisonLambda := inferInstanceAs (T35Space (Subtype _))

/-- The real trace of the closed natural-number hull consists exactly of the naturals. -/
theorem real_preimage_closure_naturals :
    (stoneCechUnit : ℝ → StoneCech ℝ) ⁻¹' closure (range lambdaNat) =
      range (Nat.cast : ℕ → ℝ) := by
  have h := (isEmbedding_stoneCechUnit (X := ℝ)).closure_eq_preimage_closure_image
    (range (Nat.cast : ℕ → ℝ))
  rw [Nat.isClosedEmbedding_coe_real.isClosed_range.closure_eq] at h
  rw [← range_comp] at h
  exact h.symm

/-- No real point is removed by the deletion. -/
theorem real_mem (x : ℝ) : stoneCechUnit x ∉ closure (range lambdaNat) \ range lambdaNat := by
  rintro ⟨hx, hn⟩
  have hx' : x ∈ (stoneCechUnit : ℝ → StoneCech ℝ) ⁻¹' closure (range lambdaNat) := hx
  rw [real_preimage_closure_naturals] at hx'
  obtain ⟨n, rfl⟩ := hx'
  exact hn ⟨n, rfl⟩

/-- The canonical inclusion of the real line into Λ. -/
noncomputable def real (x : ℝ) : GillmanJerisonLambda := ⟨stoneCechUnit x, real_mem x⟩

/-- The real inclusion retains the usual topology. -/
theorem isEmbedding_real : IsEmbedding real := by
  exact isEmbedding_stoneCechUnit.codRestrict
    (closure (range lambdaNat) \ range lambdaNat)ᶜ real_mem

/-- The real inclusion is continuous. -/
theorem continuous_real : Continuous real := isEmbedding_real.continuous

instance : Nonempty GillmanJerisonLambda := ⟨real 0⟩

/-- The ambient inclusion into the Stone–Čech compactification. -/
def inclusion (p : GillmanJerisonLambda) : StoneCech ℝ := p.val

/-- The ambient inclusion is an embedding. -/
theorem isEmbedding_inclusion : IsEmbedding inclusion := IsEmbedding.subtypeVal

/-- The real line is dense in Λ. -/
theorem denseRange_real : DenseRange real := by
  apply dense_iff_closure_eq.2
  rw [isEmbedding_inclusion.closure_eq_preimage_closure_image (range real), ← range_comp]
  change inclusion ⁻¹' closure (range (stoneCechUnit : ℝ → StoneCech ℝ)) = univ
  rw [denseRange_stoneCechUnit.closure_eq, preimage_univ]

instance : PreconnectedSpace GillmanJerisonLambda :=
  denseRange_real.preconnectedSpace continuous_real

instance : ConnectedSpace GillmanJerisonLambda := ⟨⟨real 0⟩⟩

instance : SeparableSpace GillmanJerisonLambda :=
  denseRange_real.separableSpace continuous_real

/-- The natural-number sequence in Λ. -/
noncomputable def natural (n : ℕ) : GillmanJerisonLambda := real (n : ℝ)

/-- The natural-number sequence has the discrete subspace topology. -/
theorem isEmbedding_natural : IsEmbedding natural :=
  isEmbedding_real.comp Nat.isClosedEmbedding_coe_real.isEmbedding

/-- The natural numbers form a closed subset of Λ. -/
theorem isClosed_range_natural : IsClosed (range natural) := by
  have heq : range natural = (Subtype.val : GillmanJerisonLambda → StoneCech ℝ) ⁻¹'
      closure (range lambdaNat) := by
    ext x
    constructor
    · rintro ⟨n, rfl⟩
      exact subset_closure ⟨n, rfl⟩
    · intro hx
      have hm : x.val ∈ range lambdaNat := by
        by_contra hn
        exact x.property ⟨hx, hn⟩
      obtain ⟨n, hn⟩ := hm
      exact ⟨n, Subtype.ext hn⟩
  rw [heq]
  exact isClosed_closure.preimage continuous_subtypeVal

/-- The natural-number inclusion is a closed embedding. -/
theorem isClosedEmbedding_natural : IsClosedEmbedding natural :=
  ⟨isEmbedding_natural, isClosed_range_natural⟩

/-- The closed discrete copy of the naturals prevents countable compactness. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace GillmanJerisonLambda := by
  intro h
  let := h
  let : CountablyCompactSpace ℕ := isClosedEmbedding_natural.countablyCompactSpace
  let : Finite ℕ := PSpace.finite_of_countablyCompactSpace
  exact not_finite ℕ

end GillmanJerisonLambda
end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.HartModifiedSubspaces
section _Consolidated_010

/-!
# The two pieces of Hart's modified cocountable topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.HartModifiedCocountable

/-- Inclusion of the real line with its cocountable topology. -/
def cocountableInclusion : CocountableTopology ℝ → HartModifiedCocountable :=
  left ∘ CocountableTopology.of.symm

/-- The real-part inclusion is injective. -/
theorem cocountableInclusion_injective : Function.Injective cocountableInclusion :=
  Sum.inl_injective.comp CocountableTopology.of.symm.injective

/-- The real-part inclusion is continuous. -/
theorem continuous_cocountableInclusion : Continuous cocountableInclusion :=
  continuous_def.mpr fun s hs ↦ CocountableTopology.isOpen_iff.mpr fun hne ↦ by
    have hsn : s.Nonempty := by
      obtain ⟨x, hx⟩ := hne
      exact ⟨cocountableInclusion x, hx⟩
    exact ((hs hsn).1).preimage cocountableInclusion_injective

/-- The real-part inclusion is open. -/
theorem isOpenMap_cocountableInclusion : IsOpenMap cocountableInclusion := by
  intro s hs hne
  have hsn : s.Nonempty := by
    obtain ⟨_, a, ha, _⟩ := hne
    exact ⟨a, ha⟩
  have hc := CocountableTopology.isOpen_iff.mp hs hsn
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  refine ⟨((hc.image cocountableInclusion).union (countable_range right)).mono ?_, ?_⟩
  · intro x hx
    cases x with
    | inl a =>
      apply Or.inl
      refine ⟨CocountableTopology.of a, ?_, rfl⟩
      intro ha
      exact hx ⟨CocountableTopology.of a, ha, rfl⟩
    | inr b => exact Or.inr ⟨b, rfl⟩
  · have he : right ⁻¹' (cocountableInclusion '' s) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro x ⟨a, _, ha⟩
      exact Sum.inl_ne_inr ha
    rw [he]
    exact isOpen_empty

/-- The cocountable real part is an open subspace with exactly its original topology. -/
theorem isOpenEmbedding_cocountableInclusion : IsOpenEmbedding cocountableInclusion :=
  .of_continuous_injective_isOpenMap continuous_cocountableInclusion
    cocountableInclusion_injective isOpenMap_cocountableInclusion

/-- Closed subsets of the attached sequence remain closed in the whole space. -/
theorem isClosedMap_right : IsClosedMap right := by
  intro s hs
  apply isOpen_compl_iff.mp
  intro _
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  refine ⟨by simpa using (countable_univ.mono (subset_univ s)).image right, ?_⟩
  have he : right ⁻¹' (right '' s)ᶜ = sᶜ := by
    rw [preimage_compl, preimage_image_eq _ (show Function.Injective right from Sum.inr_injective)]
  rw [he]
  exact hs.isOpen_compl

/-- The attached sequence is a closed subspace with exactly its original topology. -/
theorem isClosedEmbedding_right : IsClosedEmbedding right :=
  .of_continuous_injective_isClosedMap continuous_right Sum.inr_injective isClosedMap_right

end TopologyByExample.HartModifiedCocountable

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.HausdorffBranchSpace
section _Consolidated_011

/-!
# The Hausdorff branch space over `ω₁`

This is the variant of the branch space over `ω₁` in which a neighbourhood of an ordinal `a`
need not contain all smaller ordinals, but only those whose code agrees with the code of `a` on
an initial segment. Its points are again the finite binary strings and the countable ordinals,
and a set `O` is open when every ordinal `a ∈ O` has

* some `m` such that every `b ≤ a` whose code agrees with that of `a` below `m` lies in `O`, and
* the nodes `branch a k` in `O` for all large `k`.

The cylinders of the binary tree are now clopen, so the space is totally separated, hence
Hausdorff. It is still semiregular, hereditarily separable and not Lindelöf.

## Main results

* `HausdorffBranchSpace.continuous_toBranchSpace`: the topology is finer than that of the branch
  space over `ω₁`.
* `HausdorffBranchSpace.instTotallySeparatedSpace`: the space is totally separated.
* `HausdorffBranchSpace.instSemiregularSpace`: it is semiregular.
* `HausdorffBranchSpace.instHereditarilySeparableSpace`: it is hereditarily separable: a subset
  has the countably many nodes it contains, together with its least ordinal in each cylinder, as
  a dense subset.
* `HausdorffBranchSpace.not_lindelofSpace`, `HausdorffBranchSpace.not_hereditarilyLindelofSpace`,
  `HausdorffBranchSpace.not_metacompactSpace`: it is not Lindelöf, so not hereditarily Lindelöf,
  and (being separable) not metacompact.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample

/-- The Hausdorff branch space over `ω₁`: the finite binary strings, which are isolated, together
with the countable ordinals, where a neighbourhood of an ordinal contains the smaller ordinals in
a cylinder around it and a tail of its branch in the binary tree. -/
inductive HausdorffBranchSpace : Type
  /-- A finite binary string. -/
  | node : BranchSpace.Node → HausdorffBranchSpace
  /-- A countable ordinal. -/
  | ordi : OmegaOne → HausdorffBranchSpace

namespace HausdorffBranchSpace

open BranchSpace (Node code code_injective branch branch_eq_branch exists_tail_fn)

instance : TopologicalSpace HausdorffBranchSpace where
  IsOpen O := ∀ a : OmegaOne, ordi a ∈ O →
    (∃ m, ∀ b ≤ a, (∀ i < m, code b i = code a i) → ordi b ∈ O) ∧
      ∃ m, ∀ k ≥ m, node (branch a k) ∈ O
  isOpen_univ := fun _ _ ↦ ⟨⟨0, fun _ _ _ ↦ trivial⟩, 0, fun _ _ ↦ trivial⟩
  isOpen_inter := by
    intro s t hs ht a ha
    obtain ⟨⟨m₁, h₁⟩, n₁, hn₁⟩ := hs a ha.1
    obtain ⟨⟨m₂, h₂⟩, n₂, hn₂⟩ := ht a ha.2
    refine ⟨⟨max m₁ m₂, fun b hb hag ↦
      ⟨h₁ b hb fun i hi ↦ hag i (lt_of_lt_of_le hi (le_max_left _ _)),
        h₂ b hb fun i hi ↦ hag i (lt_of_lt_of_le hi (le_max_right _ _))⟩⟩, max n₁ n₂,
      fun k hk ↦ ⟨hn₁ k (le_trans (le_max_left _ _) hk), hn₂ k (le_trans (le_max_right _ _) hk)⟩⟩
  isOpen_sUnion := by
    intro S hS a ha
    obtain ⟨t, htS, hat⟩ := ha
    obtain ⟨⟨m, h⟩, n, hn⟩ := hS t htS a hat
    exact ⟨⟨m, fun b hb hag ↦ ⟨t, htS, h b hb hag⟩⟩, n, fun k hk ↦ ⟨t, htS, hn k hk⟩⟩

/-- A set is open in the Hausdorff branch space when, with each ordinal, it contains the smaller
ordinals of a cylinder around it and a tail of its branch. -/
theorem isOpen_iff {O : Set HausdorffBranchSpace} : IsOpen O ↔ ∀ a : OmegaOne, ordi a ∈ O →
    (∃ m, ∀ b ≤ a, (∀ i < m, code b i = code a i) → ordi b ∈ O) ∧
      ∃ m, ∀ k ≥ m, node (branch a k) ∈ O := Iff.rfl

/-- The identity map onto the branch space over `ω₁`, whose topology is coarser. -/
def toBranchSpace : HausdorffBranchSpace → BranchSpace
  | node n => BranchSpace.node n
  | ordi a => BranchSpace.ordi a

/-- Every open set of the branch space over `ω₁` is open in the Hausdorff branch space. -/
theorem continuous_toBranchSpace : Continuous toBranchSpace :=
  continuous_def.2 fun _ hO ↦ isOpen_iff.2 fun a ha ↦
    ⟨⟨0, fun b hb _ ↦ (BranchSpace.isOpen_iff.1 hO a ha).1 b hb⟩,
      (BranchSpace.isOpen_iff.1 hO a ha).2⟩

/-- The identity map onto the branch space over `ω₁` is surjective. -/
theorem surjective_toBranchSpace : Surjective toBranchSpace
  | BranchSpace.node n => ⟨node n, rfl⟩
  | BranchSpace.ordi a => ⟨ordi a, rfl⟩

/-- The identity map onto the branch space over `ω₁` matches the nodes of the two spaces. -/
theorem preimage_singleton_node (n : Node) :
    toBranchSpace ⁻¹' {BranchSpace.node n} = {node n} := by
  ext (m | a) <;> simp [toBranchSpace]

/-- Every node is an isolated point. -/
theorem isOpen_singleton_node (n : Node) : IsOpen ({node n} : Set HausdorffBranchSpace) := by
  rw [← preimage_singleton_node]
  exact (BranchSpace.isOpen_singleton_node n).preimage continuous_toBranchSpace

/-- Every node is a closed point. -/
theorem isClosed_singleton_node (n : Node) : IsClosed ({node n} : Set HausdorffBranchSpace) := by
  rw [← preimage_singleton_node]
  exact (BranchSpace.isClosed_singleton_node n).preimage continuous_toBranchSpace

/-! ### Separation -/

/-- The cylinder of the points lying over the initial segment of length `m` of `z`: the nodes of
length at least `m` and the ordinals whose code agrees with `z` below `m`. -/
def cyl (z : ℕ → Bool) (m : ℕ) : Set HausdorffBranchSpace :=
  {p | match p with
    | node t => m ≤ t.1 ∧ ∀ i : Fin t.1, (i : ℕ) < m → t.2 i = z i
    | ordi a => ∀ i < m, code a i = z i}

/-- The cylinders are clopen. -/
theorem isClopen_cyl (z : ℕ → Bool) (m : ℕ) : IsClopen (cyl z m) := by
  refine ⟨isOpen_compl_iff.1 (isOpen_iff.2 fun a ha ↦ ?_), isOpen_iff.2 fun a ha ↦ ?_⟩
  · have ha' : ¬∀ i < m, code a i = z i := ha
    push Not at ha'
    obtain ⟨i, hi, hne⟩ := ha'
    refine ⟨⟨m, fun b _ hag hb ↦ hne ((hag i hi).symm.trans (hb i hi))⟩, m, fun k hk hmem ↦ ?_⟩
    exact hne (hmem.2 ⟨i, lt_of_lt_of_le hi hk⟩ hi)
  · have ha' : ∀ i < m, code a i = z i := ha
    exact ⟨⟨m, fun b _ hag i hi ↦ (hag i hi).trans (ha' i hi)⟩, m,
      fun k hk ↦ ⟨hk, fun i hi ↦ ha' i hi⟩⟩

/-- The Hausdorff branch space is totally separated. -/
instance instTotallySeparatedSpace : TotallySeparatedSpace HausdorffBranchSpace := by
  have hnode : ∀ n : Node, IsClopen ({node n} : Set HausdorffBranchSpace) := fun n ↦
    ⟨isClosed_singleton_node n, isOpen_singleton_node n⟩
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun p q hpq ↦ ?_
  rcases p with n | a
  · exact ⟨{node n}, hnode n, mem_singleton _, fun hq ↦ hpq (mem_singleton_iff.1 hq).symm⟩
  · rcases q with n | b
    · exact ⟨{node n}ᶜ, (hnode n).compl, hpq, fun hq ↦ hq (mem_singleton _)⟩
    · have hne : code a ≠ code b := fun h ↦ hpq (congrArg ordi (code_injective h))
      obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
      exact ⟨cyl (code a) (i + 1), isClopen_cyl _ _, fun _ _ ↦ rfl,
        fun h ↦ hi (h i (Nat.lt_succ_self i)).symm⟩

/-! ### Semiregularity -/

/-- The basic neighbourhood of the ordinal `α` with cylinder length `m` and tails prescribed by
`e`: the ordinals `b ≤ α` whose code agrees with that of `α` below `m` and, for each of them, the
nodes of its branch from length `e b` onwards. -/
def basic (α : OmegaOne) (m : ℕ) (e : OmegaOne → ℕ) : Set HausdorffBranchSpace :=
  {p | (∃ b ≤ α, (∀ i < m, code b i = code α i) ∧ p = ordi b) ∨
    ∃ b ≤ α, (∀ i < m, code b i = code α i) ∧ ∃ k ≥ e b, p = node (branch b k)}

/-- The basic neighbourhoods are open. -/
theorem isOpen_basic (α : OmegaOne) (m : ℕ) (e : OmegaOne → ℕ) : IsOpen (basic α m e) := by
  rw [isOpen_iff]
  intro a ha
  have haα : a ≤ α ∧ ∀ i < m, code a i = code α i := by
    rcases ha with ⟨b, hb, hag, h⟩ | ⟨b, _, _, k, _, h⟩
    · exact (ordi.inj h) ▸ ⟨hb, hag⟩
    · exact absurd h (by simp)
  exact ⟨⟨m, fun b hb hag ↦
      Or.inl ⟨b, hb.trans haα.1, fun i hi ↦ (hag i hi).trans (haα.2 i hi), rfl⟩⟩,
    e a, fun k hk ↦ Or.inr ⟨a, haα.1, haα.2, k, hk, rfl⟩⟩

/-- Above any thresholds there are thresholds for which the basic neighbourhood of `α` with
cylinder length `m` is regular open. -/
theorem exists_interior_closure_basic_eq (α : OmegaOne) (m : ℕ) (m' : OmegaOne → ℕ) :
    ∃ e : OmegaOne → ℕ, (∀ b, m' b ≤ e b) ∧
      interior (closure (basic α m e)) = basic α m e := by
  obtain ⟨e, hme, he⟩ := exists_tail_fn α (fun b ↦ max (m' b) m)
  refine ⟨e, fun b ↦ le_trans (le_max_left _ _) (hme b), Subset.antisymm ?_
    ((isOpen_basic α m e).subset_interior_iff.2 subset_closure)⟩
  have hnode : ∀ n : Node, node n ∈ closure (basic α m e) → node n ∈ basic α m e := by
    intro n hn
    obtain ⟨q, hq1, hq2⟩ := mem_closure_iff.1 hn _ (isOpen_singleton_node n) rfl
    rw [mem_singleton_iff] at hq1
    exact hq1 ▸ hq2
  rintro (n | γ) hq
  · exact hnode n (interior_subset hq)
  · obtain ⟨-, k₀, hk₀⟩ := isOpen_iff.1 isOpen_interior γ hq
    have key : ∀ k ≥ k₀, ∃ b ≤ α, (e b ≤ k ∧ ∀ i < k, code γ i = code b i) ∧
        ∀ i < m, code b i = code α i := by
      intro k hk
      rcases hnode _ (interior_subset (hk₀ k hk)) with ⟨b, _, _, h⟩ | ⟨b, hb, hbα, l, hl, h⟩
      · exact absurd h (by simp)
      · obtain ⟨hkl, hag⟩ := branch_eq_branch (node.inj h)
        exact ⟨b, hb, ⟨hkl ▸ hl, hag⟩, hbα⟩
    obtain ⟨b, hb, hz⟩ := he (code γ) k₀ fun k hk ↦ (key k hk).imp fun b h ↦ ⟨h.1, h.2.1⟩
    have hγ : γ = b := code_injective hz
    obtain ⟨b', -, ⟨-, hag⟩, hb'α⟩ := key (max k₀ m) (le_max_left _ _)
    refine Or.inl ⟨γ, hγ ▸ hb, fun i hi ↦ ?_, rfl⟩
    exact (hag i (lt_of_lt_of_le hi (le_max_right _ _))).trans (hb'α i hi)

/-- The Hausdorff branch space is semiregular. -/
instance instSemiregularSpace : SemiregularSpace HausdorffBranchSpace := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro u hu
    rw [← hu]
    exact isOpen_interior
  · rintro (n | α) u hpu hu
    · refine ⟨{node n}, ?_, rfl, by simpa using hpu⟩
      change interior (closure {node n}) = {node n}
      rw [(isClosed_singleton_node n).closure_eq, (isOpen_singleton_node n).interior_eq]
    · obtain ⟨m, hlow⟩ := (isOpen_iff.1 hu α hpu).1
      choose! m' hm' using fun b (hb : b ≤ α ∧ ∀ i < m, code b i = code α i) ↦
        (isOpen_iff.1 hu b (hlow b hb.1 hb.2)).2
      obtain ⟨e, hme, hreg⟩ := exists_interior_closure_basic_eq α m m'
      refine ⟨basic α m e, hreg, Or.inl ⟨α, le_rfl, fun _ _ ↦ rfl, rfl⟩, ?_⟩
      rintro p (⟨b, hb, hag, rfl⟩ | ⟨b, hb, hag, k, hk, rfl⟩)
      · exact hlow b hb hag
      · exact hm' b ⟨hb, hag⟩ k (le_trans (hme b) hk)

/-! ### Hereditary separability and the failure of the Lindelöf property -/

/-- The Hausdorff branch space is hereditarily separable: the nodes of a subset together with
its least ordinal in each cylinder are dense in it. -/
instance instHereditarilySeparableSpace : HereditarilySeparableSpace HausdorffBranchSpace := by
  classical
  refine ⟨fun S ↦ ?_⟩
  let T : Node → Set OmegaOne := fun s ↦ {a | ordi a ∈ S ∧ ∀ i : Fin s.1, code a i = s.2 i}
  have hex : ∀ s, ∃ d, (T s).Nonempty → d ∈ T s ∧ ∀ a ∈ T s, d ≤ a := by
    intro s
    by_cases h : (T s).Nonempty
    · exact ⟨wellFounded_lt.min (T s) h, fun _ ↦ ⟨wellFounded_lt.min_mem _ h,
        fun a ha ↦ not_lt.1 (wellFounded_lt.not_lt_min (T s) ha)⟩⟩
    · exact ⟨⊥, fun h' ↦ absurd h' h⟩
  choose μ hμ using hex
  let D : Set HausdorffBranchSpace :=
    (S ∩ range node) ∪ {p | ∃ s, (T s).Nonempty ∧ p = ordi (μ s)}
  have hDc : D.Countable := by
    refine ((countable_range (node : Node → HausdorffBranchSpace)).mono
      inter_subset_right).union ?_
    refine (countable_range fun s : Node ↦ ordi (μ s)).mono ?_
    rintro p ⟨s, -, rfl⟩
    exact ⟨s, rfl⟩
  have hDS : D ⊆ S := by
    rintro p (hp | ⟨s, hs, rfl⟩)
    · exact hp.1
    · exact (hμ s hs).1.1
  refine separableSpace_of_subset_closure hDc hDS ?_
  rintro (n | a) hp
  · exact subset_closure (Or.inl ⟨hp, n, rfl⟩)
  · rw [mem_closure_iff]
    intro o ho hao
    obtain ⟨m, hm⟩ := (isOpen_iff.1 ho a hao).1
    have haT : a ∈ T (branch a m) := ⟨hp, fun _ ↦ rfl⟩
    obtain ⟨hμT, hμle⟩ := hμ _ ⟨a, haT⟩
    exact ⟨ordi (μ (branch a m)), hm _ (hμle a haT) fun i hi ↦ hμT.2 ⟨i, hi⟩,
      Or.inr ⟨branch a m, ⟨a, haT⟩, rfl⟩⟩

/-- The Hausdorff branch space is separable. -/
instance instSeparableSpace : TopologicalSpace.SeparableSpace HausdorffBranchSpace :=
  CompactHausdorff.hereditarilySeparable_separable

/-- The Hausdorff branch space is not Lindelöf, because its continuous image, the branch space
over `ω₁`, is not. -/
theorem not_lindelofSpace : ¬LindelofSpace HausdorffBranchSpace := fun _ ↦
  BranchSpace.not_lindelofSpace <| isLindelof_univ_iff.1 <| by
    rw [← surjective_toBranchSpace.range_eq]
    exact isLindelof_range continuous_toBranchSpace

/-- The Hausdorff branch space is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace HausdorffBranchSpace :=
  fun _ ↦ not_lindelofSpace inferInstance

/-- The Hausdorff branch space is not metacompact, being separable and not Lindelöf. -/
theorem not_metacompactSpace : ¬MetacompactSpace HausdorffBranchSpace := fun _ ↦
  not_lindelofSpace lindelofSpace_of_separableSpace_of_metacompactSpace

end HausdorffBranchSpace

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.HyperbolicRegion
section _Consolidated_012

/-!
# The closed hyperbolic region

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The closed region bounded by the two branches of the hyperbola `xy = 1`. -/
def hyperbolicRegionSet : Set (ℝ × ℝ) := {p | 1 ≤ p.1 * p.2}

/-- The hyperbolic region with its Euclidean subspace topology. -/
abbrev HyperbolicRegion := ↥hyperbolicRegionSet

namespace HyperbolicRegion

/-- The region is closed in the plane. -/
theorem isClosed_set : IsClosed hyperbolicRegionSet :=
  isClosed_le continuous_const (continuous_fst.mul continuous_snd)

/-- The region is locally compact. -/
instance : LocallyCompactSpace HyperbolicRegion := isClosed_set.locallyCompactSpace

/-- The first coordinate of a point of the region cannot vanish. -/
theorem fst_ne_zero (p : HyperbolicRegion) : p.val.1 ≠ 0 := by
  intro h
  have hp := p.property
  change 1 ≤ p.val.1 * p.val.2 at hp
  rw [h, zero_mul] at hp
  norm_num at hp

/-- Multiplying the second coordinate by the first straightens the hyperbolic boundary. -/
def productHomeomorph : HyperbolicRegion ≃ₜ ({x : ℝ | x ≠ 0} × Ici (1 : ℝ)) where
  toFun p := (⟨p.val.1, fst_ne_zero p⟩, ⟨p.val.1 * p.val.2, p.property⟩)
  invFun p := ⟨(p.1.val, p.2.val / p.1.val), by
    change 1 ≤ p.1.val * (p.2.val / p.1.val)
    rw [mul_div_cancel₀ _ p.1.property]
    exact p.2.property⟩
  left_inv p := by
    apply Subtype.ext
    apply Prod.ext
    · rfl
    · exact mul_div_cancel_left₀ _ (fst_ne_zero p)
  right_inv p := by
    apply Prod.ext
    · rfl
    · apply Subtype.ext
      exact mul_div_cancel₀ _ p.1.property
  continuous_toFun := ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
    (((continuous_fst.comp continuous_subtypeVal).mul
      (continuous_snd.comp continuous_subtypeVal)).subtype_mk _)
  continuous_invFun :=
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      ((continuous_subtypeVal.comp continuous_snd).div
        (continuous_subtypeVal.comp continuous_fst) (fun p ↦ p.1.property))).subtype_mk
        (fun p ↦ by
          change 1 ≤ p.1.val * (p.2.val / p.1.val)
          rw [mul_div_cancel₀ _ p.1.property]
          exact p.2.property)

/-- The region has locally arc-connected neighbourhoods. -/
instance : LocallyInjectivelyPathConnectedSpace HyperbolicRegion := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  let : LocallyInjectivelyPathConnectedSpace {x : ℝ | x ≠ 0} :=
    locallyInjectivelyPathConnectedSpace_open isOpen_compl_singleton
  let : LocallyInjectivelyPathConnectedSpace (Ici (1 : ℝ)) :=
    locallyInjectivelyPathConnectedSpace_of_convex (convex_Ici 1)
  exact (Homeomorph.locallyInjectivelyPathConnectedSpace_iff productHomeomorph).mpr inferInstance

/-- The first projection of the region is the punctured real line. -/
theorem image_fst : Prod.fst '' hyperbolicRegionSet = ({0}ᶜ : Set ℝ) := by
  ext x
  constructor
  · rintro ⟨p, hp, rfl⟩
    exact fst_ne_zero ⟨p, hp⟩
  · intro hx
    refine ⟨(x, 1 / x), ?_, rfl⟩
    change 1 ≤ x * (1 / x)
    rw [mul_one_div_cancel hx]

/-- The image of this closed set under the first projection is not closed. -/
theorem not_isClosed_image_fst : ¬ IsClosed (Prod.fst '' hyperbolicRegionSet) := by
  rw [image_fst, isClosed_compl_iff]
  exact not_isOpen_singleton (0 : ℝ)

/-- The projection from the Euclidean plane is not a closed map. -/
theorem not_isClosedMap_fst : ¬ IsClosedMap (Prod.fst : ℝ × ℝ → ℝ) :=
  fun h ↦ not_isClosed_image_fst (h hyperbolicRegionSet isClosed_set)

/-- The region is not compact. -/
theorem not_compactSpace : ¬ CompactSpace HyperbolicRegion := by
  intro h
  apply not_isClosed_image_fst
  have hc := (isCompact_range (continuous_fst.comp
    (continuous_subtypeVal : Continuous (Subtype.val : HyperbolicRegion → ℝ × ℝ)))).isClosed
  have he : range (fun p : HyperbolicRegion ↦ p.val.1) = Prod.fst '' hyperbolicRegionSet := by
    ext x
    constructor
    · rintro ⟨p, rfl⟩; exact ⟨p.val, p.property, rfl⟩
    · rintro ⟨p, hp, rfl⟩; exact ⟨⟨p, hp⟩, rfl⟩
  change IsClosed (range (fun p : HyperbolicRegion ↦ p.val.1)) at hc
  rwa [he] at hc

end HyperbolicRegion
end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.HyperbolicRegionProperties
section _Consolidated_013

/-!
# Separation and cardinality of the hyperbolic region

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.HyperbolicRegion

/-- The vertical ray above `(1,1)` lies in the region. -/
def verticalRay : Ici (1 : ℝ) → HyperbolicRegion :=
  fun t ↦ ⟨(1, t.val), by
    change 1 ≤ 1 * t.val
    simpa only [one_mul, mem_Ici] using t.property⟩

/-- The vertical ray is injective. -/
theorem verticalRay_injective : Function.Injective verticalRay := by
  intro s t h
  apply Subtype.ext
  exact congrArg (fun p : HyperbolicRegion ↦ p.val.2) h

/-- The region is nonempty. -/
instance : Nonempty HyperbolicRegion := ⟨verticalRay ⟨1, le_rfl⟩⟩

/-- The region has at least two points. -/
instance : Nontrivial HyperbolicRegion := by
  let : Nontrivial (Ici (1 : ℝ)) := ⟨⟨⟨1, le_rfl⟩, ⟨2, by norm_num⟩, by
    intro h
    have := congrArg Subtype.val h
    norm_num at this⟩⟩
  exact verticalRay_injective.nontrivial

/-- The two hyperbolic branches form a disconnected space. -/
theorem not_preconnectedSpace : ¬ PreconnectedSpace HyperbolicRegion := by
  intro h
  have hp := (isPreconnected_iff_preconnectedSpace.mpr h).image Prod.fst
    continuous_fst.continuousOn
  rw [image_fst] at hp
  have hz := hp.Icc_subset (show (-1 : ℝ) ∈ ({0}ᶜ : Set ℝ) by norm_num)
    (show (1 : ℝ) ∈ ({0}ᶜ : Set ℝ) by norm_num)
    (show (0 : ℝ) ∈ Icc (-1) 1 by constructor <;> norm_num)
  exact hz rfl

/-- No point of the region is isolated. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint HyperbolicRegion := by
  intro h
  have ht := (Homeomorph.hasIsolatedPoint_iff productHomeomorph).mp h
  obtain ⟨p, hp⟩ := ht.exists_isOpen_singleton
  let : Nontrivial (Ici (1 : ℝ)) := ⟨⟨⟨1, le_rfl⟩, ⟨2, by norm_num⟩, by
    intro he
    have := congrArg Subtype.val he
    norm_num at this⟩⟩
  let : ConnectedSpace (Ici (1 : ℝ)) := isConnected_iff_connectedSpace.mp isConnected_Ici
  have hsing : IsOpen ({p.2} : Set (Ici (1 : ℝ))) := by
    convert hp.preimage (continuous_const.prodMk continuous_id :
      Continuous (fun t : Ici (1 : ℝ) ↦ (p.1, t))) using 1
    ext t
    change t = p.2 ↔ (p.1, t) = p
    exact ⟨fun he ↦ by rw [he], fun he ↦ congrArg Prod.snd he⟩
  exact not_isOpen_singleton p.2 hsing

/-- The region has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum HyperbolicRegion := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  simpa only [mk_Ici_real] using mk_le_of_injective verticalRay_injective

end TopologyByExample.HyperbolicRegion

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.IncidenceBases
section _Consolidated_014

/-!
# Bases in incidence spaces and their disjoint sums

The countability of the underlying group makes even the collection
of all opens countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G] (S : Set G)

/-- A proper closed set is a finite union of blocks and singletons. -/
theorem closed_code {U : Set (Point S)} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ I : Finset G, ∃ D : Finset (Point S), Uᶜ = (⋃ i ∈ I, block S i) ∪ D := by
  classical
  obtain ⟨K, hK, he⟩ := (isOpen_iff.mp ho).1 hu
  let L := {i ∈ K | block S i ⊆ Uᶜ}
  have hl : L.Finite := hK.subset fun _ hx ↦ hx.1
  have hf (i) (hi : i ∈ K \ L) : (block S i \ U).Finite := by
    have hn : ¬block S i ⊆ Uᶜ := fun h ↦ hi.2 ⟨hi.1, h⟩
    obtain ⟨x, hx, hux⟩ := not_subset.mp hn
    exact (isOpen_iff.mp ho).2 i x (notMem_compl_iff.mp hux) hx
  have hd : (Uᶜ \ ⋃ i ∈ L, block S i).Finite := by
    refine (he.union ((show (K \ L).Finite from hK.sdiff).biUnion hf)).subset ?_
    rintro x ⟨hx, hn⟩
    by_cases h : x ∈ ⋃ i ∈ K, block S i
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
      exact Or.inr (mem_iUnion₂.mpr ⟨i, ⟨hi, fun hL ↦ hn (mem_iUnion₂.mpr ⟨i, hL, hxi⟩)⟩,
        hxi, hx⟩)
    · exact Or.inl ⟨hx, h⟩
  refine ⟨hl.toFinset, hd.toFinset, ?_⟩
  simp only [Finite.mem_toFinset, Finite.coe_toFinset]
  have hs : (⋃ i ∈ L, block S i) ⊆ Uᶜ := iUnion₂_subset fun _ hi ↦ hi.2
  exact (union_sdiff_cancel hs).symm

/-- Countable incidence spaces have only countably many open subsets. -/
theorem second [Countable G] : SecondCountableTopology (Point S) := by
  classical
  let f (p : Finset G × Finset (Point S)) :=
    ((⋃ i ∈ p.1, block S i) ∪ (p.2 : Set (Point S)))ᶜ
  refine isTopologicalBasis_opens.secondCountableTopology
    (((countable_range f).insert ∅).mono ?_)
  intro U hU
  rcases U.eq_empty_or_nonempty with h | h
  · exact Or.inl h
  obtain ⟨I, D, he⟩ := closed_code S hU h
  exact Or.inr ⟨(I, D), (congrArg (fun s ↦ sᶜ) he).symm.trans (compl_compl U)⟩

namespace Periodic

variable (F : System)

/-- Compact summands give a paracompact sum. -/
theorem para : ParacompactSpace F.total := by
  let (i : F.I) : NoetherianSpace (F.piece i) := noetherian
  exact inferInstanceAs (ParacompactSpace (Σ i, F.piece i))

/-- The summands are open and second countable. -/
theorem first [∀ i, Countable (F.G i)] : FirstCountableTopology F.total := by
  let (i : F.I) : SecondCountableTopology (F.piece i) := second _
  constructor
  intro x
  rw [Sigma.nhds_eq]
  infer_instance

attribute [local instance] multCountable

/-- Countably many second countable summands. -/
theorem sequenceSecond : SecondCountableTopology Y := by
  let (i : ℕ) : SecondCountableTopology (X i) := second _
  exact inferInstanceAs (SecondCountableTopology (Σ i, X i))

/-- The basis of compact open neighbourhoods inside single summands. -/
theorem basis : PrespectralSpace F.total where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    rintro ⟨i, x⟩ U hx hU
    let V := Sigma.mk i ⁻¹' U
    have hc : IsCompact V := noetherianSpace_iff_isCompact.mp noetherian _
    exact ⟨_, ⟨isOpenMap_sigmaMk V (hU.preimage continuous_sigmaMk),
      hc.image continuous_sigmaMk⟩, ⟨x, hx, rfl⟩, image_preimage_subset _ _⟩

/-- Each summand is a compact clopen neighbourhood of its points. -/
theorem relativelyCompact : LocallyRelativelyCompactSpace F.total where
  exists_isOpen_isCompact_closure := by
    rintro ⟨i, x⟩
    let : NoetherianSpace (F.piece i) := noetherian
    exact ⟨_, isOpen_range_sigmaMk, ⟨x, rfl⟩, by
      rw [isClosed_range_sigmaMk.closure_eq]
      exact isCompact_range continuous_sigmaMk⟩

/-- Each nonempty open subset inside a summand is hyperconnected. -/
theorem lc : LocallyConnectedSpace F.total := by
  apply locallyConnectedSpace_iff_isTopologicalBasis_isOpen_isPreconnected.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro ⟨i, x⟩ U hx hU
  let := F.hyper i
  let V := Sigma.mk i ⁻¹' U
  have ho : IsOpen V := hU.preimage continuous_sigmaMk
  have hp : IsPreconnected V := by
    have hi := PreirreducibleSpace.isPreirreducible_univ.subset_irreducible
      (show V.Nonempty from ⟨x, hx⟩) ho Subset.rfl (subset_univ V)
    exact hi.2.isPreconnected
  exact ⟨_, ⟨isOpenMap_sigmaMk V ho, hp.image _ continuous_sigmaMk.continuousOn⟩,
    ⟨x, hx, rfl⟩, image_preimage_subset _ _⟩

/-- The closure of an open set fills every summand that it meets. -/
theorem ed : ExtremallyDisconnected F.total where
  open_closure U hU := by
    rw [isOpen_sigma_iff]
    intro i
    let := F.hyper i
    rw [isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk]
    rcases (Sigma.mk i ⁻¹' U).eq_empty_or_nonempty with h | h
    · rw [h, closure_empty]
      exact isOpen_empty
    · rw [((hU.preimage continuous_sigmaMk).dense h).closure_eq]
      exact isOpen_univ

/-- Each summand is a nondegenerate compact connected subset. -/
theorem notPunctiform : ¬ PunctiformSpace F.total := by
  intro h
  obtain ⟨i⟩ := (inferInstance : Nonempty F.I)
  let := F.hyper i
  let : NoetherianSpace (F.piece i) := noetherian
  obtain ⟨x, y, hn⟩ := exists_pair_ne (F.piece i)
  have hs := h.out (range (Sigma.mk (β := F.piece) i)) (isCompact_range continuous_sigmaMk)
    (isPreconnected_range continuous_sigmaMk)
  exact hn (sigma_mk_injective (hs ⟨x, rfl⟩ ⟨y, rfl⟩))

/-- Each Boolean summand has countable neighbourhood bases. -/
theorem spectrumFirst : FirstCountableTopology spectrum.total := by
  let : ∀ i, Countable (spectrum.G i) := fun _ ↦ inferInstanceAs (Countable (V 2))
  exact first spectrum

/-- A countable deletion misses a nontrivial connected summand. -/
theorem noDispersion [Uncountable F.I] : ¬ HasCountableDispersionSet F.total := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨i, hi⟩ : ∃ i, i ∉ Sigma.fst '' D := by
    by_contra! he
    have hh := hd.image Sigma.fst
    rw [eq_univ_of_forall he] at hh
    exact not_countable (countable_univ_iff.mp hh)
  let := F.hyper i
  obtain ⟨x, y, hn⟩ := exists_pair_ne (F.piece i)
  have hm : range (Sigma.mk (β := F.piece) i) ⊆ Dᶜ := by
    rintro _ ⟨z, rfl⟩ hz
    exact hi ⟨_, hz, rfl⟩
  have hs := ht _ hm (isPreconnected_range continuous_sigmaMk)
  exact hn (sigma_mk_injective (hs ⟨x, rfl⟩ ⟨y, rfl⟩))

open Cardinal

/-- The identity elements, one in each open summand. -/
def sectionPoint (i : F.I) : F.total := ⟨i, ⟨1⟩⟩

/-- The identity section is closed and discrete. -/
theorem sectionClosed :
    IsClosed (range (sectionPoint F)) ∧ IsDiscrete (range (sectionPoint F)) := by
  constructor
  · rw [isClosed_sigma_iff]
    intro i
    have he : Sigma.mk i ⁻¹' range (sectionPoint F) = {(⟨1⟩ : F.piece i)} := by
      ext x
      constructor
      · rintro ⟨j, hj⟩
        have hji : j = i := congrArg Sigma.fst hj
        subst j
        exact (sigma_mk_injective (β := F.piece) (i := i) hj).symm
      · rintro rfl
        exact ⟨i, rfl⟩
    rw [he]
    exact isClosed_singleton
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨range (Sigma.mk (β := F.piece) i), isOpen_range_sigmaMk, ?_⟩
    ext z
    constructor
    · rintro ⟨⟨x, rfl⟩, ⟨j, he⟩⟩
      have hji : j = i := congrArg Sigma.fst he
      subst j
      exact he.symm
    · rintro rfl
      exact ⟨⟨_, rfl⟩, ⟨_, rfl⟩⟩

/-- No countable set meets all the Boolean components. -/
theorem spectrumNoDispersion : ¬ HasCountableDispersionSet spectrum.total := by
  have hu : Uncountable (ℕ → Bool) := by
    constructor
    intro h
    obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨k, hk⟩ := he (fun n ↦ !(e n n))
    have hx := congrFun hk k
    simp at hx
  let : Uncountable spectrum.I := hu
  exact noDispersion spectrum

end Periodic

end TopologyByExample.Spaces.Incidence

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.IndiscreteSums
section _Consolidated_015

/-!
# Sums of a point and of two-point indiscrete spaces

Two small finite spaces built as disjoint sums: the sum `Unit ⊕ WithTopology Bool ⊤` of a point and
the two-point indiscrete space, and the sum `WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤` of two
copies of the two-point indiscrete space. Neither is T₀, but both are R₀ (a sum of R₀ spaces is
R₀), so their Kolmogorov quotients are T₁; being finite, these quotients are discrete.

## Main statements

* `TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum`: the Kolmogorov
  quotient of the sum of a point and the two-point indiscrete space is discrete.
* `TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pairSum`: the Kolmogorov
  quotient of the sum of two two-point indiscrete spaces is discrete.

## Tags

indiscrete space, disjoint sum, Kolmogorov quotient

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace IndiscreteSums

/-- The Kolmogorov quotient of a finite R₀ space is discrete: it is finite and T₁. -/
theorem discreteTopology_separationQuotient_of_finite (X : Type*) [TopologicalSpace X] [Finite X]
    [R0Space X] : DiscreteTopology (SeparationQuotient X) := by
  have : Finite (SeparationQuotient X) :=
    Finite.of_surjective _ SeparationQuotient.surjective_mk
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.2 inferInstance
  infer_instance

/-- The Kolmogorov quotient of the sum of a point and the two-point indiscrete space is
discrete. -/
theorem discreteTopology_separationQuotient_pointSum :
    DiscreteTopology (SeparationQuotient (Unit ⊕ WithTopology Bool ⊤)) :=
  discreteTopology_separationQuotient_of_finite _

/-- The Kolmogorov quotient of the sum of two two-point indiscrete spaces is discrete. -/
theorem discreteTopology_separationQuotient_pairSum :
    DiscreteTopology (SeparationQuotient (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤)) :=
  discreteTopology_separationQuotient_of_finite _

end IndiscreteSums

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.InfiniteCage
section _Consolidated_016

/-!
# The infinite cage

For `n ≥ 1` let `Aₙ` be the segment of points `(1 / n, y, 0)` of space with `0 ≤ y ≤ 3n`, let `Bₙ`
be the segment of points `(0, y, 0)` with `2n - 1 / 2 ≤ y ≤ 2n + 1 / 2`, and let `Cₙ` be the arc of
points `(x, 2n, x (1 / n - x))` with `0 ≤ x ≤ 1 / n`, which joins the point `(0, 2n, 0)` of `Bₙ` to
the point `(1 / n, 2n, 0)` of `Aₙ`. The *infinite cage* is the union of all the sets
`Dₙ = Aₙ ∪ Bₙ ∪ Cₙ`, with the subspace topology of `ℝ³`. In this file the pieces are indexed
from `0`: `piece m` is `D_{m + 1}`.

The pieces `Dₙ` are pairwise disjoint, compact and path connected. Every point `(0, y, 0)` of a
segment `Bₙ` is the limit of the points `(1 / k, y, 0)` of the segments `A_k` along any infinite
set of indices `k`. Hence a closed set containing infinitely many of the segments `A_k` contains
every `Bₙ`, and the cage is connected. By Sierpiński's theorem a path, whose image is a continuum
covered by the countably many disjoint closed pieces, stays in one piece, so the cage is not path
connected. It is not locally connected: in the slab `7 / 4 < y < 2`, which meets no arc `Cₙ`, the
first coordinates of its points lie in the countable set of the numbers `0` and `1 / k`. It is not
weakly locally compact at the end `(0, 5 / 2, 0)` of `B₁`: a compact neighbourhood would contain
the limits `(0, y, 0)` of points of the segments `A_k`, for some `y` just above `5 / 2`, which are
not in the cage. It is a `Gδ` subset of space, hence completely metrizable.

## Main definitions

* `TopologyByExample.InfiniteCage.cage`, `TopologyByExample.InfiniteCage`: the space.

## Main statements

* `TopologyByExample.InfiniteCage.isGδ_cage`: the cage is a `Gδ` subset of `ℝ³`.
* `TopologyByExample.InfiniteCage.pieces_spec`,
  `TopologyByExample.InfiniteCage.pairwise_disjoint_piece`,
  `TopologyByExample.InfiniteCage.isPathConnected_piece`,
  `TopologyByExample.InfiniteCage.isCompact_piece`:
  the pieces are pairwise disjoint, path connected and compact.
* `TopologyByExample.InfiniteCage.not_isCompact_of_mem_nhds_corner`: the point `(0, 5 / 2, 0)` has
  no compact neighbourhood.
* `TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace`,
  `TopologyByExample.InfiniteCage.sigmaCompactSpace`,
  `TopologyByExample.InfiniteCage.preconnectedSpace`,
  `TopologyByExample.InfiniteCage.not_pathPreconnectedSpace`,
  `TopologyByExample.InfiniteCage.not_locallyConnectedSpace`,
  `TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace`,
  `TopologyByExample.InfiniteCage.not_totallyPathDisconnectedSpace`.

## Tags

infinite cage, connected, path connected, locally compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Function Set Topology TopologicalSpace Metric

namespace TopologyByExample

namespace InfiniteCage

/-- A projection along a compact set preserves closedness: if `F ⊆ X × Y` is closed and `K ⊆ Y`
is compact, the set of `x` with `(x, y) ∈ F` for some `y ∈ K` is closed. -/
theorem isClosed_setOf_exists_mem {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {K : Set Y} (hK : IsCompact K) {F : Set (X × Y)} (hF : IsClosed F) :
    IsClosed {x | ∃ y ∈ K, (x, y) ∈ F} := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  have hG : IsClosed ((Prod.map id ((↑) : K → Y)) ⁻¹' F) :=
    hF.preimage (continuous_id.prodMap continuous_subtypeVal)
  convert isClosedMap_fst_of_compactSpace _ hG using 1
  ext x
  constructor
  · rintro ⟨y, hy, h⟩
    exact ⟨(x, ⟨y, hy⟩), h, rfl⟩
  · rintro ⟨⟨x, y⟩, h, rfl⟩
    exact ⟨y, y.property, h⟩

/-- The segment `A_{m + 1}`: the points `(1 / (m + 1), y, 0)` with `0 ≤ y ≤ 3 (m + 1)`. -/
noncomputable def segA (m : ℕ) : Set (ℝ × ℝ × ℝ) :=
  {1 / ((m : ℝ) + 1)} ×ˢ (Icc 0 (3 * ((m : ℝ) + 1)) ×ˢ {0})

/-- The segment `B_{m + 1}`: the points `(0, y, 0)` with `|y - 2 (m + 1)| ≤ 1 / 2`. -/
noncomputable def segB (m : ℕ) : Set (ℝ × ℝ × ℝ) :=
  {0} ×ˢ (Icc (2 * ((m : ℝ) + 1) - 1 / 2) (2 * ((m : ℝ) + 1) + 1 / 2) ×ˢ {0})

/-- The arc `C_{m + 1}`: the points `(x, 2 (m + 1), x (1 / (m + 1) - x))` with
`0 ≤ x ≤ 1 / (m + 1)`. -/
noncomputable def arcC (m : ℕ) : Set (ℝ × ℝ × ℝ) :=
  (fun x : ℝ ↦ (x, 2 * ((m : ℝ) + 1), x * (1 / ((m : ℝ) + 1) - x))) '' Icc 0 (1 / ((m : ℝ) + 1))

/-- The piece `D_{m + 1} = A_{m + 1} ∪ B_{m + 1} ∪ C_{m + 1}`. -/
noncomputable def piece (m : ℕ) : Set (ℝ × ℝ × ℝ) := segA m ∪ segB m ∪ arcC m

/-- The infinite cage: the union of the pieces. -/
noncomputable def cage : Set (ℝ × ℝ × ℝ) := ⋃ m, piece m

theorem mem_segA {m : ℕ} {p : ℝ × ℝ × ℝ} :
    p ∈ segA m ↔ p.1 = 1 / ((m : ℝ) + 1) ∧ 0 ≤ p.2.1 ∧ p.2.1 ≤ 3 * ((m : ℝ) + 1) ∧ p.2.2 = 0 := by
  simp [segA, and_assoc]

theorem mem_segB {m : ℕ} {p : ℝ × ℝ × ℝ} :
    p ∈ segB m ↔ p.1 = 0 ∧ 2 * ((m : ℝ) + 1) - 1 / 2 ≤ p.2.1 ∧
      p.2.1 ≤ 2 * ((m : ℝ) + 1) + 1 / 2 ∧ p.2.2 = 0 := by
  simp [segB, and_assoc]

theorem mem_arcC {m : ℕ} {p : ℝ × ℝ × ℝ} :
    p ∈ arcC m ↔ 0 ≤ p.1 ∧ p.1 ≤ 1 / ((m : ℝ) + 1) ∧ p.2.1 = 2 * ((m : ℝ) + 1) ∧
      p.2.2 = p.1 * (1 / ((m : ℝ) + 1) - p.1) := by
  obtain ⟨x, y, z⟩ := p
  simp only [arcC, mem_image, mem_Icc, Prod.mk.injEq]
  constructor
  · rintro ⟨t, ⟨h0, h1⟩, rfl, rfl, rfl⟩; exact ⟨h0, h1, rfl, rfl⟩
  · rintro ⟨h0, h1, rfl, rfl⟩; exact ⟨x, ⟨h0, h1⟩, rfl, rfl, rfl⟩

theorem isCompact_piece (m : ℕ) : IsCompact (piece m) :=
  ((isCompact_singleton.prod (isCompact_Icc.prod isCompact_singleton)).union
    (isCompact_singleton.prod (isCompact_Icc.prod isCompact_singleton))).union
    (isCompact_Icc.image (by fun_prop))

theorem isClosed_piece (m : ℕ) : IsClosed (piece m) := (isCompact_piece m).isClosed

/-- The arc meets the segment `A` at `(1 / (m + 1), 2 (m + 1), 0)`. -/
theorem mem_segA_inter_arcC (m : ℕ) :
    ((1 / ((m : ℝ) + 1), 2 * ((m : ℝ) + 1), 0) : ℝ × ℝ × ℝ) ∈ segA m ∩ arcC m := by
  refine ⟨mem_segA.2 ⟨rfl, by positivity, by linarith [m.cast_nonneg' (α := ℝ)], rfl⟩,
    mem_arcC.2 ⟨by positivity, le_rfl, rfl, by ring⟩⟩

/-- The arc meets the segment `B` at `(0, 2 (m + 1), 0)`. -/
theorem mem_segB_inter_arcC (m : ℕ) :
    ((0, 2 * ((m : ℝ) + 1), 0) : ℝ × ℝ × ℝ) ∈ segB m ∩ arcC m :=
  ⟨mem_segB.2 ⟨rfl, by linarith, by linarith, rfl⟩,
    mem_arcC.2 ⟨le_rfl, by positivity, rfl, by ring⟩⟩

theorem isPathConnected_segA (m : ℕ) : IsPathConnected (segA m) :=
  ((convex_singleton _).prod ((convex_Icc _ _).prod (convex_singleton _))).isPathConnected
    ⟨_, (mem_segA_inter_arcC m).1⟩

theorem isPathConnected_segB (m : ℕ) : IsPathConnected (segB m) :=
  ((convex_singleton _).prod ((convex_Icc _ _).prod (convex_singleton _))).isPathConnected
    ⟨_, (mem_segB_inter_arcC m).1⟩

theorem isPathConnected_arcC (m : ℕ) : IsPathConnected (arcC m) :=
  ((convex_Icc _ _).isPathConnected (nonempty_Icc.2 (by positivity))).image (by fun_prop)

/-- Each piece is path connected. -/
theorem isPathConnected_piece (m : ℕ) : IsPathConnected (piece m) := by
  have hAC := (isPathConnected_segA m).union (isPathConnected_arcC m) ⟨_, mem_segA_inter_arcC m⟩
  have := hAC.union (isPathConnected_segB m)
    ⟨_, Or.inr (mem_segB_inter_arcC m).2, (mem_segB_inter_arcC m).1⟩
  convert this using 1
  simp only [piece]
  ac_rfl

/-- The pieces are pairwise disjoint. -/
theorem pairwise_disjoint_piece : Pairwise (Disjoint on piece) := by
  intro m n hmn
  rw [Function.onFun, Set.disjoint_left]
  have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hmn' : (m : ℝ) ≠ n := by exact_mod_cast hmn
  have hinv : 1 / ((m : ℝ) + 1) ≠ 1 / ((n : ℝ) + 1) := by
    intro h; rw [div_eq_div_iff hm.ne' hn.ne', one_mul, one_mul] at h; exact hmn' (by linarith)
  -- intervals around `2 (m + 1)` and `2 (n + 1)` are far apart
  have hfar : 2 ≤ |2 * ((m : ℝ) + 1) - 2 * ((n : ℝ) + 1)| := by
    rcases lt_or_gt_of_ne hmn with h | h
    · have : (m : ℝ) + 1 ≤ n := by exact_mod_cast h
      rw [abs_of_neg (by linarith)]; linarith
    · have : (n : ℝ) + 1 ≤ m := by exact_mod_cast h
      rw [abs_of_pos (by linarith)]; linarith
  rintro ⟨x, y, z⟩ hpm hpn
  -- the case analysis on the three parts of each piece
  rcases hpm with (hA | hB) | hC <;> rcases hpn with (hA' | hB') | hC'
  · exact hinv ((mem_segA.1 hA).1.symm.trans (mem_segA.1 hA').1)
  · have h1 := (mem_segA.1 hA).1; have h2 := (mem_segB.1 hB').1
    simp only at h1 h2; rw [h2] at h1; exact absurd h1.symm (by positivity)
  · obtain ⟨h1, -, -, h4⟩ := mem_segA.1 hA
    obtain ⟨-, -, -, h4'⟩ := mem_arcC.1 hC'
    simp only at h1 h4 h4'
    rw [h4, h1] at h4'
    have : 1 / ((n : ℝ) + 1) - 1 / ((m : ℝ) + 1) = 0 :=
      (mul_eq_zero.1 h4'.symm).resolve_left (by positivity)
    exact hinv (by linarith)
  · have h1 := (mem_segB.1 hB).1; have h2 := (mem_segA.1 hA').1
    simp only at h1 h2; rw [h1] at h2; exact absurd h2 (by positivity)
  · obtain ⟨-, h2, h3, -⟩ := mem_segB.1 hB
    obtain ⟨-, h2', h3', -⟩ := mem_segB.1 hB'
    simp only at h2 h3 h2' h3'
    have : |2 * ((m : ℝ) + 1) - 2 * ((n : ℝ) + 1)| ≤ 1 := by rw [abs_le]; constructor <;> linarith
    linarith
  · obtain ⟨h1, h2, h3, -⟩ := mem_segB.1 hB
    obtain ⟨-, -, h3', -⟩ := mem_arcC.1 hC'
    simp only at h2 h3 h3'
    rw [h3'] at h2 h3
    have : |2 * ((m : ℝ) + 1) - 2 * ((n : ℝ) + 1)| ≤ 1 / 2 := by
      rw [abs_le]; constructor <;> linarith
    linarith
  · obtain ⟨-, -, -, h4⟩ := mem_arcC.1 hC
    obtain ⟨h1, -, -, h4'⟩ := mem_segA.1 hA'
    simp only at h1 h4 h4'
    rw [h4', h1] at h4
    have : 1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1) = 0 :=
      (mul_eq_zero.1 h4.symm).resolve_left (by positivity)
    exact hinv (by linarith)
  · obtain ⟨-, -, h3, -⟩ := mem_arcC.1 hC
    obtain ⟨h1, h2, h3', -⟩ := mem_segB.1 hB'
    simp only at h3 h2 h3'
    rw [h3] at h2 h3'
    have : |2 * ((m : ℝ) + 1) - 2 * ((n : ℝ) + 1)| ≤ 1 / 2 := by
      rw [abs_le]; constructor <;> linarith
    linarith
  · have h1 := (mem_arcC.1 hC).2.2.1; have h2 := (mem_arcC.1 hC').2.2.1
    simp only at h1 h2
    exact hmn' (by linarith)

/-- The pieces are pairwise disjoint, compact and path connected. -/
theorem pieces_spec :
    Pairwise (Disjoint on piece) ∧ ∀ n, IsCompact (piece n) ∧ IsPathConnected (piece n) :=
  ⟨pairwise_disjoint_piece, fun n ↦ ⟨isCompact_piece n, isPathConnected_piece n⟩⟩

/-- The points `(0, y, 0)` of the segments `B` lie in every closed set containing infinitely many
of the segments `A`: they are the limits of the points `(1 / (k + 1), y, 0)` of the segments
`A_{k + 1}` along any infinite set of indices. -/
theorem segB_subset_of_frequently {F : Set (ℝ × ℝ × ℝ)} (hF : IsClosed F) {J : Set ℕ}
    (hJ : J.Infinite) (hJF : ∀ m ∈ J, segA m ⊆ F) (n : ℕ) : segB n ⊆ F := by
  rintro ⟨x, y, z⟩ hp
  obtain ⟨hx, hy0, -, hz⟩ := mem_segB.1 hp
  simp only at hx hy0 hz
  subst hx hz
  have hy : 0 ≤ y := by linarith [n.cast_nonneg' (α := ℝ)]
  have hlim : Tendsto (fun k : ℕ ↦ ((1 / ((k : ℝ) + 1), y, 0) : ℝ × ℝ × ℝ)) atTop
      (𝓝 (0, y, 0)) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.prodMk_nhds tendsto_const_nhds
  refine hF.mem_of_frequently_of_tendsto ?_ hlim
  have hfreq : ∃ᶠ k in atTop, k ∈ J := Nat.frequently_atTop_iff_infinite.2 hJ
  have hev : ∀ᶠ k : ℕ in atTop, y ≤ 3 * ((k : ℝ) + 1) := by
    filter_upwards [eventually_ge_atTop ⌈y⌉₊] with k hk
    have : y ≤ k := (Nat.le_ceil y).trans (by exact_mod_cast hk)
    linarith
  refine (hfreq.and_eventually hev).mono fun k ⟨hk, hyk⟩ ↦ hJF k hk ?_
  exact mem_segA.2 ⟨rfl, hy, hyk, rfl⟩

/-- The cage is connected: in a cover of the cage by two closed sets disjoint on it, each piece lies
in one of them, one of them contains infinitely many pieces and hence every segment `B`, and so
every piece. -/
theorem isPreconnected_cage : IsPreconnected cage := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro u v hu hv hcov hdisj
  have hpiece : ∀ m, piece m ⊆ u ∨ piece m ⊆ v := fun m ↦
    isPreconnected_iff_subset_of_disjoint_closed.1
      (isPathConnected_piece m).isConnected.isPreconnected u v hu hv
      ((subset_iUnion piece m).trans hcov)
      (eq_empty_of_subset_empty fun p ⟨hp, huv⟩ ↦
        hdisj ▸ (⟨mem_iUnion.2 ⟨m, hp⟩, huv⟩ : p ∈ cage ∩ (u ∩ v)))
  -- if infinitely many pieces lie in a closed set `w`, so does every piece
  have key : ∀ w w' : Set (ℝ × ℝ × ℝ), IsClosed w → (∀ m, piece m ⊆ w ∨ piece m ⊆ w') →
      cage ∩ (w ∩ w') = ∅ → {m | piece m ⊆ w}.Infinite → cage ⊆ w := by
    intro w w' hw hcases hdisj' hinf
    refine iUnion_subset fun n ↦ ?_
    rcases hcases n with h | h
    · exact h
    · exfalso
      have hB := segB_subset_of_frequently hw hinf
        (fun m hm ↦ (subset_union_left.trans subset_union_left).trans hm) n
      have hb := (mem_segB_inter_arcC n).1
      have : ((0, 2 * ((n : ℝ) + 1), 0) : ℝ × ℝ × ℝ) ∈ cage ∩ (w ∩ w') :=
        ⟨mem_iUnion.2 ⟨n, Or.inl (Or.inr hb)⟩, hB hb, h (Or.inl (Or.inr hb))⟩
      rw [hdisj'] at this
      exact this
  have hunion : {m | piece m ⊆ u} ∪ {m | piece m ⊆ v} = univ :=
    eq_univ_of_forall fun m ↦ hpiece m
  rcases infinite_union.1 (hunion ▸ infinite_univ : ({m | piece m ⊆ u} ∪
    {m | piece m ⊆ v}).Infinite) with h | h
  · exact Or.inl (key u v hu hpiece hdisj h)
  · refine Or.inr (key v u hv (fun m ↦ (hpiece m).symm) ?_ h)
    rw [inter_comm v u]; exact hdisj

/-- The cage is σ-compact: a countable union of compact pieces. -/
theorem isSigmaCompact_cage : IsSigmaCompact cage :=
  isSigmaCompact_iUnion_of_isCompact _ isCompact_piece

/-- The parameters `0` and `1 / (m + 1)`. -/
noncomputable def params : Set ℝ := insert 0 (range fun m : ℕ ↦ 1 / ((m : ℝ) + 1))

theorem isCompact_params : IsCompact params :=
  tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range

theorem countable_params : params.Countable := (countable_range _).insert 0

/-- The closure of the segments `A`: the points `(s, y, 0)` with `s ∈ params`, `y ≥ 0` and
`y s ≤ 3`. -/
def closedA : Set (ℝ × ℝ × ℝ) :=
  {p | p.1 ∈ params ∧ 0 ≤ p.2.1 ∧ p.2.1 * p.1 ≤ 3 ∧ p.2.2 = 0}

/-- The union of the arcs. -/
def closedC : Set (ℝ × ℝ × ℝ) :=
  {p | ∃ s ∈ params, (p, s) ∈ {q : (ℝ × ℝ × ℝ) × ℝ | q.1.2.1 * q.2 = 2 ∧ 0 ≤ q.1.1 ∧
    q.1.1 ≤ q.2 ∧ q.1.2.2 = q.1.1 * (q.2 - q.1.1)}}

/-- The union of the segments `B`. -/
def closedB : Set (ℝ × ℝ × ℝ) :=
  {p | ∃ s ∈ params, (p, s) ∈ {q : (ℝ × ℝ × ℝ) × ℝ | q.1.1 = 0 ∧ q.1.2.2 = 0 ∧
    |q.1.2.1 * q.2 - 2| ≤ q.2 / 2}}

theorem isClosed_closedA : IsClosed closedA :=
  (isCompact_params.isClosed.preimage continuous_fst).inter
    ((isClosed_le continuous_const (continuous_fst.comp continuous_snd)).inter
      ((isClosed_le ((continuous_fst.comp continuous_snd).mul continuous_fst)
        continuous_const).inter
        (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const)))

theorem isClosed_closedC : IsClosed closedC := by
  refine isClosed_setOf_exists_mem isCompact_params ?_
  have h1 : Continuous fun q : (ℝ × ℝ × ℝ) × ℝ ↦ q.1.1 := by fun_prop
  have h2 : Continuous fun q : (ℝ × ℝ × ℝ) × ℝ ↦ q.1.2.1 := by fun_prop
  have h3 : Continuous fun q : (ℝ × ℝ × ℝ) × ℝ ↦ q.1.2.2 := by fun_prop
  have hs : Continuous fun q : (ℝ × ℝ × ℝ) × ℝ ↦ q.2 := by fun_prop
  exact (isClosed_eq (h2.mul hs) continuous_const).inter ((isClosed_le continuous_const h1).inter
    ((isClosed_le h1 hs).inter (isClosed_eq h3 (h1.mul (hs.sub h1)))))

theorem isClosed_closedB : IsClosed closedB := by
  refine isClosed_setOf_exists_mem isCompact_params ?_
  have h1 : Continuous fun q : (ℝ × ℝ × ℝ) × ℝ ↦ q.1.1 := by fun_prop
  have h2 : Continuous fun q : (ℝ × ℝ × ℝ) × ℝ ↦ q.1.2.1 := by fun_prop
  have h3 : Continuous fun q : (ℝ × ℝ × ℝ) × ℝ ↦ q.1.2.2 := by fun_prop
  have hs : Continuous fun q : (ℝ × ℝ × ℝ) × ℝ ↦ q.2 := by fun_prop
  exact (isClosed_eq h1 continuous_const).inter ((isClosed_eq h3 continuous_const).inter
    (isClosed_le ((h2.mul hs).sub continuous_const).abs (hs.div_const 2)))

/-- Membership in `closedB` for the parameter `1 / (m + 1)`. -/
theorem abs_mul_sub_le_iff (m : ℕ) (y : ℝ) :
    |y * (1 / ((m : ℝ) + 1)) - 2| ≤ 1 / ((m : ℝ) + 1) / 2 ↔
      2 * ((m : ℝ) + 1) - 1 / 2 ≤ y ∧ y ≤ 2 * ((m : ℝ) + 1) + 1 / 2 := by
  have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have h : y * (1 / ((m : ℝ) + 1)) - 2 = (y - 2 * ((m : ℝ) + 1)) / ((m : ℝ) + 1) := by
    field_simp
  have e : 1 / ((m : ℝ) + 1) * ((m : ℝ) + 1) = 1 := by field_simp
  have key : |y - 2 * ((m : ℝ) + 1)| * 2 ≤ 1 ↔ |y - 2 * ((m : ℝ) + 1)| ≤ 1 / 2 := by
    constructor <;> intro h <;> linarith
  rw [h, abs_div, abs_of_pos hm, div_le_div_iff₀ hm (by positivity), e, key, abs_le]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith, by linarith⟩

/-- The cage is the intersection of a closed set with a `Gδ` set. -/
theorem cage_eq : cage = (closedA ∪ closedC) ∩ ({p | p.1 ≠ 0} ∪ {p | p.2.2 ≠ 0} ∪ closedB) := by
  ext ⟨x, y, z⟩
  simp only [cage, piece, mem_iUnion, mem_union, mem_inter_iff, closedA, closedB, closedC,
    params, mem_ofPred_eq, mem_insert_iff, mem_range, exists_eq_or_imp, exists_exists_eq_and]
  constructor
  · rintro ⟨m, (hA | hB) | hC⟩
    · obtain ⟨h1, h2, h3, h4⟩ := mem_segA.1 hA
      simp only at h1 h2 h3 h4
      subst h1 h4
      refine ⟨Or.inl ⟨Or.inr ⟨m, rfl⟩, h2, ?_, rfl⟩, Or.inl (Or.inl (by positivity))⟩
      rw [mul_one_div, div_le_iff₀ (by positivity)]; linarith
    · obtain ⟨h1, h2, h3, h4⟩ := mem_segB.1 hB
      simp only at h1 h2 h3 h4
      subst h1 h4
      refine ⟨Or.inl ⟨Or.inl rfl, by linarith [m.cast_nonneg' (α := ℝ)], by simp, rfl⟩,
        Or.inr (Or.inr ⟨m, rfl, rfl, (abs_mul_sub_le_iff m y).2 ⟨h2, h3⟩⟩)⟩
    · obtain ⟨h1, h2, h3, h4⟩ := mem_arcC.1 hC
      simp only at h1 h2 h3 h4
      subst h3 h4
      refine ⟨Or.inr (Or.inr ⟨m, by field_simp, h1, h2, rfl⟩), ?_⟩
      rcases h1.lt_or_eq with h | h
      · exact Or.inl (Or.inl h.ne')
      · subst h
        exact Or.inr (Or.inr ⟨m, rfl, by ring,
          (abs_mul_sub_le_iff m _).2 ⟨by linarith, by linarith⟩⟩)
  · rintro ⟨(⟨hx | ⟨m, hx⟩, hy, hyx, hz⟩ | hC), hG⟩
    · subst hx hz
      rcases hG with (h | h) | hB
      · exact absurd rfl h
      · exact absurd rfl h
      · rcases hB with ⟨-, -, h⟩ | ⟨m, -, -, h⟩
        · norm_num at h
        · exact ⟨m, Or.inl (Or.inr (mem_segB.2 ⟨rfl, ((abs_mul_sub_le_iff m y).1 h).1,
            ((abs_mul_sub_le_iff m y).1 h).2, rfl⟩))⟩
    · subst hx hz
      refine ⟨m, Or.inl (Or.inl (mem_segA.2 ⟨rfl, hy, ?_, rfl⟩))⟩
      rwa [mul_one_div, div_le_iff₀ (by positivity)] at hyx
    · rcases hC with ⟨h, -⟩ | ⟨m, h1, h2, h3, h4⟩
      · norm_num at h
      · refine ⟨m, Or.inr (mem_arcC.2 ⟨h2, h3, ?_, h4⟩)⟩
        field_simp at h1; linarith

/-- The infinite cage is a `Gδ` subset of `ℝ³`. -/
theorem isGδ_cage : IsGδ cage := by
  rw [cage_eq]
  exact (isClosed_closedA.union isClosed_closedC).isGδ.inter
    (((isOpen_ne_fun continuous_fst continuous_const).isGδ.union
      (isOpen_ne_fun (continuous_snd.comp continuous_snd) continuous_const).isGδ).union
      isClosed_closedB.isGδ)

end InfiniteCage

open InfiniteCage

/-- The infinite cage: the subspace `InfiniteCage.cage` of `ℝ³`. -/
abbrev InfiniteCage : Type := InfiniteCage.cage

namespace InfiniteCage

/-- A point of the segment `A_1`. -/
noncomputable def pointA (y : ℝ) (hy0 : 0 ≤ y) (hy : y ≤ 3) : InfiniteCage :=
  ⟨(1, y, 0), mem_iUnion.2 ⟨0, Or.inl (Or.inl (mem_segA.2 ⟨by simp, hy0, by simpa using hy, rfl⟩))⟩⟩

/-- The space is nonempty. -/
instance : Nonempty InfiniteCage := ⟨pointA 0 le_rfl (by norm_num)⟩

/-- The infinite cage is completely metrizable: a `Gδ` subset of `ℝ³`. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace InfiniteCage :=
  isGδ_cage.isCompletelyMetrizableSpace

/-- The infinite cage is σ-compact: a countable union of compact pieces. -/
theorem sigmaCompactSpace : SigmaCompactSpace InfiniteCage :=
  isSigmaCompact_iff_sigmaCompactSpace.1 isSigmaCompact_cage

/-- The infinite cage is connected. -/
theorem preconnectedSpace : PreconnectedSpace InfiniteCage :=
  Subtype.preconnectedSpace isPreconnected_cage

/-- A path in the cage stays in one piece (Sierpiński's theorem: its image is a continuum covered
by the countably many pairwise disjoint closed pieces). -/
theorem eq_of_joined {m n : ℕ} {p q : InfiniteCage} (hp : (p : ℝ × ℝ × ℝ) ∈ piece m)
    (hq : (q : ℝ × ℝ × ℝ) ∈ piece n) (h : Joined p q) : m = n := by
  obtain ⟨γ⟩ := h
  set C : Set (ℝ × ℝ × ℝ) := range fun t ↦ (γ t : ℝ × ℝ × ℝ)
  have hcont : Continuous fun t ↦ (γ t : ℝ × ℝ × ℝ) := continuous_subtypeVal.comp γ.continuous
  have hsub := (isPreconnected_range hcont).subsingleton_setOf_inter_nonempty isClosed_piece
    pairwise_disjoint_piece (isCompact_range hcont)
    (by rintro _ ⟨t, rfl⟩; exact mem_iUnion.1 (γ t).property |>.choose_spec |> mem_iUnion_of_mem _)
  exact hsub ⟨_, ⟨0, by simp⟩, hp⟩ ⟨_, ⟨1, by simp⟩, hq⟩

/-- The infinite cage is not path connected: no path joins the first piece to the second. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace InfiniteCage := by
  intro h
  have hq : ((1 / 2, 0, 0) : ℝ × ℝ × ℝ) ∈ piece 1 :=
    Or.inl (Or.inl (mem_segA.2 ⟨by norm_num, le_rfl, by norm_num, rfl⟩))
  have hp : ((1, 0, 0) : ℝ × ℝ × ℝ) ∈ piece 0 :=
    Or.inl (Or.inl (mem_segA.2 ⟨by norm_num, le_rfl, by norm_num, rfl⟩))
  exact absurd (eq_of_joined (p := ⟨_, mem_iUnion.2 ⟨0, hp⟩⟩) (q := ⟨_, mem_iUnion.2 ⟨1, hq⟩⟩)
    hp hq (h.joined _ _)) (by norm_num)

/-- Below the plane `y = 2`, which contains the first arc, the first coordinates of points of the
cage are `0` or `1 / (m + 1)`. -/
theorem fst_mem_params {p : ℝ × ℝ × ℝ} (hp : p ∈ cage) (h2 : p.2.1 < 2) :
    p.1 ∈ params := by
  obtain ⟨m, (hA | hB) | hC⟩ := mem_iUnion.1 hp
  · exact (mem_segA.1 hA).1 ▸ mem_insert_of_mem _ (mem_range_self m)
  · exact (mem_segB.1 hB).1 ▸ mem_insert _ _
  · have := (mem_arcC.1 hC).2.2.1
    linarith [m.cast_nonneg' (α := ℝ)]

/-- The infinite cage is not locally connected, at `(0, 15 / 8, 0)`: in the slab `7 / 4 < y < 2` a
connected set has constant first coordinate, but the points `(1 / (k + 1), 15 / 8, 0)` of the
segments `A` converge to that point. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace InfiniteCage := by
  intro h
  have hb : ((0, 15 / 8, 0) : ℝ × ℝ × ℝ) ∈ cage :=
    mem_iUnion.2 ⟨0, Or.inl (Or.inr (mem_segB.2 ⟨rfl, by norm_num, by norm_num, rfl⟩))⟩
  set b : InfiniteCage := ⟨_, hb⟩
  have hy : Continuous fun p : InfiniteCage ↦ (p : ℝ × ℝ × ℝ).2.1 := by fun_prop
  have hU : {p : InfiniteCage | 7 / 4 < (p : ℝ × ℝ × ℝ).2.1 ∧ (p : ℝ × ℝ × ℝ).2.1 < 2} ∈ 𝓝 b :=
    ((isOpen_lt continuous_const hy).inter (isOpen_lt hy continuous_const)).mem_nhds
      (by norm_num [b])
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 h b _ hU
  have hpt : ∀ k : ℕ, ((1 / ((k : ℝ) + 1), 15 / 8, 0) : ℝ × ℝ × ℝ) ∈ cage := fun k ↦
    mem_iUnion.2 ⟨k, Or.inl (Or.inl (mem_segA.2 ⟨rfl, by norm_num, by
      linarith [k.cast_nonneg' (α := ℝ)], rfl⟩))⟩
  have hq : Tendsto (fun k : ℕ ↦ (⟨_, hpt k⟩ : InfiniteCage)) atTop (𝓝 b) :=
    tendsto_subtype_rng.2 (tendsto_one_div_add_atTop_nhds_zero_nat.prodMk_nhds tendsto_const_nhds)
  obtain ⟨k, hk⟩ := (hq.eventually hV).exists
  have hx : Continuous fun p : InfiniteCage ↦ (p : ℝ × ℝ × ℝ).1 := by fun_prop
  have := countable_params.isTotallyDisconnected _
    (by rintro _ ⟨p, hp, rfl⟩; exact fst_mem_params p.property (hVU hp).2)
    (hVc.image _ hx.continuousOn) (mem_image_of_mem _ hk) (mem_image_of_mem _ (mem_of_mem_nhds hV))
  simp only [b] at this
  exact (by positivity : (1 : ℝ) / ((k : ℝ) + 1) ≠ 0) this

/-- The point `(0, 5 / 2, 0)` of the cage, the upper end of `B_1`. -/
noncomputable def corner : InfiniteCage :=
  ⟨(0, 5 / 2, 0), mem_iUnion.2 ⟨0, Or.inl (Or.inr (mem_segB.2 ⟨rfl, by norm_num, by norm_num,
    rfl⟩))⟩⟩

/-- No point `(0, y, 0)` with `5 / 2 < y < 3` lies in the cage. -/
theorem not_mem_cage {y : ℝ} (h1 : 5 / 2 < y) (h2 : y < 3) : ((0, y, 0) : ℝ × ℝ × ℝ) ∉ cage := by
  intro hp
  obtain ⟨m, (hA | hB) | hC⟩ := mem_iUnion.1 hp
  · have := (mem_segA.1 hA).1
    simp only at this
    exact absurd this.symm (by positivity)
  · obtain ⟨-, h3, h4, -⟩ := mem_segB.1 hB
    simp only at h3 h4
    rcases Nat.eq_zero_or_pos m with rfl | hm
    · norm_num at h4; linarith
    · have : (1 : ℝ) ≤ m := by exact_mod_cast hm
      linarith
  · obtain ⟨-, -, h3, -⟩ := mem_arcC.1 hC
    simp only at h3
    rcases Nat.eq_zero_or_pos m with rfl | hm
    · norm_num at h3; linarith
    · have : (1 : ℝ) ≤ m := by exact_mod_cast hm
      linarith

/-- The point `(0, 5 / 2, 0)` has no compact neighbourhood: such a neighbourhood would contain
the points `(1 / (k + 1), 5 / 2 + δ, 0)` of the segments `A` for some small `δ > 0` and all large
`k`, and, being closed in `ℝ³`, also their limit `(0, 5 / 2 + δ, 0)`, which is not in the cage. -/
theorem not_isCompact_of_mem_nhds_corner {K : Set InfiniteCage} (hKn : K ∈ 𝓝 corner) :
    ¬IsCompact K := by
  intro hK
  obtain ⟨u, hu, huK⟩ := (mem_nhds_subtype _ _ _).1 hKn
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  set δ : ℝ := min (ε / 2) (1 / 4) with hδ
  have hδ0 : 0 < δ := lt_min (half_pos hε) (by norm_num)
  have hδε : δ < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hδ4 : δ ≤ 1 / 4 := min_le_right _ _
  have hpt : ∀ k : ℕ, ((1 / ((k : ℝ) + 1), 5 / 2 + δ, 0) : ℝ × ℝ × ℝ) ∈ cage := fun k ↦
    mem_iUnion.2 ⟨k, Or.inl (Or.inl (mem_segA.2 ⟨rfl, by linarith, by
      linarith [k.cast_nonneg' (α := ℝ)], rfl⟩))⟩
  have hlim : Tendsto (fun k : ℕ ↦ ((1 / ((k : ℝ) + 1), 5 / 2 + δ, 0) : ℝ × ℝ × ℝ)) atTop
      (𝓝 (0, 5 / 2 + δ, 0)) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.prodMk_nhds tendsto_const_nhds
  have hball' : ball ((0, 5 / 2, 0) : ℝ × ℝ × ℝ) ε ∈ 𝓝 ((0, 5 / 2 + δ, 0) : ℝ × ℝ × ℝ) := by
    refine isOpen_ball.mem_nhds ?_
    simp only [mem_ball, Prod.dist_eq, Real.dist_eq, sub_self, abs_zero]
    rw [show 5 / 2 + δ - 5 / 2 = δ by ring, abs_of_pos hδ0]
    simp [hδε, hε]
  have hK' : IsClosed (((↑) : InfiniteCage → ℝ × ℝ × ℝ) '' K) :=
    (hK.image continuous_subtypeVal).isClosed
  obtain ⟨p, -, hp⟩ := hK'.mem_of_tendsto hlim ((hlim.eventually hball').mono fun k hk ↦
    ⟨⟨_, hpt k⟩, huK (hball hk), rfl⟩)
  have := p.property
  rw [hp] at this
  exact not_mem_cage (by linarith) (by linarith) this

/-- The infinite cage is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace InfiniteCage := fun h ↦
  let ⟨_, hK, hKn⟩ := h.exists_compact_mem_nhds corner
  not_isCompact_of_mem_nhds_corner hKn hK

/-- The infinite cage is not totally path disconnected: the segment `A_1` joins `(1, 0, 0)` to
`(1, 1, 0)`. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace InfiniteCage := by
  intro h
  have h0 : ((1, 0, 0) : ℝ × ℝ × ℝ) ∈ segA 0 := mem_segA.2 ⟨by norm_num, le_rfl, by norm_num, rfl⟩
  have h1 : ((1, 1, 0) : ℝ × ℝ × ℝ) ∈ segA 0 := mem_segA.2 ⟨by norm_num, by norm_num, by norm_num,
    rfl⟩
  have hj := (((isPathConnected_segA 0).joinedIn _ h0 _ h1).mono fun p hp ↦
    show p ∈ cage from mem_iUnion.2 ⟨0, Or.inl (Or.inl hp)⟩).joined_subtype
  have := congrArg (fun p : InfiniteCage ↦ (p : ℝ × ℝ × ℝ).2.1) (h.eq_of_joined _ _ hj)
  norm_num at this

end InfiniteCage

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Spaces.IrregularLattice
section _Consolidated_017

/-!
# The irregular lattice topology

In this file we define `TopologyByExample.IrregularLattice`, a countable space of lattice points
that is totally separated but neither regular nor semiregular. Its points are a *corner*
`corner`, standing for the lattice point `(0, 0)`, points `base i` (`i : ℕ`), standing for the
points `(i + 1, 0)` of the horizontal axis, and isolated points `iso i k`, standing for the points
`(i + 1, k + 1)`.

* A basic neighbourhood of `base i` is `base i` together with the points `iso i k`, `M ≤ k`: the
  points above `base i` in its column, from some height on.
* A basic neighbourhood of `corner` is `corner` together with the points `iso i k` with `N ≤ i` and
  `N ≤ k`: a quadrant of the isolated points.

The quadrant `cornerNhd N` is open, but its closure contains every point `base i` with `N ≤ i`,
together with a neighbourhood of it; so the closure of a neighbourhood of `corner` never lies in
`cornerNhd 0`, and no regular open neighbourhood of `corner` does either. Every other point has a
base of clopen neighbourhoods.

## Main definitions

* `TopologyByExample.IrregularLattice`: the space.
* `TopologyByExample.IrregularLattice.cornerNhd`, `TopologyByExample.IrregularLattice.baseNhd`:
  the basic neighbourhoods of `corner` and of the points `base i`.

## Main statements

* `TopologyByExample.IrregularLattice.hasBasis_nhds_corner`,
  `TopologyByExample.IrregularLattice.hasBasis_nhds_base`,
  `TopologyByExample.IrregularLattice.nhds_iso`: neighbourhoods.
* Instances: `Countable`, `FirstCountableTopology`, `SecondCountableTopology`,
  `TotallySeparatedSpace`, `ScatteredSpace`.
* `TopologyByExample.IrregularLattice.base_mem_interior_closure`: the interior of the closure of a
  neighbourhood of `corner` contains the points `base i` for all large `i`.
* `TopologyByExample.IrregularLattice.not_semiregularSpace`: the space is not semiregular.
* `TopologyByExample.IrregularLattice.not_pseudocompactSpace`: the space is not pseudocompact.

## Tags

irregular lattice topology, semiregular, totally separated, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The points of the irregular lattice topology: the corner `(0, 0)`, the points `base i` of the
horizontal axis (standing for `(i + 1, 0)`), and the isolated points `iso i k` (standing for
`(i + 1, k + 1)`). -/
inductive IrregularLattice : Type
  /-- The corner `(0, 0)`. -/
  | corner
  /-- The point `(i + 1, 0)` of the horizontal axis. -/
  | base (i : ℕ)
  /-- The isolated point `(i + 1, k + 1)`. -/
  | iso (i k : ℕ)
  deriving DecidableEq

namespace IrregularLattice

/-- An encoding of the points, used to show that there are countably many. -/
def encode : IrregularLattice → Unit ⊕ ℕ ⊕ (ℕ × ℕ)
  | corner => .inl ()
  | base i => .inr (.inl i)
  | iso i k => .inr (.inr (i, k))

/-- The encoding of the points is injective. -/
theorem encode_injective : Function.Injective encode := by
  rintro (_ | _ | _) (_ | _ | _) h <;> simp_all [encode]

/-- The space is countable. -/
instance : Countable IrregularLattice := encode_injective.countable

/-- A set is open if, whenever it contains `corner`, it contains `iso i k` for all `i, k ≥ N` for
some `N`, and whenever it contains `base i`, it contains `iso i k` for all large `k`. -/
instance : TopologicalSpace IrregularLattice where
  IsOpen U := (corner ∈ U → ∀ᶠ N in atTop, ∀ i k, N ≤ i → N ≤ k → iso i k ∈ U) ∧
    ∀ i, base i ∈ U → ∀ᶠ M in atTop, ∀ k, M ≤ k → iso i k ∈ U
  isOpen_univ := by simp
  isOpen_inter s t hs ht :=
    ⟨fun h ↦ ((hs.1 h.1).and (ht.1 h.2)).mono fun _ h i k hi hk ↦ ⟨h.1 i k hi hk, h.2 i k hi hk⟩,
      fun i h ↦ ((hs.2 i h.1).and (ht.2 i h.2)).mono fun _ h k hk ↦ ⟨h.1 k hk, h.2 k hk⟩⟩
  isOpen_sUnion S hS :=
    ⟨fun ⟨t, ht, h⟩ ↦ ((hS t ht).1 h).mono fun _ h i k hi hk ↦ ⟨t, ht, h i k hi hk⟩,
      fun i ⟨t, ht, h⟩ ↦ ((hS t ht).2 i h).mono fun _ h k hk ↦ ⟨t, ht, h k hk⟩⟩

/-- The open sets of the space, by definition. -/
theorem isOpen_iff {U : Set IrregularLattice} :
    IsOpen U ↔ (corner ∈ U → ∀ᶠ N in atTop, ∀ i k, N ≤ i → N ≤ k → iso i k ∈ U) ∧
      ∀ i, base i ∈ U → ∀ᶠ M in atTop, ∀ k, M ≤ k → iso i k ∈ U :=
  Iff.rfl

/-! ### Basic neighbourhoods -/

/-- The basic neighbourhood of `corner`: the corner together with the points `iso i k` with
`N ≤ i` and `N ≤ k`. -/
def cornerNhd (N : ℕ) : Set IrregularLattice :=
  {x | match x with
    | corner => True
    | base _ => False
    | iso i k => N ≤ i ∧ N ≤ k}

/-- The basic neighbourhood of `base i`: the point together with the points `iso i k` with
`M ≤ k`. -/
def baseNhd (i M : ℕ) : Set IrregularLattice :=
  {x | match x with
    | corner => False
    | base j => j = i
    | iso j k => j = i ∧ M ≤ k}

/-- `corner` lies in each of its basic neighbourhoods. -/
@[simp] theorem corner_mem_cornerNhd {N : ℕ} : corner ∈ cornerNhd N := trivial

/-- `cornerNhd N` contains no point `base j`. -/
@[simp] theorem base_notMem_cornerNhd {N j : ℕ} : base j ∉ cornerNhd N := id

/-- The isolated points of `cornerNhd N`. -/
@[simp] theorem iso_mem_cornerNhd {N i k : ℕ} : iso i k ∈ cornerNhd N ↔ N ≤ i ∧ N ≤ k := Iff.rfl

/-- `baseNhd i M` does not contain `corner`. -/
@[simp] theorem corner_notMem_baseNhd {i M : ℕ} : corner ∉ baseNhd i M := id

/-- The only point `base j` in `baseNhd i M` is `base i`. -/
@[simp] theorem base_mem_baseNhd {i M j : ℕ} : base j ∈ baseNhd i M ↔ j = i := Iff.rfl

/-- The isolated points of `baseNhd i M`. -/
@[simp] theorem iso_mem_baseNhd {i M j k : ℕ} : iso j k ∈ baseNhd i M ↔ j = i ∧ M ≤ k := Iff.rfl

/-- The basic neighbourhoods of `corner` are open. -/
theorem isOpen_cornerNhd (N : ℕ) : IsOpen (cornerNhd N) :=
  ⟨fun _ ↦ (eventually_ge_atTop N).mono fun _ h _ _ hi hk ↦ ⟨h.trans hi, h.trans hk⟩,
    fun _ h ↦ absurd h base_notMem_cornerNhd⟩

/-- The basic neighbourhoods of the points `base i` are open. -/
theorem isOpen_baseNhd (i M : ℕ) : IsOpen (baseNhd i M) := by
  refine ⟨fun h ↦ absurd h corner_notMem_baseNhd, fun j hj ↦ ?_⟩
  rw [base_mem_baseNhd] at hj
  exact (eventually_ge_atTop M).mono fun _ h k hk ↦ ⟨hj, h.trans hk⟩

/-- The sets `cornerNhd N` form a base of neighbourhoods of `corner`. -/
theorem hasBasis_nhds_corner : (𝓝 corner).HasBasis (fun _ ↦ True) cornerNhd := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨N, _, hN⟩ ↦
    mem_of_superset ((isOpen_cornerNhd N).mem_nhds (by simp)) hN⟩⟩
  obtain ⟨V, hVt, hV, hcV⟩ := mem_nhds_iff.1 ht
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hV.1 hcV)
  refine ⟨N, trivial, fun x hx ↦ hVt ?_⟩
  rcases x with _ | j | ⟨i, k⟩
  · exact hcV
  · exact absurd hx base_notMem_cornerNhd
  · exact hN N le_rfl i k hx.1 hx.2

/-- The sets `baseNhd i M` form a base of neighbourhoods of `base i`. -/
theorem hasBasis_nhds_base (i : ℕ) : (𝓝 (base i)).HasBasis (fun _ ↦ True) (baseNhd i) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨M, _, hM⟩ ↦
    mem_of_superset ((isOpen_baseNhd i M).mem_nhds (by simp)) hM⟩⟩
  obtain ⟨V, hVt, hV, hiV⟩ := mem_nhds_iff.1 ht
  obtain ⟨M, hM⟩ := eventually_atTop.1 (hV.2 i hiV)
  refine ⟨M, trivial, fun x hx ↦ hVt ?_⟩
  rcases x with _ | j | ⟨j, k⟩
  · exact absurd hx corner_notMem_baseNhd
  · rw [base_mem_baseNhd] at hx
    exact hx ▸ hiV
  · obtain ⟨rfl, hk⟩ := iso_mem_baseNhd.1 hx
    exact hM M le_rfl k hk

/-- The points `iso i k` are isolated. -/
theorem isOpen_singleton_iso (i k : ℕ) : IsOpen ({iso i k} : Set IrregularLattice) :=
  ⟨fun h ↦ by simp at h, fun _ h ↦ by simp at h⟩

/-- The neighbourhood filter of an isolated point. -/
theorem nhds_iso (i k : ℕ) : 𝓝 (iso i k) = pure (iso i k) :=
  (isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_singleton_iso i k)

/-- A point of the closure of a set that is isolated lies in the set. -/
theorem iso_mem_of_mem_closure {s : Set IrregularLattice} {i k : ℕ}
    (h : iso i k ∈ closure s) : iso i k ∈ s := by
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.1 h _ (isOpen_singleton_iso i k) rfl
  exact hx

/-! ### Countability -/

/-- The space is first countable: each point has a neighbourhood base indexed by `ℕ`. -/
instance : FirstCountableTopology IrregularLattice where
  nhds_generated_countable
    | corner => hasBasis_nhds_corner.isCountablyGenerated
    | base i => (hasBasis_nhds_base i).isCountablyGenerated
    | iso i k => by rw [nhds_iso]; infer_instance

/-- The space is second countable: it is countable and first countable. -/
instance : SecondCountableTopology IrregularLattice := inferInstance

/-! ### Clopen sets and total separatedness -/

/-- The singletons of isolated points are closed. -/
theorem isClosed_singleton_iso (i k : ℕ) : IsClosed ({iso i k} : Set IrregularLattice) := by
  refine ⟨fun _ ↦ (eventually_gt_atTop i).mono fun N hN i' k' hi' _ ↦ ?_,
    fun j _ ↦ (eventually_gt_atTop k).mono fun M hM k' hk' ↦ ?_⟩
  · simp only [mem_compl_iff, mem_singleton_iff, iso.injEq, not_and]
    omega
  · simp only [mem_compl_iff, mem_singleton_iff, iso.injEq, not_and]
    omega

/-- The basic neighbourhoods of the points `base i` are closed. -/
theorem isClosed_baseNhd (i M : ℕ) : IsClosed (baseNhd i M) := by
  refine ⟨fun _ ↦ (eventually_gt_atTop i).mono fun N hN i' k hi' _ h ↦ ?_,
    fun j hj ↦ .of_forall fun _ k _ h ↦ hj ?_⟩
  · exact (hN.trans_le hi').ne' (iso_mem_baseNhd.1 h).1
  · rw [base_mem_baseNhd]
    exact (iso_mem_baseNhd.1 h).1

/-- **The irregular lattice is totally separated.** Of two distinct points, one is not `corner`,
and it has a clopen neighbourhood not containing the other: its own singleton if it is isolated,
and a basic neighbourhood `baseNhd i M` if it is `base i`. -/
instance : TotallySeparatedSpace IrregularLattice := by
  have key : ∀ x y : IrregularLattice, x ≠ y → x ≠ corner →
      ∃ U : Set IrregularLattice, IsClopen U ∧ x ∈ U ∧ y ∈ Uᶜ := by
    intro x y hxy hx
    rcases x with _ | i | ⟨i, k⟩
    · exact absurd rfl hx
    · refine ⟨baseNhd i (match y with | iso _ k => k + 1 | _ => 0),
        ⟨isClosed_baseNhd _ _, isOpen_baseNhd _ _⟩, by simp, ?_⟩
      rcases y with _ | j | ⟨j, k⟩
      · simp
      · simpa [eq_comm] using hxy
      · simp
    · exact ⟨{iso i k}, ⟨isClosed_singleton_iso i k, isOpen_singleton_iso i k⟩, rfl,
        fun h ↦ hxy (mem_singleton_iff.1 h).symm⟩
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  by_cases hx : x = corner
  · obtain ⟨U, hU, hyU, hxU⟩ := key y x (Ne.symm hxy) fun h ↦ hxy (hx.trans h.symm)
    exact ⟨Uᶜ, hU.compl, hxU, by simpa using hyU⟩
  · exact key x y hxy hx

/-! ### Scatteredness -/

/-- **The irregular lattice is scattered**: a nonempty set contains an isolated point, or a point
`base i`, isolated in it by `baseNhd i 0`, or else it is `{corner}`. -/
instance instScatteredSpace : ScatteredSpace IrregularLattice := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hiso : ∃ i k, iso i k ∈ s
  · obtain ⟨i, k, h⟩ := hiso
    exact ⟨_, h, _, (isOpen_singleton_iso i k).mem_nhds rfl, inter_subset_left⟩
  push Not at hiso
  by_cases hbase : ∃ i, base i ∈ s
  · obtain ⟨i, h⟩ := hbase
    refine ⟨_, h, _, (hasBasis_nhds_base i).mem_of_mem (i := 0) trivial, ?_⟩
    rintro (_ | j | ⟨j, k⟩) ⟨hy, hy'⟩
    · exact absurd hy corner_notMem_baseNhd
    · simp_all
    · exact absurd hy' (hiso j k)
  push Not at hbase
  obtain ⟨x, hx⟩ := hs
  rcases x with _ | i | ⟨i, k⟩
  · refine ⟨_, hx, _, hasBasis_nhds_corner.mem_of_mem (i := 0) trivial, ?_⟩
    rintro (_ | j | ⟨j, k⟩) ⟨hy, hy'⟩
    · rfl
    · exact absurd hy' (hbase j)
    · exact absurd hy' (hiso j k)
  · exact absurd hx (hbase i)
  · exact absurd hx (hiso i k)

/-! ### Failure of semiregularity -/

/-- If a set contains the basic neighbourhood `cornerNhd N`, the interior of its closure contains
`base i` for every `i ≥ N`: its closure contains `baseNhd i N`. -/
theorem base_mem_interior_closure {s : Set IrregularLattice} {N i : ℕ} (hs : cornerNhd N ⊆ s)
    (hi : N ≤ i) : base i ∈ interior (closure s) := by
  refine interior_maximal (t := baseNhd i N) (fun x hx ↦ ?_) (isOpen_baseNhd i N)
    (base_mem_baseNhd.2 rfl)
  rcases x with _ | j | ⟨j, k⟩
  · exact absurd hx corner_notMem_baseNhd
  · rw [base_mem_baseNhd] at hx
    subst hx
    refine (mem_closure_iff_nhds_basis' (hasBasis_nhds_base j)).2 fun M _ ↦
      ⟨iso j (max M N), iso_mem_baseNhd.2 ⟨rfl, le_max_left _ _⟩,
        hs (iso_mem_cornerNhd.2 ⟨hi, le_max_right _ _⟩)⟩
  · obtain ⟨rfl, hk⟩ := iso_mem_baseNhd.1 hx
    exact subset_closure (hs (iso_mem_cornerNhd.2 ⟨hi, hk⟩))

/-- **The irregular lattice is not semiregular**: a regular open neighbourhood of `corner` inside
`cornerNhd 0` would contain `cornerNhd N` for some `N`, and so the point `base N` of the interior
of its closure. -/
theorem not_semiregularSpace : ¬SemiregularSpace IrregularLattice := fun h ↦ by
  obtain ⟨V, hV, hcV, hV0⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (corner_mem_cornerNhd (N := 0)) (isOpen_cornerNhd 0)
  have hVo : IsOpen V := by
    rw [← show interior (closure V) = V from hV]
    exact isOpen_interior
  obtain ⟨N, -, hN⟩ := hasBasis_nhds_corner.mem_iff.1 (hVo.mem_nhds hcV)
  have := base_mem_interior_closure hN le_rfl
  rw [show interior (closure V) = V from hV] at this
  exact base_notMem_cornerNhd (hV0 this)

/-! ### Failure of pseudocompactness -/

/-- The isolated points `iso i 0` of the lowest row form a closed set: a point `base i` has the
neighbourhood `baseNhd i 1` and `corner` the neighbourhood `cornerNhd 1`, both missing the row. -/
theorem isClosed_range_iso_zero : IsClosed (range fun i ↦ iso i 0) := by
  refine ⟨fun _ ↦ (eventually_ge_atTop 1).mono fun N hN i k _ hk ⟨j, h⟩ ↦ ?_,
    fun i _ ↦ (eventually_ge_atTop 1).mono fun M hM k hk ⟨j, h⟩ ↦ ?_⟩
  · simp only [iso.injEq] at h
    omega
  · simp only [iso.injEq] at h
    omega

/-- **The irregular lattice is not pseudocompact**: the points `iso i 0` form an infinite closed
set of isolated points. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace IrregularLattice :=
  not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
    (infinite_range_of_injective fun _ _ h ↦ (iso.inj h).1) isClosed_range_iso_zero
    (by rintro _ ⟨i, rfl⟩; exact isOpen_singleton_iso i 0)

end IrregularLattice

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Spaces.IsolatedEnd
section _Consolidated_018

/-!
# The countable ordinals with an endpoint approached along isolated points

Every sequence is contained in a compact initial interval together with
the new point. Each compact subspace has bounded ordinal part, so it sees
the endpoint as an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- An endpoint with a basis of tails of isolated ordinals. -/
inductive IsolatedEnd
  | ord (a : OmegaOne)
  | top

namespace IsolatedEnd

instance : Nonempty IsolatedEnd := ⟨top⟩
instance : Nontrivial IsolatedEnd := ⟨top, ord ⊥, by simp⟩

instance : TopologicalSpace IsolatedEnd where
  IsOpen U := IsOpen (ord ⁻¹' U) ∧
    (top ∈ U → ∃ a, ∀ b > a, IsOpen ({b} : Set OmegaOne) → ord b ∈ U)
  isOpen_univ := ⟨by simp, fun _ ↦ ⟨⊥, by simp⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hu.2 h.1
    obtain ⟨b, hb⟩ := hv.2 h.2
    exact ⟨max a b, fun c hc ho ↦
      ⟨ha c ((le_max_left _ _).trans_lt hc) ho, hb c ((le_max_right _ _).trans_lt hc) ho⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨U, hu, ht⟩
      obtain ⟨a, ha⟩ := (hs U hu).2 ht
      exact ⟨a, fun b hb ho ↦ subset_sUnion_of_mem hu (ha b hb ho)⟩

private theorem inj : Function.Injective ord := fun _ _ ↦ ord.inj

private theorem embedding : IsOpenEmbedding ord := by
  have ho : IsOpenMap ord := by
    intro U hu
    refine ⟨by rwa [preimage_image_eq _ inj], ?_⟩
    simp
  exact .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) inj ho

private def hood (a : OmegaOne) :=
  insert top (ord '' {b | a < b ∧ IsOpen ({b} : Set OmegaOne)})

private theorem mem_hood {a b} :
    ord b ∈ hood a ↔ a < b ∧ IsOpen ({b} : Set OmegaOne) := by simp [hood]

private theorem open_hood (a) : IsOpen (hood a) := by
  refine ⟨?_, fun _ ↦ ⟨a, fun _ hb ho ↦ mem_hood.mpr ⟨hb, ho⟩⟩⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  exact ⟨{x}, singleton_subset_iff.mpr hx, (mem_hood.mp hx).2, rfl⟩

private theorem sep (a) : SeparatedNhds {ord a} {top} := by
  refine ⟨_, _, embedding.isOpenMap _ (OmegaOne.isOpen_Iic a), open_hood a,
    singleton_subset_iff.mpr (mem_image_of_mem ord self_mem_Iic), singleton_subset_iff.mpr
      (mem_insert _ _), disjoint_left.mpr ?_⟩
  rintro _ ⟨b, hb, rfl⟩ h
  exact (mem_hood.mp h).1.not_ge hb

instance : T2Space IsolatedEnd where
  t2 := by
    rintro (a | _) (b | _) h
    · obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation (show a ≠ b from
        fun he ↦ h (congrArg ord he))
      exact ⟨_, _, embedding.isOpenMap U hu, embedding.isOpenMap V hv, mem_image_of_mem _ ha,
        mem_image_of_mem _ hb, disjoint_image_of_injective inj hd⟩
    · obtain ⟨_, _, hu, hv, ha, hb, hd⟩ := sep a
      exact ⟨_, _, hu, hv, ha rfl, hb rfl, hd⟩
    · obtain ⟨_, _, hu, hv, ha, hb, hd⟩ := sep b
      exact ⟨_, _, hv, hu, hb rfl, ha rfl, hd.symm⟩
    · exact (h rfl).elim

private theorem bounded {S : Set IsolatedEnd} (hs : S.Countable) :
    ∃ a, S ⊆ insert top (ord '' Iic a) := by
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hs.preimage inj)
  refine ⟨a, ?_⟩
  rintro (b | _) hb
  · exact Or.inr ⟨b, ha hb, rfl⟩
  · exact Or.inl rfl

/-- Countable subsets have compact closure. -/
theorem omegaBounded (S : Set IsolatedEnd) (hs : S.Countable) : IsCompact (closure S) := by
  obtain ⟨a, ha⟩ := bounded hs
  have h := ((OmegaOne.isCompact_Iic a).image embedding.continuous).insert top
  exact h.of_isClosed_subset isClosed_closure (closure_minimal ha h.isClosed)

instance : SeqCompactSpace IsolatedEnd where
  isSeqCompact_univ := by
    intro x _
    obtain ⟨a, ha⟩ := bounded (countable_range x)
    by_cases h : ∃ᶠ n in atTop, x n ∈ ord '' Iic a
    · obtain ⟨z, _, φ, hm, ht⟩ := ((OmegaOne.isCompact_Iic a).isSeqCompact.image
        embedding.continuous.seqContinuous).subseq_of_frequently_in h
      exact ⟨z, trivial, φ, hm, ht⟩
    · refine ⟨top, trivial, id, strictMono_id, tendsto_const_nhds.congr' ?_⟩
      rw [not_frequently] at h
      filter_upwards [h] with n hn
      exact ((mem_insert_iff.mp (ha (mem_range_self n))).resolve_right hn).symm

private theorem compact_bounded {K : Set IsolatedEnd} (hk : IsCompact K) :
    BddAbove (ord ⁻¹' K) := by
  have hc : IsCompact (K ∩ (hood ⊥)ᶜ) := hk.inter_right (open_hood _).isClosed_compl
  have hr : K ∩ (hood ⊥)ᶜ ⊆ range ord := by
    rintro (b | _) hb
    · exact mem_range_self b
    · exact (hb.2 (mem_insert _ _)).elim
  have hp : IsCompact (ord ⁻¹' (K ∩ (hood ⊥)ᶜ)) := by
    rw [embedding.isEmbedding.isCompact_iff, image_preimage_eq_of_subset hr]
    exact hc
  obtain ⟨a, ha⟩ := hp.bddAbove
  have hclosed : IsClosed ((ord ⁻¹' K) ∩ Ioi a) :=
    (hk.isClosed.preimage embedding.continuous).inter (by
      simpa using (OmegaOne.isOpen_Iic a).isClosed_compl)
  have hb := OmegaOne.bddAbove_of_isClosed hclosed (by
    intro b h
    have hlt : a < b := h.2
    by_contra hn
    exact hlt.not_ge (ha (show b ∈ ord ⁻¹' (K ∩ (hood ⊥)ᶜ) from
      ⟨h.1, fun hu ↦ hn (mem_hood.mp hu).2⟩)))
  obtain ⟨b, hb⟩ := hb
  exact ⟨max a b, fun c hc ↦ (le_or_gt c a).elim (fun h ↦ h.trans (le_max_left _ _))
    fun h ↦ (hb (show c ∈ (ord ⁻¹' K) ∩ Ioi a from ⟨hc, h⟩)).trans (le_max_right _ _)⟩

/-- The singleton endpoint is open in every compact subspace but not globally. -/
theorem not_k1 : ¬CompactlyCoherentSpace IsolatedEnd := by
  intro h
  have ho : IsOpen {top} := by
    apply CompactlyCoherentSpace.isOpen_iff.mpr
    intro K hk
    obtain ⟨a, ha⟩ := compact_bounded hk
    have he : (Subtype.val : K → IsolatedEnd) ⁻¹' {top} = Subtype.val ⁻¹' hood a := by
      ext ⟨x, hx⟩
      cases x with
      | top => exact iff_of_true rfl (mem_insert _ _)
      | ord b =>
        exact iff_of_false (by simp) fun h ↦ (mem_hood.mp h).1.not_ge (ha hx)
    rw [he]
    exact (open_hood a).preimage continuous_subtypeVal
  obtain ⟨a, ha⟩ := ho.2 rfl
  have he : Ioi a ∩ Iic (Order.succ a) = {Order.succ a} := by
    ext b
    simp only [mem_inter_iff, mem_Ioi, mem_Iic, mem_singleton_iff]
    rw [← Order.succ_le_iff_of_not_isMax (not_isMax a), and_comm, le_antisymm_iff.symm]
  have hi : IsOpen (Ioi a ∩ Iic (Order.succ a)) :=
    isOpen_Ioi.inter (OmegaOne.isOpen_Iic (Order.succ a))
  rw [he] at hi
  have := ha _ (Order.lt_succ a) hi
  simp at this

end IsolatedEnd
end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Spaces.LambdaCompactHulls
section _Consolidated_019

/-!
# Compact hulls retained by Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
open scoped unitInterval
namespace TopologyByExample

/-- In a normal space, disjoint closed sets have disjoint Stone–Čech hulls. -/
theorem disjoint_stoneCech_hulls {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hzero, hone, hI⟩ := exists_continuous_zero_one_of_isClosed hA hB hd
  let g : X → I := fun x ↦ ⟨f x, hI x⟩
  have hg : Continuous g := f.continuous.subtype_mk _
  let G : StoneCech X → ℝ := fun p ↦ (stoneCechExtend hg p : I)
  have hG : Continuous G := continuous_subtypeVal.comp (continuous_stoneCechExtend hg)
  have hGzero : EqOn G 0 (stoneCechUnit '' A) := by
    rintro _ ⟨x, hx, rfl⟩
    change (stoneCechExtend hg (stoneCechUnit x) : I).val = 0
    rw [stoneCechExtend_stoneCechUnit]
    exact hzero hx
  have hGone : EqOn G 1 (stoneCechUnit '' B) := by
    rintro _ ⟨x, hx, rfl⟩
    change (stoneCechExtend hg (stoneCechUnit x) : I).val = 1
    rw [stoneCechExtend_stoneCechUnit]
    exact hone hx
  apply disjoint_left.2
  intro p hpA hpB
  have h0 := hGzero.closure hG continuous_const hpA
  have h1 := hGone.closure hG continuous_const hpB
  exact zero_ne_one (h0.symm.trans h1)

namespace GillmanJerisonLambda

/-- A closed real subset disjoint from the naturals has its whole compact hull inside Λ. -/
theorem hull_subset_range_inclusion {A : Set ℝ} (hA : IsClosed A)
    (hd : Disjoint A (range (Nat.cast : ℕ → ℝ))) :
    closure (stoneCechUnit '' A) ⊆ range inclusion := by
  have hdis := disjoint_stoneCech_hulls hA Nat.isClosedEmbedding_coe_real.isClosed_range hd
  have hnat : stoneCechUnit '' range (Nat.cast : ℕ → ℝ) = range lambdaNat := by
    rw [← range_comp]
    rfl
  rw [hnat] at hdis
  intro p hp
  have hn : p ∉ closure (range lambdaNat) := fun hc ↦ disjoint_left.1 hdis hp hc
  exact ⟨⟨p, fun h ↦ hn h.1⟩, rfl⟩

/-- The lift to Λ of such a closed real subset's Stone–Čech hull is compact. -/
theorem isCompact_lifted_hull {A : Set ℝ} (hA : IsClosed A)
    (hd : Disjoint A (range (Nat.cast : ℕ → ℝ))) :
    IsCompact (inclusion ⁻¹' closure (stoneCechUnit '' A)) :=
  isEmbedding_inclusion.isInducing.isCompact_preimage'
    isClosed_closure.isCompact (hull_subset_range_inclusion hA hd)

/-- Every point of a real set belongs to its lifted hull. -/
theorem real_mem_lifted_hull {A : Set ℝ} {x : ℝ} (hx : x ∈ A) :
    real x ∈ inclusion ⁻¹' closure (stoneCechUnit '' A) :=
  subset_closure ⟨x, hx, rfl⟩

end GillmanJerisonLambda
end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Spaces.LambdaCompactification
section _Consolidated_020

/-!
# The Stone–Čech compactification of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- Extend the ambient inclusion to the compactification of Λ. -/
noncomputable def compactificationMap : StoneCech GillmanJerisonLambda → StoneCech ℝ :=
  stoneCechExtend isEmbedding_inclusion.continuous

/-- The compactification map is continuous. -/
theorem continuous_compactificationMap : Continuous compactificationMap :=
  continuous_stoneCechExtend isEmbedding_inclusion.continuous

/-- Extend the real inclusion in Λ to its compactification. -/
noncomputable def inverseCompactificationMap : StoneCech ℝ → StoneCech GillmanJerisonLambda :=
  stoneCechExtend (continuous_stoneCechUnit.comp continuous_real)

/-- The inverse compactification map is continuous. -/
theorem continuous_inverseCompactificationMap : Continuous inverseCompactificationMap :=
  continuous_stoneCechExtend (continuous_stoneCechUnit.comp continuous_real)

/-- The inverse map agrees with the canonical unit on the whole of Λ. -/
theorem inverseCompactificationMap_inclusion :
    inverseCompactificationMap ∘ inclusion = stoneCechUnit := by
  apply denseRange_real.equalizer
    (continuous_inverseCompactificationMap.comp isEmbedding_inclusion.continuous)
    continuous_stoneCechUnit
  funext x
  change inverseCompactificationMap (stoneCechUnit x) = stoneCechUnit (real x)
  exact stoneCechExtend_stoneCechUnit _ x

/-- The compactification maps are inverse on βΛ. -/
theorem inverse_compactificationMap :
    inverseCompactificationMap ∘ compactificationMap = id := by
  apply stoneCech_hom_ext
    (continuous_inverseCompactificationMap.comp continuous_compactificationMap) continuous_id
  funext x
  change inverseCompactificationMap (compactificationMap (stoneCechUnit x)) = stoneCechUnit x
  change inverseCompactificationMap
    (stoneCechExtend isEmbedding_inclusion.continuous (stoneCechUnit x)) = stoneCechUnit x
  rw [stoneCechExtend_stoneCechUnit]
  exact congrFun inverseCompactificationMap_inclusion x

/-- The compactification maps are inverse on βℝ. -/
theorem compactificationMap_inverse :
    compactificationMap ∘ inverseCompactificationMap = id := by
  apply stoneCech_hom_ext
    (continuous_compactificationMap.comp continuous_inverseCompactificationMap) continuous_id
  funext x
  change compactificationMap
    (stoneCechExtend (continuous_stoneCechUnit.comp continuous_real) (stoneCechUnit x)) =
      stoneCechUnit x
  rw [stoneCechExtend_stoneCechUnit]
  change stoneCechExtend isEmbedding_inclusion.continuous (stoneCechUnit (real x)) = stoneCechUnit x
  rw [stoneCechExtend_stoneCechUnit]
  rfl

/-- The canonical identification βΛ ≃ βℝ. -/
noncomputable def compactificationHomeomorph : StoneCech GillmanJerisonLambda ≃ₜ StoneCech ℝ where
  toFun := compactificationMap
  invFun := inverseCompactificationMap
  left_inv x := congrFun inverse_compactificationMap x
  right_inv x := congrFun compactificationMap_inverse x
  continuous_toFun := continuous_compactificationMap
  continuous_invFun := continuous_inverseCompactificationMap

/-- The compactification identification extends the actual ambient inclusion of Λ. -/
theorem compactificationHomeomorph_unit (x : GillmanJerisonLambda) :
    compactificationHomeomorph (stoneCechUnit x) = inclusion x :=
  stoneCechExtend_stoneCechUnit isEmbedding_inclusion.continuous x

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_020

-- Source: TopologyByExample.Spaces.LambdaNaturalHull
section _Consolidated_021

/-!
# The natural-number hull in the Stone–Čech compactification of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
open scoped unitInterval BoundedContinuousFunction

namespace TopologyByExample.GillmanJerisonLambda

/-- Every interval-valued function on the naturals extends continuously to the real line. -/
theorem exists_interval_extension (f : ℕ → I) : ∃ g : C(ℝ, I), ∀ n : ℕ, g n = f n := by
  let F : C(ℕ, ℝ) := ⟨fun n ↦ (f n : ℝ), continuous_of_discreteTopology⟩
  obtain ⟨g, hg, he⟩ := F.exists_extension_forall_mem_of_isClosedEmbedding
    (fun n ↦ (f n).property) (show (Icc (0 : ℝ) 1).Nonempty from ⟨0, by simp⟩)
    Nat.isClosedEmbedding_coe_real
  refine ⟨⟨fun x ↦ ⟨g x, hg x⟩, g.continuous.subtype_mk _⟩, ?_⟩
  intro n
  apply Subtype.ext
  exact congrFun he n

/-- Extend the natural-number inclusion to its ultrafilter compactification. -/
noncomputable def naturalHullMap : Ultrafilter ℕ → StoneCech ℝ := Ultrafilter.extend lambdaNat

/-- The hull map is continuous. -/
theorem continuous_naturalHullMap : Continuous naturalHullMap :=
  continuous_ultrafilter_extend lambdaNat

/-- The hull map extends the prescribed natural-number inclusion. -/
theorem naturalHullMap_pure (n : ℕ) : naturalHullMap (pure n) = lambdaNat n :=
  ultrafilter_extend_pure lambdaNat n

/-- The hull map has range exactly the closed natural-number hull. -/
theorem range_naturalHullMap : range naturalHullMap = closure (range lambdaNat) := by
  apply le_antisymm
  · have h := image_closure_subset_closure_image continuous_naturalHullMap
      (s := range (pure : ℕ → Ultrafilter ℕ))
    rw [denseRange_pure.closure_eq, image_univ, ← range_comp] at h
    simpa only [naturalHullMap, ultrafilter_extend_extends] using h
  · apply closure_minimal
    · rintro _ ⟨n, rfl⟩
      exact ⟨pure n, naturalHullMap_pure n⟩
    · exact isCompact_range continuous_naturalHullMap |>.isClosed

/-- Continuous interval-valued functions on βℕ extend along the hull map to βℝ. -/
theorem exists_hull_extension {f : Ultrafilter ℕ → I} (hf : Continuous f) :
    ∃ g : StoneCech ℝ → I, Continuous g ∧ g ∘ naturalHullMap = f := by
  obtain ⟨g, hg⟩ := exists_interval_extension (fun n ↦ f (pure n))
  refine ⟨stoneCechExtend g.continuous, continuous_stoneCechExtend g.continuous, ?_⟩
  apply denseRange_pure.equalizer
    ((continuous_stoneCechExtend g.continuous).comp continuous_naturalHullMap) hf
  funext n
  change stoneCechExtend g.continuous (naturalHullMap (pure n)) = f (pure n)
  rw [naturalHullMap_pure]
  change stoneCechExtend g.continuous (stoneCechUnit (n : ℝ)) = f (pure n)
  rw [stoneCechExtend_stoneCechUnit]
  exact hg n

/-- The hull map does not identify distinct ultrafilters. -/
theorem injective_naturalHullMap : Function.Injective naturalHullMap := by
  intro u v huv
  by_contra hne
  obtain ⟨f, hf, hsep⟩ := separatesPoints_continuous_of_t35Space_Icc hne
  obtain ⟨g, _, hg⟩ := exists_hull_extension hf
  apply hsep
  rw [← congrFun hg u, ← congrFun hg v]
  exact congrArg g huv

/-- βℕ embeds as a closed subspace of βℝ by the natural-number inclusion. -/
theorem isClosedEmbedding_naturalHullMap : IsClosedEmbedding naturalHullMap :=
  continuous_naturalHullMap.isClosedEmbedding injective_naturalHullMap

/-- The closed natural-number hull is homeomorphic to the ultrafilter model of βℕ. -/
noncomputable def naturalHullHomeomorph :
    Ultrafilter ℕ ≃ₜ closure (range lambdaNat) :=
  isClosedEmbedding_naturalHullMap.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr range_naturalHullMap)

/-- The deleted part of the hull is exactly the image of the nonprincipal ultrafilters. -/
theorem image_natural_remainder :
    naturalHullMap '' (range (pure : ℕ → Ultrafilter ℕ))ᶜ =
      closure (range lambdaNat) \ range lambdaNat := by
  ext p
  constructor
  · rintro ⟨u, hu, rfl⟩
    refine ⟨range_naturalHullMap ▸ mem_range_self u, ?_⟩
    rintro ⟨n, hn⟩
    apply hu
    refine ⟨n, injective_naturalHullMap ?_⟩
    exact (naturalHullMap_pure n).trans hn
  · rintro ⟨hp, hn⟩
    rw [← range_naturalHullMap] at hp
    obtain ⟨u, rfl⟩ := hp
    refine ⟨u, ?_, rfl⟩
    rintro ⟨n, rfl⟩
    exact hn ⟨n, (naturalHullMap_pure n).symm⟩

/-- Every interval-valued function on the natural-number subspace extends to Λ. -/
theorem exists_natural_interval_extension (f : ℕ → I) :
    ∃ g : GillmanJerisonLambda → I, Continuous g ∧ ∀ n, g (natural n) = f n := by
  obtain ⟨g, hg⟩ := exists_interval_extension f
  refine ⟨stoneCechExtend g.continuous ∘ inclusion,
    (continuous_stoneCechExtend g.continuous).comp isEmbedding_inclusion.continuous, ?_⟩
  intro n
  change stoneCechExtend g.continuous (stoneCechUnit (n : ℝ)) = f n
  rw [stoneCechExtend_stoneCechUnit]
  exact hg n

/-- The hull homeomorphism agrees with the ambient hull map. -/
theorem naturalHullHomeomorph_val (u : Ultrafilter ℕ) :
    (naturalHullHomeomorph u : StoneCech ℝ) = naturalHullMap u := rfl

/-- Every bounded continuous real function on the naturals extends continuously to Λ. -/
theorem exists_natural_bounded_extension (f : ℕ →ᵇ ℝ) :
    ∃ g : GillmanJerisonLambda → ℝ, Continuous g ∧
      (∀ x, |g x| ≤ ‖f‖) ∧ ∀ n, g (natural n) = f n := by
  obtain ⟨g, hnorm, hg⟩ := f.exists_extension_norm_eq_of_isClosedEmbedding
    Nat.isClosedEmbedding_coe_real
  let G : ℝ → Icc (-‖g‖) ‖g‖ := fun x ↦ ⟨g x, abs_le.1 (g.norm_coe_le_norm x)⟩
  have hG : Continuous G := g.continuous.subtype_mk _
  refine ⟨fun x ↦ ((stoneCechExtend hG (inclusion x) : Icc (-‖g‖) ‖g‖) : ℝ),
    continuous_subtypeVal.comp ((continuous_stoneCechExtend hG).comp
      isEmbedding_inclusion.continuous), ?_, ?_⟩
  · intro x
    have hb := abs_le.2 (stoneCechExtend hG (inclusion x)).property
    simpa only [hnorm] using hb
  intro n
  change ((stoneCechExtend hG (stoneCechUnit (n : ℝ)) : Icc (-‖g‖) ‖g‖) : ℝ) = f n
  rw [stoneCechExtend_stoneCechUnit]
  exact congrFun hg n

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_021

-- Source: TopologyByExample.Spaces.LambdaLargeSubspace
section _Consolidated_022

/-!
# A copy of βℕ retained in Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- Reflection about -1/2, extended to the real Stone–Čech compactification. -/
noncomputable def reflection : StoneCech ℝ → StoneCech ℝ :=
  stoneCechExtend (continuous_stoneCechUnit.comp
    (continuous_neg.sub (continuous_const (y := (1 : ℝ)))))

/-- The extended reflection is continuous. -/
theorem continuous_reflection : Continuous reflection := continuous_stoneCechExtend _

/-- Reflection agrees with x ↦ -x-1 on real points. -/
theorem reflection_unit (x : ℝ) : reflection (stoneCechUnit x) = stoneCechUnit (-x - 1) :=
  stoneCechExtend_stoneCechUnit _ x

/-- The extended reflection is an involution. -/
theorem reflection_involutive : Function.Involutive reflection := by
  have he : reflection ∘ reflection = id := by
    apply stoneCech_hom_ext (continuous_reflection.comp continuous_reflection) continuous_id
    funext x
    simp only [Function.comp_apply, reflection_unit, id_eq]
    congr 1
    ring
  exact fun x ↦ congrFun he x

/-- The reflected natural-number hull lies entirely in Λ. -/
theorem reflected_hull_retained (p : Ultrafilter ℕ) :
    reflection (naturalHullMap p) ∈ range inclusion := by
  have hd : Disjoint (Iic (-1 : ℝ)) (range (Nat.cast : ℕ → ℝ)) := by
    apply disjoint_left.2
    rintro x hx ⟨n, rfl⟩
    have := Nat.cast_nonneg (α := ℝ) n
    simp only [mem_Iic] at hx
    linarith
  apply hull_subset_range_inclusion isClosed_Iic hd
  have hc : IsClosed {q : Ultrafilter ℕ |
      reflection (naturalHullMap q) ∈ closure (stoneCechUnit '' Iic (-1 : ℝ))} :=
    isClosed_closure.preimage (continuous_reflection.comp continuous_naturalHullMap)
  refine denseRange_pure.induction_on p hc ?_
  intro n
  rw [naturalHullMap_pure]
  change reflection (stoneCechUnit (n : ℝ)) ∈ _
  rw [reflection_unit]
  apply subset_closure
  refine ⟨-(n : ℝ) - 1, ?_, rfl⟩
  simp only [mem_Iic]
  have := Nat.cast_nonneg (α := ℝ) n
  linarith

/-- A canonical copy of βℕ in Λ, obtained from the negative integers. -/
noncomputable def retainedNaturals (p : Ultrafilter ℕ) : GillmanJerisonLambda :=
  ⟨reflection (naturalHullMap p), by
    obtain ⟨q, hq⟩ := reflected_hull_retained p
    exact hq ▸ q.property⟩

/-- The retained copy of βℕ is continuous. -/
theorem continuous_retainedNaturals : Continuous retainedNaturals :=
  (continuous_reflection.comp continuous_naturalHullMap).subtype_mk _

/-- Distinct ultrafilters give distinct retained points. -/
theorem injective_retainedNaturals : Function.Injective retainedNaturals := by
  intro p q h
  exact injective_naturalHullMap
    (reflection_involutive.injective (congrArg Subtype.val h))

/-- The retained copy is a closed embedding. -/
theorem isClosedEmbedding_retainedNaturals : Topology.IsClosedEmbedding retainedNaturals :=
  continuous_retainedNaturals.isClosedEmbedding injective_retainedNaturals

/-- Λ has at least two to the continuum many points. -/
theorem two_power_continuum_le_mk :
    2 ^ Cardinal.continuum ≤ Cardinal.mk GillmanJerisonLambda := by
  rw [← UltrafilterCardinalities.stoneCech]
  exact Cardinal.mk_le_of_injective injective_retainedNaturals

/-- Λ does not have cardinality continuum. -/
theorem not_cardinalityContinuum : ¬CardinalityContinuum GillmanJerisonLambda := by
  intro h
  have hle := two_power_continuum_le_mk
  change Cardinal.mk GillmanJerisonLambda = Cardinal.continuum at h
  rw [h] at hle
  exact (Cardinal.cantor Cardinal.continuum).not_ge hle

/-- Λ is not first countable, since its retained copy of βℕ is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology GillmanJerisonLambda := by
  intro h
  let := h
  let : FirstCountableTopology (Ultrafilter ℕ) :=
    isClosedEmbedding_retainedNaturals.isEmbedding.firstCountableTopology
  exact StoneCechNaturals.not_seqCompactSpace inferInstance

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_022

-- Source: TopologyByExample.Spaces.LambdaPseudocompact
section _Consolidated_023

/-!
# Pseudocompactness of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- An unbounded continuous real function grows on a closed sequence avoiding a countable set. -/
theorem exists_closed_unbounded_sequence {f : ℝ → ℝ} (hf : Continuous f)
    (hu : ¬BddAbove (range f)) {D : Set ℝ} (hD : D.Countable) :
    ∃ x : ℕ → ℝ, IsClosed (range x) ∧ Disjoint (range x) D ∧ ∀ n : ℕ, (n : ℝ) < f (x n) := by
  have hdense : Dense Dᶜ := hD.dense_compl ℝ
  have hex (n : ℕ) : ∃ x, x ∉ D ∧ (n : ℝ) < f x := by
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := not_bddAbove_iff.1 hu (n : ℝ)
    obtain ⟨x, hx, hxn⟩ := hdense.inter_open_nonempty {x | (n : ℝ) < f x}
      (isOpen_lt continuous_const hf) ⟨a, ha⟩
    exact ⟨x, hxn, hx⟩
  choose x hx hxn using hex
  refine ⟨x, ?_, ?_, hxn⟩
  · apply isClosed_range_of_not_tendsto
    intro l φ hφ hc
    have hn : Tendsto (fun n ↦ (φ n : ℝ)) atTop atTop :=
      tendsto_natCast_atTop_atTop.comp hφ.tendsto_atTop
    have hlarge : Tendsto (fun n ↦ f (x (φ n))) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ (hxn (φ n)).le) hn
    exact not_tendsto_atTop_of_tendsto_nhds (hf.continuousAt.tendsto.comp hc) hlarge
  · apply disjoint_left.2
    rintro _ ⟨n, rfl⟩ hn
    exact hx n hn

namespace GillmanJerisonLambda

/-- A continuous function unbounded above on Λ is already unbounded on its real subspace. -/
theorem not_bddAbove_real_restriction {f : GillmanJerisonLambda → ℝ} (hf : Continuous f)
    (hu : ¬BddAbove (range f)) : ¬BddAbove (range (f ∘ real)) := by
  rintro ⟨M, hM⟩
  apply hu
  refine ⟨M, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact denseRange_real.induction_on x (isClosed_le hf continuous_const)
    (fun y ↦ hM ⟨y, rfl⟩)

/-- Every continuous real function on Λ is bounded above. -/
theorem bddAbove_range {f : GillmanJerisonLambda → ℝ} (hf : Continuous f) :
    BddAbove (range f) := by
  by_contra hu
  obtain ⟨x, hxclosed, hxdis, hxlarge⟩ := exists_closed_unbounded_sequence
    (hf.comp continuous_real) (not_bddAbove_real_restriction hf hu)
    (countable_range (Nat.cast : ℕ → ℝ))
  obtain ⟨M, hM⟩ := (isCompact_lifted_hull hxclosed hxdis).bddAbove_image hf.continuousOn
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : f (real (x n)) ≤ M :=
    hM ⟨real (x n), real_mem_lifted_hull (mem_range_self n), rfl⟩
  have hgt : (n : ℝ) < f (real (x n)) := hxlarge n
  exact (hn.trans hgt).not_ge hle

/-- Every continuous real function on Λ is bounded below. -/
theorem bddBelow_range {f : GillmanJerisonLambda → ℝ} (hf : Continuous f) :
    BddBelow (range f) := by
  obtain ⟨M, hM⟩ := bddAbove_range hf.neg
  refine ⟨-M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have h : -f x ≤ M := hM ⟨x, rfl⟩
  linarith

instance : PseudocompactSpace GillmanJerisonLambda where
  bddAbove_and_bddBelow_range f := ⟨bddAbove_range f.continuous, bddBelow_range f.continuous⟩

/-- Λ is not normal. -/
theorem not_normalSpace : ¬NormalSpace GillmanJerisonLambda := by
  intro h
  let := h
  exact not_countablyCompactSpace (countablyCompactSpace_of_limitPointCompact
    limitPointCompact_of_normalSpace_of_pseudocompactSpace)

/-- Λ is not realcompact. -/
theorem not_realcompactSpace : ¬RealcompactSpace GillmanJerisonLambda := by
  intro h
  let := h
  let : CompactSpace GillmanJerisonLambda := RealcompactSpace.compactSpace
  exact not_countablyCompactSpace inferInstance

/-- The function n ↦ n on the closed natural-number subspace has no continuous extension. -/
theorem not_exists_natural_unbounded_extension :
    ¬∃ g : GillmanJerisonLambda → ℝ, Continuous g ∧ ∀ n : ℕ, g (natural n) = n := by
  rintro ⟨g, hg, he⟩
  obtain ⟨M, hM⟩ := bddAbove_range hg
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle := hM (mem_range_self (natural n))
  rw [he n] at hle
  exact hn.not_ge hle

end GillmanJerisonLambda
end TopologyByExample

end

end _Consolidated_023

-- Source: TopologyByExample.Spaces.LambdaNaturalGDelta
section _Consolidated_024

/-!
# The open real subspace and the natural-number Gδ in Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
open scoped unitInterval
namespace TopologyByExample.GillmanJerisonLambda

/-- A dense embedded real line is open in any Hausdorff space. -/
theorem isOpen_range_of_real_embedding {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {e : ℝ → Y} (he : IsEmbedding e) (hd : DenseRange e) : IsOpen (range e) := by
  apply isOpen_iff_mem_nhds.2
  rintro _ ⟨x, rfl⟩
  obtain ⟨V, hV, htrace⟩ := he.isInducing.isOpen_iff.1
    (isOpen_Ioo : IsOpen (Ioo (x - 1) (x + 1)))
  let K := e '' Icc (x - 1) (x + 1)
  have hK : IsClosed K := (isCompact_Icc.image he.continuous).isClosed
  have hcover : ∀ p ∈ V, p ∈ K := by
    intro p hp
    have hclosed : IsClosed {p | p ∈ V → p ∈ K} := by
      convert hV.isClosed_compl.union hK using 1
      ext z
      simp only [mem_ofPred_eq, mem_union, mem_compl_iff, imp_iff_not_or]
    have hbase (y : ℝ) : e y ∈ V → e y ∈ K := by
      intro hy
      have hy' : y ∈ e ⁻¹' V := hy
      rw [htrace] at hy'
      exact ⟨y, ⟨hy'.1.le, hy'.2.le⟩, rfl⟩
    have hwhole : p ∈ V → p ∈ K := hd.induction_on p hclosed hbase
    exact hwhole hp
  have hx : e x ∈ V := by
    have h : x ∈ Ioo (x - 1) (x + 1) := ⟨by linarith, by linarith⟩
    change x ∈ e ⁻¹' V
    rwa [htrace]
  exact Filter.mem_of_superset (hV.mem_nhds hx) (fun p hp ↦
    let ⟨y, _, he⟩ := hcover p hp
    ⟨y, he⟩)

/-- The dense real subspace of Λ is open. -/
theorem isOpen_range_real : IsOpen (range real) :=
  isOpen_range_of_real_embedding isEmbedding_real denseRange_real

/-- The real inclusion is an open embedding. -/
theorem isOpenEmbedding_real : IsOpenEmbedding real := ⟨isEmbedding_real, isOpen_range_real⟩

/-- The closed natural-number subspace of Λ is a Gδ set. -/
theorem isGδ_range_natural : IsGδ (range natural) := by
  obtain ⟨U, hU, he⟩ := Nat.isClosedEmbedding_coe_real.isClosed_range.isGδ.eq_iInter_nat
  have hnat : range natural = real '' range (Nat.cast : ℕ → ℝ) := range_comp real Nat.cast
  rw [hnat, he, isEmbedding_real.injective.injOn.image_iInter_eq]
  exact IsGδ.iInter_of_isOpen (fun n ↦ isOpenEmbedding_real.isOpenMap (U n) (hU n))

/-- The natural-number subspace is not a zero-set in Λ. -/
theorem not_zeroSet_range_natural :
    ¬∃ f : GillmanJerisonLambda → ℝ, Continuous f ∧ f ⁻¹' {0} = range natural := by
  rintro ⟨f, hf, hzero⟩
  let a : ℕ → I := fun n ↦ ⟨1 / ((n : ℝ) + 1), by
    constructor
    · positivity
    · apply (div_le_one (by positivity : (0 : ℝ) < n + 1)).2
      nlinarith [Nat.cast_nonneg (α := ℝ) n]⟩
  obtain ⟨h, hh, he⟩ := exists_natural_interval_extension a
  have hfzero (n : ℕ) : f (natural n) = 0 := by
    have hm : natural n ∈ f ⁻¹' {0} := hzero.symm ▸ mem_range_self n
    exact hm
  have hpos (x : GillmanJerisonLambda) : 0 < |f x| + (h x : ℝ) := by
    have hn := (h x).property.1
    have ha := abs_nonneg (f x)
    by_contra hnot
    have hsum : |f x| + (h x : ℝ) = 0 := le_antisymm (not_lt.1 hnot) (add_nonneg ha hn)
    have hfx : f x = 0 := abs_eq_zero.1 (by linarith)
    have hx : x ∈ range natural := hzero ▸ (show x ∈ f ⁻¹' {0} from hfx)
    obtain ⟨n, rfl⟩ := hx
    rw [hfzero, abs_zero, zero_add, he] at hsum
    have hp : 0 < (a n : ℝ) := by dsimp [a]; positivity
    exact hp.ne' hsum
  apply not_exists_natural_unbounded_extension
  refine ⟨fun x ↦ (|f x| + (h x : ℝ))⁻¹ - 1, ?_, ?_⟩
  · exact ((hf.abs.add (continuous_subtypeVal.comp hh)).inv₀
      (fun x ↦ (hpos x).ne')).sub continuous_const
  · intro n
    change (|f (natural n)| + (h (natural n) : ℝ))⁻¹ - 1 = n
    rw [hfzero, abs_zero, zero_add, he]
    change (1 / ((n : ℝ) + 1))⁻¹ - 1 = n
    simp

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_024

-- Source: TopologyByExample.Spaces.LambdaRemainder
section _Consolidated_025

/-!
# The remainder of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- The real line is open in its Stone–Čech compactification. -/
theorem isOpen_range_real_unit : IsOpen (range (stoneCechUnit : ℝ → StoneCech ℝ)) :=
  isOpen_range_of_real_embedding isEmbedding_stoneCechUnit denseRange_stoneCechUnit

/-- The deleted natural-number remainder is the part of its closed hull outside the real line. -/
theorem deleted_eq_hull_inter_remainder :
    closure (range lambdaNat) \ range lambdaNat =
      closure (range lambdaNat) ∩ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  ext p
  constructor
  · rintro ⟨hp, hn⟩
    refine ⟨hp, ?_⟩
    rintro ⟨x, rfl⟩
    exact real_mem x ⟨hp, hn⟩
  · rintro ⟨hp, hn⟩
    refine ⟨hp, ?_⟩
    rintro ⟨n, rfl⟩
    exact hn ⟨(n : ℝ), rfl⟩

/-- The natural-number remainder deleted from βℝ is closed. -/
theorem isClosed_deleted : IsClosed (closure (range lambdaNat) \ range lambdaNat) := by
  rw [deleted_eq_hull_inter_remainder]
  exact isClosed_closure.inter isOpen_range_real_unit.isClosed_compl

/-- The ambient inclusion identifies Λ with the open complement of the deleted remainder. -/
theorem isOpenEmbedding_inclusion : IsOpenEmbedding inclusion := by
  refine ⟨isEmbedding_inclusion, ?_⟩
  have he : range inclusion = (closure (range lambdaNat) \ range lambdaNat)ᶜ := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩
      exact x.property
    · intro hp
      exact ⟨⟨p, hp⟩, rfl⟩
  rw [he]
  exact isClosed_deleted.isOpen_compl

instance : LocallyCompactSpace GillmanJerisonLambda :=
  isOpenEmbedding_inclusion.locallyCompactSpace

/-- The real image is a countable union of compact interval images. -/
theorem range_real_unit_eq_iUnion :
    range (stoneCechUnit : ℝ → StoneCech ℝ) =
      ⋃ n : ℕ, stoneCechUnit '' Icc (-(n : ℝ)) n := by
  ext p
  constructor
  · rintro ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := exists_nat_gt |x|
    exact mem_iUnion.2 ⟨n, x, abs_le.1 hn.le, rfl⟩
  · intro hp
    obtain ⟨n, x, _, rfl⟩ := mem_iUnion.1 hp
    exact mem_range_self x

/-- The Stone–Čech remainder of the real line is Gδ in the compactification. -/
theorem isGδ_real_remainder : IsGδ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  rw [range_real_unit_eq_iUnion, compl_iUnion]
  exact IsGδ.iInter_of_isOpen fun n ↦
    (isCompact_Icc.image continuous_stoneCechUnit).isClosed.isOpen_compl

/-- The real Stone–Čech remainder is a continuous real zero-set. -/
theorem exists_real_remainder_zeroSet :
    ∃ f : StoneCech ℝ → ℝ, Continuous f ∧
      f ⁻¹' {0} = (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  obtain ⟨g, hg, _, _, _⟩ := exists_continuous_one_zero_of_isCompact_of_isGδ
    isOpen_range_real_unit.isClosed_compl.isCompact isGδ_real_remainder
    isClosed_empty (disjoint_empty _)
  refine ⟨fun p ↦ 1 - g p, continuous_const.sub g.continuous, ?_⟩
  rw [hg]
  ext p
  simp only [mem_preimage, mem_singleton_iff]
  constructor <;> intro h <;> linarith

/-- Pulling back the real unit image along the ambient inclusion recovers the real subspace of Λ. -/
theorem preimage_range_real_unit :
    inclusion ⁻¹' range (stoneCechUnit : ℝ → StoneCech ℝ) = range real := by
  have he : range (stoneCechUnit : ℝ → StoneCech ℝ) = inclusion '' range real :=
    range_comp inclusion real
  rw [he, preimage_image_eq _ isEmbedding_inclusion.injective]

/-- The part of Λ outside its real subspace is a continuous real zero-set. -/
theorem exists_remainder_zeroSet :
    ∃ f : GillmanJerisonLambda → ℝ, Continuous f ∧ f ⁻¹' {0} = (range real)ᶜ := by
  obtain ⟨f, hf, he⟩ := exists_real_remainder_zeroSet
  refine ⟨f ∘ inclusion, hf.comp isEmbedding_inclusion.continuous, ?_⟩
  rw [preimage_comp, he, preimage_compl, preimage_range_real_unit]

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_025

-- Source: TopologyByExample.Spaces.LambdaRemainderDensity
section _Consolidated_026

/-!
# Density of the retained remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- An unbounded closed real set has a point of its Stone–Čech hull outside the real image. -/
theorem exists_nonreal_hull_point {A : Set ℝ} (hA : IsClosed A)
    (hu : ¬BddAbove (abs '' A)) :
    ∃ p ∈ closure (stoneCechUnit '' A), p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) := by
  by_contra! hn
  have hcompact := isEmbedding_stoneCechUnit.isInducing.isCompact_preimage'
    isClosed_closure.isCompact hn
  have he : (stoneCechUnit : ℝ → StoneCech ℝ) ⁻¹' closure (stoneCechUnit '' A) = A := by
    exact (isEmbedding_stoneCechUnit.closure_eq_preimage_closure_image A).symm.trans hA.closure_eq
  rw [he] at hcompact
  exact hu (hcompact.bddAbove_image continuous_abs.continuousOn)

/-- Every open neighbourhood of a real remainder point meets the retained remainder of Λ. -/
theorem exists_retained_remainder_mem_open {p : StoneCech ℝ}
    (hp : p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ))
    {W : Set (StoneCech ℝ)} (hW : IsOpen W) (hpW : p ∈ W) :
    ∃ q ∈ W, q ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) ∧ q ∈ range inclusion := by
  obtain ⟨V, hV, hpV, hVW⟩ := normal_exists_closure_subset isClosed_singleton hW
    (singleton_subset_iff.2 hpW)
  let D := range (Nat.cast : ℕ → ℝ)
  have hdense : DenseRange ((stoneCechUnit : ℝ → StoneCech ℝ) ∘
      (Subtype.val : ↑(Dᶜ) → ℝ)) :=
    denseRange_stoneCechUnit.comp
      ((countable_range (Nat.cast : ℕ → ℝ)).dense_compl ℝ).denseRange_subtypeVal
      continuous_stoneCechUnit
  have hex (n : ℕ) : ∃ x : ℝ, x ∉ D ∧ stoneCechUnit x ∈ V ∧ (n : ℝ) < |x| := by
    let K := stoneCechUnit '' Icc (-(n : ℝ)) n
    have hK : IsClosed K := (isCompact_Icc.image continuous_stoneCechUnit).isClosed
    have hpK : p ∉ K := by
      rintro ⟨x, _, hx⟩
      exact hp ⟨x, hx⟩
    obtain ⟨_, ⟨hxV, hxK⟩, ⟨x, rfl⟩⟩ := hdense.inter_open_nonempty (V \ K)
      (hV.inter hK.isOpen_compl) ⟨p, hpV (mem_singleton p), hpK⟩
    refine ⟨x.val, x.property, hxV, ?_⟩
    by_contra hn
    exact hxK ⟨x.val, abs_le.1 (not_lt.1 hn), rfl⟩
  choose x hxD hxV hxlarge using hex
  have hxclosed : IsClosed (range x) := by
    apply isClosed_range_of_not_tendsto
    intro l φ hφ hc
    have hn : Tendsto (fun n ↦ (φ n : ℝ)) atTop atTop :=
      tendsto_natCast_atTop_atTop.comp hφ.tendsto_atTop
    have ht : Tendsto (fun n ↦ |x (φ n)|) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ (hxlarge (φ n)).le) hn
    exact not_tendsto_atTop_of_tendsto_nhds (continuous_abs.continuousAt.tendsto.comp hc) ht
  have hxdis : Disjoint (range x) D := by
    apply disjoint_left.2
    rintro _ ⟨n, rfl⟩ hn
    exact hxD n hn
  have hxu : ¬BddAbove (abs '' range x) := by
    rintro ⟨M, hM⟩
    obtain ⟨n, hn⟩ := exists_nat_gt M
    exact (hn.trans (hxlarge n)).not_ge (hM ⟨x n, mem_range_self n, rfl⟩)
  obtain ⟨q, hq, hqnon⟩ := exists_nonreal_hull_point hxclosed hxu
  refine ⟨q, hVW (closure_mono ?_ hq), hqnon, hull_subset_range_inclusion hxclosed hxdis hq⟩
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  exact hxV n

/-- The ambient closure of Λ minus its real subspace is the entire real Stone–Čech remainder. -/
theorem closure_remainder_image :
    closure (inclusion '' (range real)ᶜ) = (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  apply le_antisymm
  · apply closure_minimal
    · rintro _ ⟨x, hx, rfl⟩
      intro hr
      have hm : x ∈ inclusion ⁻¹' range (stoneCechUnit : ℝ → StoneCech ℝ) := hr
      rw [preimage_range_real_unit] at hm
      exact hx hm
    · exact isOpen_range_real_unit.isClosed_compl
  · intro p hp
    apply mem_closure_iff.2
    intro W hW hpW
    obtain ⟨q, hqW, hq, ⟨x, rfl⟩⟩ := exists_retained_remainder_mem_open hp hW hpW
    refine ⟨inclusion x, hqW, x, ?_, rfl⟩
    rintro ⟨r, rfl⟩
    exact hq ⟨r, rfl⟩

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_026

-- Source: TopologyByExample.Spaces.LambdaRemainderDiagonal
section _Consolidated_027

/-!
# Diagonal neighbourhoods of the natural-number hull

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- A sequence of nonreal points outside the natural hull admits a real neighbourhood of
all naturals whose Stone–Čech closure misses every term. -/
theorem exists_nat_neighbourhood_avoiding_sequence (q : ℕ → StoneCech ℝ)
    (hqreal : ∀ i, q i ∉ range (stoneCechUnit : ℝ → StoneCech ℝ))
    (hqnat : ∀ i, q i ∉ closure (range lambdaNat)) :
    ∃ O : Set ℝ, IsOpen O ∧ range (Nat.cast : ℕ → ℝ) ⊆ O ∧
      ∀ i, q i ∉ closure (stoneCechUnit '' O) := by
  have hex (i : ℕ) : ∃ T : Set (StoneCech ℝ), IsOpen T ∧
      closure (range lambdaNat) ⊆ T ∧ q i ∉ closure T := by
    obtain ⟨T, hTo, hNT, hTc⟩ := normal_exists_closure_subset (t := ({q i} : Set (StoneCech ℝ))ᶜ)
      isClosed_closure isClosed_singleton.isOpen_compl (by
        intro p hp hn
        exact hqnat i (mem_singleton_iff.1 hn ▸ hp))
    exact ⟨T, hTo, hNT, fun h ↦ hTc h (mem_singleton (q i))⟩
  choose T hTo hNT hTq using hex
  let V (n : ℕ) : Set ℝ := Ioo ((n : ℝ) - 1) (n + 1) ∩
    ⋂ i ∈ Iic n, (stoneCechUnit : ℝ → StoneCech ℝ) ⁻¹' T i
  let O := ⋃ n, V n
  have hVo (n : ℕ) : IsOpen (V n) := isOpen_Ioo.inter
    ((finite_Iic n).isOpen_biInter fun i _ ↦ (hTo i).preimage continuous_stoneCechUnit)
  have hNO : range (Nat.cast : ℕ → ℝ) ⊆ O := by
    rintro _ ⟨n, rfl⟩
    refine mem_iUnion.2 ⟨n, ⟨by constructor <;> linarith, ?_⟩⟩
    exact mem_iInter₂.2 fun i _ ↦ hNT i (subset_closure (mem_range_self n))
  refine ⟨O, isOpen_iUnion hVo, hNO, ?_⟩
  intro i
  let K := stoneCechUnit '' Icc (-1 : ℝ) (i + 1)
  have hK : IsClosed K := (isCompact_Icc.image continuous_stoneCechUnit).isClosed
  have hsub : stoneCechUnit '' O ⊆ T i ∪ K := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    by_cases hi : i ≤ n
    · exact Or.inl (mem_iInter₂.1 hn.2 i hi)
    · right
      refine ⟨x, ⟨?_, ?_⟩, rfl⟩
      · have := Nat.cast_nonneg (α := ℝ) n
        linarith [hn.1.1]
      · have hh : (n : ℝ) ≤ i := by exact_mod_cast (le_of_lt (lt_of_not_ge hi))
        linarith [hn.1.2]
  have hc : closure (stoneCechUnit '' O) ⊆ closure (T i) ∪ K := by
    apply closure_minimal
    · exact hsub.trans (union_subset_union subset_closure Subset.rfl)
    · exact isClosed_closure.union hK
  intro hq
  rcases hc hq with ht | ⟨x, _, hx⟩
  · exact hTq i ht
  · exact hqreal i ⟨x, hx⟩

/-- The closure of a sequence of retained nonreal points avoids the natural hull. -/
theorem disjoint_closure_sequence_naturalHull (q : ℕ → StoneCech ℝ)
    (hqreal : ∀ i, q i ∉ range (stoneCechUnit : ℝ → StoneCech ℝ))
    (hqnat : ∀ i, q i ∉ closure (range lambdaNat)) :
    Disjoint (closure (range q)) (closure (range lambdaNat)) := by
  obtain ⟨O, hO, hNO, hqO⟩ := exists_nat_neighbourhood_avoiding_sequence q hqreal hqnat
  have hall : closure (stoneCechUnit '' O) ∪
      closure ((stoneCechUnit : ℝ → StoneCech ℝ) '' Oᶜ) = univ := by
    rw [← closure_union, ← image_union, union_compl_self, image_univ,
      denseRange_stoneCechUnit.closure_eq]
  have hsub : closure (range q) ⊆ closure (stoneCechUnit '' Oᶜ) := by
    apply closure_minimal _ isClosed_closure
    rintro _ ⟨n, rfl⟩
    have hmem : q n ∈ closure (stoneCechUnit '' O) ∪ closure (stoneCechUnit '' Oᶜ) :=
      hall.symm ▸ mem_univ (q n)
    exact hmem.resolve_left (hqO n)
  have hd : Disjoint Oᶜ (range (Nat.cast : ℕ → ℝ)) :=
    disjoint_left.2 fun _ hx hn ↦ hx (hNO hn)
  have hh := disjoint_stoneCech_hulls hO.isClosed_compl
    Nat.isClosedEmbedding_coe_real.isClosed_range hd
  have he : stoneCechUnit '' range (Nat.cast : ℕ → ℝ) = range lambdaNat := by
    rw [← range_comp]
    rfl
  rw [he] at hh
  exact hh.mono_left hsub

/-- Every sequence in the retained remainder is contained in a compact subset of it. -/
theorem exists_compact_remainder_superset (x : ℕ → GillmanJerisonLambda)
    (hx : ∀ n, x n ∉ range real) :
    ∃ K : Set GillmanJerisonLambda, IsCompact K ∧ range x ⊆ K ∧ K ⊆ (range real)ᶜ := by
  let q := inclusion ∘ x
  have hqr (n : ℕ) : q n ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) := by
    have he := preimage_range_real_unit
    exact fun h ↦ hx n (he ▸ h)
  have hqn (n : ℕ) : q n ∉ closure (range lambdaNat) := by
    intro h
    apply (x n).property
    refine ⟨h, ?_⟩
    rintro ⟨k, hk⟩
    exact hqr n ⟨(k : ℝ), hk⟩
  have hd := disjoint_closure_sequence_naturalHull q hqr hqn
  have hret : closure (range q) ⊆ range inclusion := by
    intro p hp
    exact ⟨⟨p, fun h ↦ disjoint_left.1 hd hp h.1⟩, rfl⟩
  have hreal : closure (range q) ⊆ (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ :=
    closure_minimal (by rintro _ ⟨n, rfl⟩; exact hqr n) isOpen_range_real_unit.isClosed_compl
  refine ⟨inclusion ⁻¹' closure (range q),
    isEmbedding_inclusion.isInducing.isCompact_preimage' isClosed_closure.isCompact hret, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact subset_closure (mem_range_self n)
  · intro p hp hr
    exact hreal hp (by
      change p ∈ inclusion ⁻¹' range (stoneCechUnit : ℝ → StoneCech ℝ)
      rw [preimage_range_real_unit]
      exact hr)

/-- The retained remainder of Λ is countably compact. -/
theorem isCountablyCompact_remainder : IsCountablyCompact ((range real)ᶜ) := by
  apply IsCountablyCompact.of_seq_clusterPt
  intro x hx
  obtain ⟨N, hN⟩ := eventually_atTop.1 hx
  let y (n : ℕ) := if N ≤ n then x n else x N
  have hy (n : ℕ) : y n ∉ range real := by
    dsimp [y]
    split_ifs with h
    · exact hN n h
    · exact hN N le_rfl
  obtain ⟨K, hK, hyK, hKr⟩ := exists_compact_remainder_superset y hy
  obtain ⟨p, hp, hpy⟩ := hK.exists_mapClusterPt (f := atTop) (u := y)
    (Filter.tendsto_principal.2 (Filter.Eventually.of_forall fun n ↦ hyK (mem_range_self n)))
  refine ⟨p, hKr hp, hpy.congrFun ?_⟩
  filter_upwards [eventually_ge_atTop N] with n hn
  simp [y, hn]

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_027
