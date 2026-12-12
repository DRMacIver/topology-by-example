/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower

/-!
# Countable spread

A family of points with a family of open sets isolating them is necessarily
countable in a space of countable spread.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Every discrete subspace is countable. -/
class CountableSpread (X : Type*) [TopologicalSpace X] : Prop where
  /-- Countability of discrete subsets. -/
  out : ∀ s : Set X, IsDiscrete s → s.Countable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable spread pulls back along embeddings. -/
theorem countableSpread_of_embedding [CountableSpread Y] {f : X → Y} (hf : IsEmbedding f) :
    CountableSpread X :=
  ⟨fun s hs ↦ ((CountableSpread.out _ (hs.image hf.isInducing)).preimage hf.injective).mono
    (subset_preimage_image f s)⟩

/-- Countable spread is invariant under homeomorphisms. -/
theorem Homeomorph.countableSpread_iff (e : X ≃ₜ Y) : CountableSpread X ↔ CountableSpread Y :=
  ⟨fun _ ↦ countableSpread_of_embedding e.symm.isEmbedding,
    fun _ ↦ countableSpread_of_embedding e.isEmbedding⟩

/-- A discrete Lindelöf space is countable. -/
theorem countableSpread_of_hereditarilyLindelof [HereditarilyLindelofSpace X] :
    CountableSpread X :=
  ⟨fun s hs ↦ (HereditarilyLindelofSpace.isLindelof s).countable_of_isDiscrete hs⟩

/-- A discrete separable space is countable. -/
theorem countableSpread_of_hereditarilySeparable [HereditarilySeparableSpace X] :
    CountableSpread X := by
  constructor
  intro s hs
  have := hs.to_subtype
  exact countable_coe_iff.mp (separableSpace_iff_countable.mp (HereditarilySeparableSpace.out s))

/-- Every discrete connected space is a subsingleton. -/
theorem countableSpread_of_hereditarilyConnected [HereditarilyConnectedSpace X] :
    CountableSpread X := by
  constructor
  intro s hs
  exact ((HereditarilyConnectedSpace.isPreconnected s).isDiscrete_iff_subsingleton.mp hs).countable

/-- Countable spread implies countable extent. -/
theorem countableExtent_of_countableSpread [CountableSpread X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  countableExtent_iff.mpr fun s _ hs ↦ CountableSpread.out s hs

/-- A family of points individually isolated by open sets has countable index set. -/
theorem CountableSpread.countable_index [CountableSpread X] {ι : Type*} (x : ι → X)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hx : ∀ i j, x j ∈ U i ↔ i = j) :
    Countable ι := by
  have hi : Function.Injective x := fun i j h ↦
    (hx i j).mp (h ▸ (hx i i).mpr rfl)
  have hd : IsDiscrete (range x) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨i, rfl⟩
    refine ⟨U i, ho i, subset_antisymm ?_ (singleton_subset_iff.mpr
      ⟨(hx i i).mpr rfl, mem_range_self i⟩)⟩
    rintro _ ⟨hy, j, rfl⟩
    exact congrArg x ((hx i j).mp hy).symm
  have hc := (CountableSpread.out _ hd).to_subtype
  exact (Equiv.ofInjective x hi).injective.countable

/-- Choose one point from each member of a disjoint family of nonempty open sets. -/
theorem ccc_of_countableSpread [CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hs hd
  choose x hx using fun s : S ↦ (hs _ s.property).2
  refine countable_coe_iff.mp (CountableSpread.countable_index x Subtype.val
    (fun i ↦ (hs _ i.property).1) ?_)
  intro i j
  refine ⟨fun h ↦ ?_, by rintro rfl; exact hx _⟩
  by_contra hne
  exact disjoint_left.mp (hd i.property j.property (fun he ↦ hne (Subtype.ext he))) h (hx j)

/-- Novák's space has a discrete subspace of cardinality continuum. -/
theorem NovakSpace.not_countableSpread : ¬CountableSpread NovakSpace.Carrier := by
  intro h
  obtain ⟨s, hd, he⟩ := NovakSpace.exists_discrete_continuum
  have hc := (h.out s (isDiscrete_iff_discreteTopology.mpr hd)).to_subtype
  exact aleph0_lt_continuum.not_ge (he ▸ mk_le_aleph0_iff.mpr hc)

/-- Characteristic functions of singleton indices form a discrete subspace of a power. -/
theorem countable_of_countableSpread_power {ι : Type*} [T1Space X] [Nontrivial X]
    [CountableSpread (ι → X)] : Countable ι := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  refine CountableSpread.countable_index (fun i j ↦ if j = i then a else b)
    (fun i ↦ (fun f : ι → X ↦ f i) ⁻¹' {b}ᶜ)
    (fun i ↦ isClosed_singleton.isOpen_compl.preimage (continuous_apply i)) ?_
  intro i j
  by_cases h : i = j <;> simp [h, hab]

/-- The continuum cube does not have countable spread. -/
theorem ContinuumCube.not_countableSpread : ¬CountableSpread ContinuumCube := by
  intro h
  have hc : Countable unitInterval :=
    countable_of_countableSpread_power (X := unitInterval)
  exact aleph0_lt_continuum.not_ge (mk_unitInterval ▸ mk_le_aleph0_iff.mpr hc)

/-- The supercontinuum power of the naturals does not have countable spread. -/
theorem NaturalsSupercontinuumPower.not_countableSpread :
    ¬CountableSpread NaturalsSupercontinuumPower := by
  intro h
  have hc : Countable (Set unitInterval) := countable_of_countableSpread_power (X := ℕ)
  have hu := NaturalsSupercontinuumPower.singletonEmbedding.injective.countable
  exact aleph0_lt_continuum.not_ge (mk_unitInterval ▸ mk_le_aleph0_iff.mpr hu)

/-- The isolated layer of Solomon's scattered space is a copy of the underlying set of
the real open unit interval. -/
theorem SolomonScattered.not_countableSpread : ¬CountableSpread SolomonScattered := by
  intro h
  let f : SolomonInterval → SolomonScattered := SolomonSystem.Space.isolated
  have hc := CountableSpread.countable_index f (fun i ↦ {f i})
    (fun i ↦ SolomonSystem.Space.isOpen_singleton_isolated i) (fun i j ↦ by simp [f, eq_comm])
  exact aleph0_lt_continuum.not_ge
    (mk_Ioo_real (zero_lt_one : (0 : ℝ) < 1) ▸ mk_le_aleph0_iff.mpr hc)

end TopologyByExample
