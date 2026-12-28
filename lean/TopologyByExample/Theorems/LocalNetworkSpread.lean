/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.TightnessNetworkBounds
import TopologyByExample.Theorems.LocalToGlobal

/-!
# Local countable networks and countable spread

Select a cover by open neighbourhoods with countable networks in a
well-order. Points outside the earlier neighbourhoods form a locally
countable subspace, so at most ℵ₁ neighbourhoods are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.LocallyCountableNetwork

variable {X : Type*} [TopologicalSpace X] [CountableSpread X] [h : LocallyCountableNetwork X]

/-- Local separability and the countable chain condition hold in every subspace. -/
theorem hereditarilySeparable : HereditarilySeparableSpace X := by
  constructor
  intro S
  have : CountableSpread S := countableSpread_of_embedding IsEmbedding.subtypeVal
  have : LocallyCountableNetwork S := of_embedding IsEmbedding.subtypeVal
  have : LocallySeparableSpace S := separable
  have : WeaklyLindelofSpace S := WeaklyLindelofSpace.of_ccc ccc_of_countableSpread
  exact LocallySeparableSpace.separable

omit [CountableSpread X] [LocallyCountableNetwork X] in
private theorem countable_trace {U : X → Set X} (ho : ∀ x, IsOpen (U x)) (hu : ∀ x, x ∈ U x)
    {D : Set X} (hd : ∀ x ∈ D, ∀ y ∈ D, WellOrderingRel x y → y ∉ U x)
    {V : Set X} (hv : CountableNetwork V) :
    {x : D | x.val ∈ V}.Countable := by
  let S := {x : D | x.val ∈ V}
  obtain ⟨N, hc, hn⟩ := hv.out
  let f (x : S) : V := ⟨x.val.val, x.property⟩
  choose A ha hx hs using fun x : S ↦ hn (f x) _
    ((ho x.val.val).preimage continuous_subtypeVal) (hu x.val.val)
  have neq (x y : S) (hxy : WellOrderingRel x.val.val y.val.val) : A x ≠ A y := by
    intro he
    exact hd _ x.val.property _ y.val.property hxy (hs x (he.symm ▸ hx y))
  have hi : Function.Injective A := by
    intro x y he
    rcases trichotomous_of WellOrderingRel x.val.val y.val.val with h | h | h
    · exact (neq x y h he).elim
    · exact Subtype.ext (Subtype.ext h)
    exact (neq y x h he.symm).elim
  have hm := (hc.mono (range_subset_iff.mpr ha)).to_subtype
  exact countable_coe_iff.mp (Function.Injective.countable (f := rangeFactorization A)
    (rangeFactorization_injective.mpr hi))

/-- An open cover of size at most ℵ₁ by spaces with countable networks. -/
private theorem small_cover :
    ∃ (D : Set X) (U : X → Set X), #D ≤ aleph 1 ∧
      (∀ x, IsOpen (U x)) ∧ (∀ x, CountableNetwork (U x)) ∧ ∀ y, ∃ x : D, y ∈ U x := by
  choose V hv hn using h.out
  let U (x : X) := interior (V x)
  have ho (x : X) : IsOpen (U x) := isOpen_interior
  have hu (x : X) : x ∈ U x := mem_interior_iff_mem_nhds.mpr (hv x)
  have hc (x : X) : CountableNetwork (U x) := by
    have := hn x
    exact CountableNetwork.of_isInducing (IsEmbedding.inclusion interior_subset).isInducing
  have hw : WellFounded (WellOrderingRel (α := X)) := WellOrderingRel.isWellOrder.wf
  let step (x : X) (ih : ∀ y, WellOrderingRel y x → Prop) :=
    ∀ y (h : WellOrderingRel y x), ih y h → x ∉ U y
  let D := {x | hw.fix step x}
  have hd (x : X) : x ∈ D ↔ ∀ y, WellOrderingRel y x → y ∈ D → x ∉ U y :=
    Iff.of_eq (hw.fix_eq step x)
  have : CountableSpread D := countableSpread_of_embedding IsEmbedding.subtypeVal
  have : LocallyCountableSpace D := by
    constructor
    intro x
    refine ⟨Subtype.val ⁻¹' U x, ((ho x).preimage continuous_subtypeVal).mem_nhds (hu x), ?_⟩
    exact countable_trace ho hu (fun x hx y hy hxy ↦ (hd y).mp hy x hxy hx) (hc x)
  refine ⟨D, U, SatN.mk_le_aleph_one_of_countableSpread, ho, hc, fun y ↦ ?_⟩
  by_cases hy : y ∈ D
  · exact ⟨⟨y, hy⟩, hu y⟩
  rw [hd] at hy
  push Not at hy
  obtain ⟨x, -, hx, hxy⟩ := hy
  exact ⟨⟨x, hx⟩, hxy⟩

/-- Countable spread bounds the weight by the continuum under local countable networks. -/
theorem weight_of_countableSpread : WeightAtMostContinuum X := by
  obtain ⟨D, U, hd, ho, hc, hcov⟩ := small_cover (X := X)
  let A (x : D) := {B | IsOpen B ∧ B ⊆ U x}
  have ha (x : D) : #(A x) ≤ 𝔠 := by
    have := hc x
    let f (B : A x) : {V : Set (U x) | IsOpen V} :=
      ⟨_, B.property.1.preimage continuous_subtypeVal⟩
    refine (mk_le_of_injective (f := f) ?_).trans CountableNetwork.mk_isOpen_le_continuum
    intro B C he
    have hm (y : U x) : y.val ∈ B.val ↔ y.val ∈ C.val := Set.ext_iff.mp
      (congrArg Subtype.val he) y
    exact Subtype.ext (Set.ext fun y ↦ ⟨fun hy ↦ (hm ⟨y, B.property.2 hy⟩).mp hy,
      fun hy ↦ (hm ⟨y, C.property.2 hy⟩).mpr hy⟩)
  refine ⟨⋃ x, A x, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    Cardinals.mk_iUnion_le_of_bounds aleph0_le_continuum (hd.trans aleph_one_le_continuum) ha⟩
  · intro B hb
    obtain ⟨_, h⟩ := mem_iUnion.mp hb
    exact h.1
  intro y V hy hv
  obtain ⟨x, hx⟩ := hcov y
  exact ⟨V ∩ U x, mem_iUnion.mpr ⟨x, hv.inter (ho x), inter_subset_right⟩,
    ⟨hy, hx⟩, inter_subset_left⟩

end TopologyByExample.LocallyCountableNetwork
