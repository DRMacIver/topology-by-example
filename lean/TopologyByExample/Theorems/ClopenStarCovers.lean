/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiscreteQuotients
public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.ProjectiveThresholds
import all TopologyByExample.Theorems.StarCountableCovers
import Mathlib.Logic.Relation

/-!
# Discrete images of strongly paracompact spaces

The components of a star-countable open cover are countable and their nonempty
unions form an open partition. Thus countability of discrete images detects the
Lindelöf property in a strongly paracompact space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Relation

namespace TopologyByExample.StronglyParacompactSpace

open StarCountableCover

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem countable_of_locallyConstant {ι : Type*} {U : ι → Set X}
    (h : StarCountableCover U)
    (hc : ∀ f : X → Set ι, IsLocallyConstant f → (range f).Countable) :
    ∃ S : Set ι, S.Countable ∧ ⋃ i ∈ S, U i = univ := by
  choose r hr using fun x : X ↦ mem_iUnion.mp (h.cover.ge (mem_univ x))
  let f (x : X) := component U (r x)
  have hf : IsLocallyConstant f := by
    refine (IsLocallyConstant.iff_exists_open _).mpr fun x ↦
      ⟨U (r x), h.isOpen _, hr x, fun y hy ↦ ?_⟩
    exact Subset.antisymm
      (fun _ h ↦ ReflTransGen.head ⟨y, hr y, hy⟩ h)
      (fun _ h ↦ ReflTransGen.head ⟨y, hy, hr y⟩ h)
  have hs : (⋃₀ range f).Countable :=
    (hc f hf).sUnion (forall_mem_range.mpr fun x ↦ h.component_countable (r x))
  refine ⟨_, hs, eq_univ_of_forall fun x ↦ ?_⟩
  exact mem_iUnion₂.mpr ⟨r x, mem_sUnion.mpr ⟨f x, mem_range_self _, ReflTransGen.refl⟩, hr x⟩

variable [hp : StronglyParacompactSpace X]

/-- The Lindelöf property is detected by locally constant maps. -/
theorem lindelof_iff_countable_range :
    LindelofSpace X ↔ ∀ {D : Type u} (f : X → D), IsLocallyConstant f → (range f).Countable := by
  constructor
  · intro h D f hf
    let : TopologicalSpace D := ⊥
    have : DiscreteTopology D := ⟨rfl⟩
    exact (isLindelof_range hf.continuous).countable_of_discrete
  intro h
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := hp.refineCover (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  have hstar : StarCountableCover (fun v : V 0 ↦ v.val) := by
    refine ⟨fun v ↦ (hv 0).isOpen _ v.property, sUnion_eq_iUnion.symm.trans (hv 0).cover, ?_⟩
    intro v
    refine ((hs _ v.property).countable.preimage Subtype.val_injective).mono ?_
    exact fun w hw ↦ ⟨w.property, hw⟩
  obtain ⟨S, hS, hcov⟩ := countable_of_locallyConstant hstar h
  have sub (v : V 0) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv 0).refines _ v.property
    exact ⟨i, hi⟩
  choose i hi using sub
  refine ⟨i '' S, hS.image i, fun x hx ↦ ?_⟩
  obtain ⟨v, hvS, hxv⟩ := mem_iUnion₂.mp (hcov.ge hx)
  exact mem_iUnion₂.mpr ⟨i v, mem_image_of_mem i hvS, hi v hxv⟩

/-- Countably many clopen sets suffice, since discrete images are then finite. -/
theorem lindelof_of_countablyManyClopenSets [CountablyManyClopenSets X] : LindelofSpace X :=
  lindelof_iff_countable_range.mpr fun _ hf ↦ (CountablyManyClopenSets.finite_range hf).countable

/-- A discrete image retains projective σ-compactness, hence is countable. -/
theorem lindelof_of_projectivelySigmaCompact (h : ProjectivelySigmaCompact X) :
    LindelofSpace X := by
  apply lindelof_iff_countable_range.mpr
  intro D f hf
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  exact countable_coe_iff.mp (ProjectivelySigmaCompact.countable_of_discrete
    (h.image hf.continuous.rangeFactorization rangeFactorization_surjective))

/-- Every pseudocompact strongly paracompact space is Lindelöf. -/
theorem lindelof_of_pseudocompact [PseudocompactSpace X] : LindelofSpace X :=
  lindelof_of_projectivelySigmaCompact ProjectivelySigmaCompact.of_pseudocompact

/-- Every functionally countable strongly paracompact space is Lindelöf. -/
theorem lindelof_of_functionallyCountable (h : FunctionallyCountable X) : LindelofSpace X :=
  lindelof_of_projectivelySigmaCompact h.projectivelySigmaCompact

end TopologyByExample.StronglyParacompactSpace
