/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.ContractibleOrder
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.Metacompactness

/-!
# Solutions to 18 frontier problems on path-connected and contractible LOTS

Every path-connected or locally arc-connected linearly ordered topological space (LOTS) is
first-countable (hence sequential), and every contractible LOTS is σ-compact, locally compact,
separable, second-countable, metrizable, completely metrizable, Lindelöf, paracompact, hereditarily
paracompact, metacompact, perfectly normal, realcompact, submetrizable, CCC, of weight at most `𝔠`,
and of cardinality at most `2 ^ 𝔠`. This refutes 18 frontier open problems in ZFC:
`TBE-OP-7203`, `7207`, `7497`, `7818`, `8199`, `8217`, `8416`, `8624`, `8723`, `8875`, `8911`,
`8984`, `9018`, `9022`, `9611`, `9612`, `9750`, and `9973`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpContractibleOrder

private theorem ccc_of_separable {X : Type*} [TopologicalSpace X] [SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hdisj
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have hpick : ∀ s ∈ S, ∃ d ∈ D, d ∈ s := fun s hs ↦ by
    obtain ⟨d, hds, hdD⟩ := hDd.inter_open_nonempty s (hS s hs).1 (hS s hs).2
    exact ⟨d, hdD, hds⟩
  let f : S → D := fun s ↦ ⟨(hpick s.val s.property).choose, (hpick s.val s.property).choose_spec.1⟩
  have hfinj : Function.Injective f := by
    intro s1 s2 heq
    by_contra hne
    have hdisj12 : Disjoint s1.val s2.val :=
      hdisj s1.property s2.property (fun h ↦ hne (Subtype.ext h))
    have hmem1 : (f s1).val ∈ s1.val := (hpick s1.val s1.property).choose_spec.2
    have hmem2 : (f s1).val ∈ s2.val := by
      rw [heq]; exact (hpick s2.val s2.property).choose_spec.2
    exact Set.disjoint_left.mp hdisj12 hmem1 hmem2
  have : Countable D := hDc.to_subtype
  have : Countable S := Function.Injective.countable hfinj
  exact Set.to_countable S

private theorem card_le_two_pow_continuum_of_secondCountable_t0 {X : Type}
    [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  obtain ⟨B, hBc, hBgen⟩ := SecondCountableTopology.is_open_generated_countable (α := X)
  let f : X → Set B := fun x ↦ {b : B | x ∈ b.val}
  have hfinj : Function.Injective f := by
    intro x y hxy
    apply Inseparable.eq
    rw [inseparable_iff_forall_isOpen]
    intro U hU
    rw [hBgen] at hU
    induction hU with
    | basic s hs =>
      have hmem : (⟨s, hs⟩ : B) ∈ f x ↔ (⟨s, hs⟩ : B) ∈ f y := by rw [hxy]
      exact hmem
    | univ => simp
    | inter _ _ _ _ ih1 ih2 => simp [ih1, ih2]
    | sUnion _ _ ih =>
      simp only [mem_sUnion]
      exact exists_congr fun t ↦ and_congr_right fun ht ↦ ih t ht
  have hle1 : Cardinal.mk X ≤ Cardinal.mk (Set B) := Cardinal.mk_le_of_injective hfinj
  have hBcard : Cardinal.mk B ≤ Cardinal.aleph0 := Cardinal.le_aleph0_iff_set_countable.mpr hBc
  have hle2 : Cardinal.mk (Set B) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_set, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) hBcard
  exact hle1.trans (hle2.trans (Cardinal.cantor Cardinal.continuum).le)

private theorem weightAtMostContinuum_of_secondCountable {X : Type*}
    [TopologicalSpace X] [SecondCountableTopology X] : WeightAtMostContinuum X := by
  obtain ⟨B, hBc, _, hBbasis⟩ := exists_countable_basis X
  refine ⟨B, hBbasis, ?_⟩
  exact (Cardinal.le_aleph0_iff_set_countable.mpr hBc).trans Cardinal.aleph0_le_continuum

/-- Refutation of `TBE-OP-7203`: every locally arc-connected LOTS is first-countable, hence
sequential. -/
theorem not_curated100Frontier7203 : ¬ Curated100Frontier7203 := by
  rintro ⟨X, _, ⟨o, ho⟩, hLA, hnot⟩
  have : FirstCountableTopology X :=
    @firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology X _ o ho inferInstance
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7207`: every arc-connected LOTS is path-preconnected, hence
first-countable, hence sequential. -/
theorem not_curated100Frontier7207 : ¬ Curated100Frontier7207 := by
  rintro ⟨X, _, hA, ⟨o, ho⟩, hnot⟩
  have : FirstCountableTopology X :=
    @firstCountableTopology_of_pathPreconnected_orderTopology X _ o ho inferInstance
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7497`: every contractible LOTS is first-countable, hence sequential. -/
theorem not_curated100Frontier7497 : ¬ Curated100Frontier7497 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : PathPreconnectedSpace X := ⟨PathConnectedSpace.joined⟩
  have : FirstCountableTopology X :=
    @firstCountableTopology_of_pathPreconnected_orderTopology X _ o ho _
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7818`: every contractible LOTS is second-countable. -/
theorem not_curated100Frontier7818 : ¬ Curated100Frontier7818 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC)

/-- Refutation of `TBE-OP-8199`: every contractible LOTS is metrizable, hence paracompact. -/
theorem not_curated100Frontier8199 : ¬ Curated100Frontier8199 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8217`: every contractible LOTS is separable, hence CCC. -/
theorem not_curated100Frontier8217 : ¬ Curated100Frontier8217 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SeparableSpace X :=
    @separableSpace_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot ccc_of_separable

/-- Refutation of `TBE-OP-8416`: every contractible LOTS is metrizable. -/
theorem not_curated100Frontier8416 : ¬ Curated100Frontier8416 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot (metrizableSpace_of_t3_secondCountable X)

/-- Refutation of `TBE-OP-8624`: every contractible LOTS is metrizable, hence perfectly normal. -/
theorem not_curated100Frontier8624 : ¬ Curated100Frontier8624 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8723`: every contractible LOTS is paracompact, hence metacompact. -/
theorem not_curated100Frontier8723 : ¬ Curated100Frontier8723 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8875`: every contractible LOTS is metrizable, hence hereditarily
paracompact. -/
theorem not_curated100Frontier8875 : ¬ Curated100Frontier8875 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  exact hnot ⟨fun _ ↦ inferInstance⟩

/-- Refutation of `TBE-OP-8911`: every contractible LOTS is second-countable, hence Lindelöf. -/
theorem not_curated100Frontier8911 : ¬ Curated100Frontier8911 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8984`: every contractible LOTS is completely metrizable. -/
theorem not_curated100Frontier8984 : ¬ Curated100Frontier8984 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology X _ o ho hC)

/-- Refutation of `TBE-OP-9018`: every contractible LOTS is σ-compact and locally compact. -/
theorem not_curated100Frontier9018 : ¬ Curated100Frontier9018 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SigmaCompactSpace X :=
    @sigmaCompactSpace_of_contractibleSpace_orderTopology X _ o ho hC
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot ⟨inferInstance, inferInstance⟩

/-- Refutation of `TBE-OP-9022`: every contractible LOTS is second-countable Hausdorff, hence has
cardinality at most `2 ^ 𝔠`. -/
theorem not_curated100Frontier9022 : ¬ Curated100Frontier9022 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot card_le_two_pow_continuum_of_secondCountable_t0

/-- Refutation of `TBE-OP-9611`: every contractible LOTS is σ-compact. -/
theorem not_curated100Frontier9611 : ¬ Curated100Frontier9611 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@sigmaCompactSpace_of_contractibleSpace_orderTopology X _ o ho hC)

/-- Refutation of `TBE-OP-9612`: every contractible LOTS is second-countable, hence has weight at
most `𝔠`. -/
theorem not_curated100Frontier9612 : ¬ Curated100Frontier9612 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot weightAtMostContinuum_of_secondCountable

/-- Refutation of `TBE-OP-9750`: every contractible LOTS is Lindelöf Tychonoff, hence
realcompact. -/
theorem not_curated100Frontier9750 : ¬ Curated100Frontier9750 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot realcompactSpace_of_lindelofSpace

/-- Refutation of `TBE-OP-9973`: every contractible LOTS is metrizable, hence submetrizable. -/
theorem not_curated100Frontier9973 : ¬ Curated100Frontier9973 := by
  rintro ⟨X, τ, hC, ⟨o, ho⟩, hnot⟩
  have : SecondCountableTopology X :=
    @secondCountableTopology_of_contractibleSpace_orderTopology X _ o ho hC
  exact hnot ⟨τ, le_rfl, metrizableSpace_of_t3_secondCountable X⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpContractibleOrder
