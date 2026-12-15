/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCPlus
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ordinal levels of scattered spaces

The scattered interval has continuum many isolated points in its bottom
level. In an open cover, each level admits a finite subcover by compactness
of the ordinary interval, applied to neighbourhoods one level up.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

theorem mk_twoCopiesAlex : #OmegaOneTwoCopiesAlexSpace = ℵ₁ := by
  let e : OmegaOneTwoCopiesAlexSpace ≃ OmegaOne × Bool :=
    ⟨fun p ↦ p.val, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_id, lift_id, mk_omegaOne]
  exact mul_eq_left aleph0_lt_aleph_one.le (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
    (mk_ne_zero_iff.mpr inferInstance)

theorem cellularity_scatteredInterval : 𝔠 ≤ cellularity ScatteredOmegaOneInterval := by
  rw [← mk_unitInterval]
  refine mk_le_cellularity_of_isolated (f := fun t ↦ (⟨t, ⊥⟩ : ScatteredOmegaOneInterval))
    (fun _ _ h ↦ congrArg ScatteredOmegaOneInterval.coord h) fun t ↦ ?_
  simpa using ScatteredOmegaOneInterval.isOpen_singleton_union_lt t ⊥

theorem lindelofDegree_scatteredInterval : lindelofDegree ScatteredOmegaOneInterval ≤ ℵ₁ := by
  rw [lindelofDegree_le_iff aleph0_lt_aleph_one.le]
  intro U ho hu
  have layer (α : OmegaOne) : ∃ A : Set (Set ScatteredOmegaOneInterval), A ⊆ U ∧
      A.Countable ∧ ∀ t, (⟨t, α⟩ : ScatteredOmegaOneInterval) ∈ ⋃₀ A := by
    have hex (t : unitInterval) : ∃ W ∈ U, ∃ V : Set unitInterval, IsOpen V ∧ t ∈ V ∧
        ∀ s ∈ V, (⟨s, α⟩ : ScatteredOmegaOneInterval) ∈ W := by
      obtain ⟨W, hw, ht⟩ := mem_sUnion.mp
        (show (⟨t, Order.succ α⟩ : ScatteredOmegaOneInterval) ∈ ⋃₀ U by rw [hu]; trivial)
      obtain ⟨V, hv, ht, hs⟩ := (ScatteredOmegaOneInterval.isOpen_iff.mp (ho W hw)).2
        t (Order.succ α) ht (bot_le.trans_lt (Order.lt_succ α))
      exact ⟨W, hw, V, hv, ht, fun s h ↦ hs s h α (Order.lt_succ α)⟩
    choose W hw V hv ht hs using hex
    obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover V hv
      (fun t _ ↦ mem_iUnion.mpr ⟨t, ht t⟩)
    refine ⟨W '' ↑F, image_subset_iff.mpr (fun t _ ↦ hw t),
      (F.finite_toSet.image W).countable, fun t ↦ ?_⟩
    obtain ⟨s, hsf, hts⟩ := mem_iUnion₂.mp (hF (mem_univ t))
    exact mem_sUnion.mpr ⟨W s, mem_image_of_mem _ hsf, hs s t hts⟩
  choose A hs hc ha using layer
  refine ⟨⋃ α, A α, iUnion_subset hs, (mk_iUnion_le _).trans ?_, eq_univ_of_forall ?_⟩
  · exact (mul_le_mul' mk_omegaOne.le (ciSup_le' fun α ↦
      (le_aleph0_iff_set_countable.mpr (hc α)).trans aleph0_lt_aleph_one.le)).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le)
  · rintro ⟨t, α⟩
    exact sUnion_mono (subset_iUnion A α) (ha α t)

private theorem lindelofDegree_scatteredExtension {X I : Type} [TopologicalSpace X]
    [TopologicalSpace I] [DiscreteTopology I] [Countable I]
    {f : ScatteredOmegaOneInterval → X} {g : I → X} (hf : Continuous f)
    (hs : Function.Surjective (Sum.elim f g)) : lindelofDegree X ≤ ℵ₁ := by
  refine (lindelofDegree_le_of_continuous_surjective
    (hf.sumElim continuous_of_discreteTopology) hs).trans ?_
  rw [lindelofDegree_sum]
  exact max_le lindelofDegree_scatteredInterval
    ((lindelofDegree_le_card _).trans (max_le aleph0_lt_aleph_one.le
      (mk_le_aleph0.trans aleph0_lt_aleph_one.le)))

open ScatteredOmegaOneDoubleTop in
theorem cellularity_scatteredDoubleTop : 𝔠 ≤ cellularity ScatteredOmegaOneDoubleTop := by
  refine cellularity_scatteredInterval.trans (cellularity_le_of_openEmbedding
    (IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_base base_injective ?_))
  intro U hU
  refine ⟨?_, fun _ ⟨_, _, h⟩ ↦ by cases h⟩
  rwa [preimage_image_eq U base_injective]

open ScatteredOmegaOneDoubleTop in
theorem lindelofDegree_scatteredDoubleTop : lindelofDegree ScatteredOmegaOneDoubleTop ≤ ℵ₁ := by
  refine lindelofDegree_scatteredExtension (g := top) continuous_base ?_
  rintro (x | b)
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr b, rfl⟩

open ScatteredOmegaOneNatTail in
theorem cellularity_scatteredNatTail : 𝔠 ≤ cellularity ScatteredOmegaOneNatTail :=
  cellularity_scatteredInterval.trans (cellularity_le_of_openEmbedding isOpenEmbedding_base)

open ScatteredOmegaOneNatTail in
theorem lindelofDegree_scatteredNatTail : lindelofDegree ScatteredOmegaOneNatTail ≤ ℵ₁ := by
  refine lindelofDegree_scatteredExtension (g := tail) continuous_base ?_
  rintro (x | n)
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr n, rfl⟩

assert_standard_axioms mk_twoCopiesAlex
assert_standard_axioms cellularity_scatteredDoubleTop
assert_standard_axioms lindelofDegree_scatteredDoubleTop
assert_standard_axioms cellularity_scatteredNatTail
assert_standard_axioms lindelofDegree_scatteredNatTail

end TopologyByExample.Cardinals.Standard
