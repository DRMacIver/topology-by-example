/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.MartinsAxiomSpread
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
import TopologyByExample.OpenProblems.Resolved.SeparatedPairs

/-!
# Compacta with a universal open set, under the open colouring axiom

Let `X` be a compact Hausdorff space with an open set in `Y × X` whose sections are all the open
subsets of `X`.

* Under the open colouring axiom for sets of size `ℵ₁`, if `Y` is hereditarily Lindelöf then `X` is
  second countable. So it is consistent that no nonmetrizable compact Hausdorff space has a
  universal open set parametrized by a regular hereditarily Lindelöf space.
* If in addition Martin's axiom for `ℵ₁` dense sets holds, it is enough that every subspace of `Y`
  has the countable chain condition.

Pairs of a closed set and an open set around it, no closed set being contained in the open set of
another pair, give a discrete subspace of `Y` of the same size. So `Y` controls the spread of `X`,
and, by the open colouring axiom, its metrizability as soon as `X` is separable. The separability
of compacta of countable spread under Martin's axiom is a theorem of Z. Szentmiklóssy.

The questions are Questions 1.8 and 1.9 of the chapter on the Galway Topology Colloquium in
*Open Problems in Topology II*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.OpenUniversalsOCA

open Opit2Ch57To70 SetTheory

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- If all discrete subspaces of the parameter space are countable, a family of closed sets with
open sets around them, no closed set being contained in another open set, is countable. -/
theorem countable_of_pairs [CompactSpace X] [CountableSpread Y] (hU : HasOpenUniversal X Y)
    {ι : Type} {A : Set ι} {E W : ι → Set X}
    (hEW : ∀ a ∈ A, IsClosed (E a) ∧ IsOpen (W a) ∧ E a ⊆ W a)
    (hne : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → ¬E a ⊆ W b) : A.Countable := by
  obtain ⟨U, hUo, hU⟩ := hU
  have hy (a : A) : ∃ y, {x | (y, x) ∈ U} = W a := hU _ (hEW a a.property).2.1
  choose y hy using hy
  have hN (a : A) : ∃ N : Set Y, IsOpen N ∧ y a ∈ N ∧ ∀ y' ∈ N, ∀ x ∈ E a, (y', x) ∈ U := by
    obtain ⟨N, V, hN, -, hyN, hEV, hNV⟩ := generalized_tube_lemma (isCompact_singleton (x := y a))
      (hEW a a.property).1.isCompact hUo (by
        rintro ⟨y', x⟩ ⟨rfl, hx⟩
        have : x ∈ {x | (y a, x) ∈ U} := hy a ▸ (hEW a a.property).2.2 hx
        exact this)
    exact ⟨N, hN, hyN rfl, fun y' hy' x hx ↦ hNV ⟨hy', hEV hx⟩⟩
  choose N hNo hyN hN using hN
  have key (a b : A) (h : y b ∈ N a) : a = b := by
    by_contra hab
    refine hne a a.property b b.property (fun h ↦ hab (Subtype.ext h)) fun x hx ↦ ?_
    rw [← hy b]
    exact hN a _ h x hx
  have hinj : Function.Injective y := fun a b h ↦ key a b (h ▸ hyN a)
  have hd : IsDiscrete (range y) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨a, rfl⟩
    refine ⟨N a, hNo a, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, b, rfl⟩
      rw [key a b hz]
      rfl
    · rintro rfl
      exact ⟨hyN a, a, rfl⟩
  have : Countable (range y) := (CountableSpread.out _ hd).to_subtype
  exact countable_coe_iff.1 (rangeFactorization_injective.2 hinj).countable

/-- If the parameter space is hereditarily Lindelöf, the space is separable. -/
theorem separableSpace_of_hereditarilyLindelof [HereditarilyLindelofSpace Y]
    (hU : HasOpenUniversal X Y) : SeparableSpace X := by
  obtain ⟨U, hUo, hU⟩ := hU
  by_contra hns
  obtain ⟨x, hx⟩ := Szentmiklossy.exists_leftSeparated hns
  choose y hy using fun α ↦ hU (closure (x '' Iio α))ᶜ isClosed_closure.isOpen_compl
  let N (α : OmegaOne) : Set Y := {z | (z, x α) ∈ U}
  have hN (α : OmegaOne) : IsOpen (N α) := hUo.preimage (by fun_prop)
  have hyN (α : OmegaOne) : y α ∈ N α := by
    have : x α ∈ {x | (y α, x) ∈ U} := by
      rw [hy α]
      exact hx α
    exact this
  have hsep {α β : OmegaOne} (h : α < β) : y β ∉ N α := by
    intro hm
    have : x α ∈ {x | (y β, x) ∈ U} := hm
    rw [hy β] at this
    exact this (subset_closure ⟨α, h, rfl⟩)
  obtain ⟨r, hr, hcov⟩ := (HereditarilyLindelofSpace.isLindelof (range y)).elim_countable_subcover
    N hN (by
      rintro _ ⟨α, rfl⟩
      exact mem_iUnion.2 ⟨α, hyN α⟩)
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hr
  obtain ⟨β, hβ⟩ := exists_gt γ
  obtain ⟨α, hα, h⟩ := mem_iUnion₂.1 (hcov ⟨β, rfl⟩)
  exact hsep ((hγ hα).trans_lt hβ) h

/-- A space all of whose subspaces have countable cellularity has countable spread. -/
theorem countableSpread_of_topCellularity (h : ∀ S : Set Y, topCellularity S ≤ ℵ₀) :
    CountableSpread Y := by
  refine ⟨fun s hs ↦ ?_⟩
  have : DiscreteTopology s := hs.to_subtype
  rw [← le_aleph0_iff_set_countable]
  refine le_trans ?_ (h s)
  have hb : BddAbove {κ : Cardinal | ∃ 𝒰 : Set (Set s),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} := by
    refine ⟨#(Set s), ?_⟩
    rintro _ ⟨𝒰, -, -, rfl⟩
    exact mk_set_le _
  refine le_csSup hb ⟨range fun x : s ↦ ({x} : Set s), ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_discrete _, singleton_nonempty x⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨z, rfl⟩ hne
    exact disjoint_singleton.2 fun h ↦ hne (congrArg _ h)
  · exact mk_range_eq _ singleton_injective

/-- Under the open colouring axiom a separable compact Hausdorff space with a universal open set
parametrized by a space of countable spread is second countable. -/
theorem secondCountable_of_separable (hOCA : OCAAleph1) [CompactSpace X] [T2Space X]
    [SeparableSpace X] [CountableSpread Y] (hU : HasOpenUniversal X Y) :
    SecondCountableTopology X := by
  by_contra hX
  obtain ⟨A, E, W, hA, hEW, hne⟩ := SeparatedPairs.exists_separated_pairs hOCA hX
  exact hA (countable_of_pairs hU hEW hne)

/-- Under Martin's axiom a compact Hausdorff space with a universal open set parametrized by a
space of countable spread is separable. -/
theorem separableSpace_of_martinsAxiom (hMA : MartinsAxiomKappa ℵ₁) [CompactSpace X] [T2Space X]
    [CountableSpread Y] (hU : HasOpenUniversal X Y) : SeparableSpace X := by
  have : CountableSpread X := by
    refine ⟨fun s hs ↦ ?_⟩
    rw [isDiscrete_iff_forall_mem_exists_isOpen] at hs
    choose! V hV hVs using hs
    refine countable_of_pairs hU (E := fun x ↦ {x}) (W := V)
      (fun x hx ↦ ⟨isClosed_singleton, hV x hx, ?_⟩) fun x hx z hz hne h ↦ hne ?_
    · have : x ∈ V x ∩ s := hVs x hx ▸ mem_singleton x
      exact singleton_subset_iff.2 this.1
    · have : x ∈ V z ∩ s := ⟨h rfl, hx⟩
      rwa [hVs z hz] at this
  have : CountablyTightSpace X := CountableSpread.tight
  have : HereditarilySeparableSpace X :=
    CompactHausdorff.maAlephOne_compact_t2_countableSpread_hereditarilySeparable hMA
  exact CompactHausdorff.hereditarilySeparable_separable

/-- The statement of TBE-OP-2642 fails under the open colouring axiom. -/
theorem op2642_of_oca (hOCA : OCAAleph1) :
    ¬ GalwayCompactNonMetrizableOpenUniversalHereditarilyLindelof := by
  rintro ⟨X, Y, _, _, hX, hT, hn, hr, hT', hL, hU⟩
  have := separableSpace_of_hereditarilyLindelof hU
  have : CountableSpread Y := countableSpread_of_hereditarilyLindelof
  have := secondCountable_of_separable hOCA hU
  exact hn inferInstance

/-- The statement of TBE-OP-3042 holds under Martin's axiom and the open colouring axiom. The
hypothesis lists all that is known to hold in one model; only the first two parts are used. -/
theorem op3042_of_oca_ma (h : OCAAleph1 ∧ MartinsAxiomKappa ℵ₁ ∧ 𝔠 = (ℵ_ 2 : Cardinal.{0}) ∧
    ¬ OrdinalCombinatorics.ExistsNSVTower) :
    GalwayCompactOpenUniversalHereditarilyCccMetrizable := by
  intro X Y _ _ hX hT hr hT' hc hU
  have : CountableSpread Y := countableSpread_of_topCellularity hc
  have := separableSpace_of_martinsAxiom h.2.1 hU
  exact secondCountable_of_separable h.1 hU

end TopologyByExample.OpenProblems.Resolved.OpenUniversalsOCA
