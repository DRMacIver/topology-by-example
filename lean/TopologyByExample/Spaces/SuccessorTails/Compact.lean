/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOneEventualSuccessors
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Compact traces in the successor-tail topology on the countable ordinals

This extends the module `OmegaOneEventualSuccessors` by Deklan Webster, which defines the
topology and proves that compact sets are bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaOneEventualSuccessors

noncomputable section

open Cardinal

/-- Keep track of the underlying ordinal without identifying the two topologies. -/
def toOrder : Space ≃ OmegaOne where
  toFun := toO
  invFun := ofO
  left_inv _ := rfl
  right_inv _ := rfl

instance : Uncountable Space := toOrder.symm.injective.uncountable

theorem size : #Space = ℵ₁ := by
  rw [mk_congr toOrder]
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [mk_toType, Ordinal.card_omega]

theorem continuous_ofO : Continuous ofO :=
  continuous_def.mpr fun _ ↦ isOpenOrd

theorem tail_open (α : OmegaOne) : IsOpen (toO ⁻¹' Ioi α) :=
  ⟨isOpen_Ioi, fun _ ↦ ⟨α, fun _ hz _ ↦ hz⟩⟩

theorem closed_Iic (α : OmegaOne) : IsClosed (toO ⁻¹' Iic α) := by
  rw [← isOpen_compl_iff, ← preimage_compl, compl_Iic]
  exact tail_open _

theorem small {K : Set Space} (hK : IsCompact K) : K.Countable := by
  obtain ⟨γ, hγ⟩ := bounded hK
  have he : K ⊆ ofO '' Iic γ := by
    intro x hx
    exact ⟨toO x, hγ x hx, rfl⟩
  exact (OmegaOne.countable_Iic γ).image ofO |>.mono he

theorem compact_countable : CompactSetsCountable Space := fun _ ↦ small

theorem omega_bounded (A : Set Space) (h : A.Countable) : IsCompact (closure A) := by
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (h.image toO)
  have he : toO ⁻¹' Iic γ = ofO '' Iic γ := by
    ext x
    exact ⟨fun hx ↦ ⟨_, hx, rfl⟩, by rintro ⟨y, hy, rfl⟩; exact hy⟩
  have hc : IsCompact (toO ⁻¹' Iic γ) := by
    rw [he]
    exact (OmegaOne.isCompact_Iic _).image continuous_ofO
  exact hc.of_isClosed_subset isClosed_closure
    (closure_minimal (fun x hx ↦ hγ (mem_image_of_mem _ hx)) (closed_Iic _))

/-- On each compact subspace the underlying order topology is recovered. -/
theorem continuousOn_toO {K : Set Space} (hK : IsCompact K) : ContinuousOn toO K := by
  obtain ⟨γ, hγ⟩ := bounded hK
  refine continuousOn_iff.mpr fun x _ V hv hx ↦ ?_
  refine ⟨toO ⁻¹' (V ∪ Ioi γ), goodUnionIoi hv γ, Or.inl hx, ?_⟩
  exact fun y hy ↦ hy.1.resolve_right (not_lt.mpr (hγ y hy.2))

theorem punctiform : PunctiformSpace Space := by
  refine ⟨fun K hK hp x hx y hy ↦ toOrder.injective ?_⟩
  exact (hp.image _ (continuousOn_toO hK)).subsingleton
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

theorem not_compact : ¬CompactSpace Space :=
  fun _ ↦ not_countable_univ (α := Space) (small isCompact_univ)

/-- A single removed successor leaves a countably compact, nonclosed subspace. -/
theorem not_stronglyKC : ¬StronglyKCSpace Space := by
  intro h
  let α : OmegaOne := Order.succ ⊥
  have hc : IsCountablyCompact ({α}ᶜ : Set OmegaOne) :=
    (isOpenSingletonSucc _).isClosed_compl.isCountablyCompact
  have he : ofO '' ({α}ᶜ : Set OmegaOne) = {ofO α}ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact hy
    · exact fun hx ↦ ⟨toO x, hx, rfl⟩
  have ho := (StronglyKCSpace.out _ (hc.image continuous_ofO)).isOpen_compl
  rw [he, compl_compl] at ho
  obtain ⟨γ, hγ⟩ := ho.2 ⟨α, rfl⟩
  have hh : Order.succ (max α γ) = α :=
    hγ _ ((le_max_right _ _).trans_lt (Order.lt_succ _)) ⟨_, rfl⟩
  exact ((le_max_left α γ).trans_lt (Order.lt_succ _)).ne' hh

end

end TopologyByExample.OmegaOneEventualSuccessors
