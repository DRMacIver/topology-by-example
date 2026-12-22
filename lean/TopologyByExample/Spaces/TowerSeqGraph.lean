/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPoint
public import TopologyByExample.Spaces.InjectiveMADCompact
public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Theorems.DenseGraphPaths

/-!
# Dense graph on a sequentially approached non-countably-tight tower compactum

Let `Base := OnePoint (FranklinRajagopalanInitial ⊕ ℕ)`, the one-point compactification of the
disjoint sum of the first `ω₁` levels of the Franklin–Rajagopalan space and `ℕ`.
Let `seed ⊆ Base` be the countable dense set consisting of the natural-number points of
`FranklinRajagopalanInitial` together with the extra copy of `ℕ`.

Every point of `Base` is the limit of a sequence in `seed`: points of `FranklinRajagopalanInitial`
have countable neighbourhood bases and lie in the closure of `natPoint`, points of `ℕ` lie in
`seed`, and the compactification point `∞` is the limit of the extra copy of `ℕ`.
Yet `Base` is not countably tight at `∞` because every countable subset of the `ω₁` index points
has compact closure inside `FranklinRajagopalanInitial`.

Consequently, `TowerSeqGraph.Space := DenseGraph seed` is a σ-compact, Lindelöf, separable,
regular Hausdorff, connected, locally path-connected (hence locally arc-connected) space with a
countable dispersion set, second category, and cardinality `𝔠` that fails countable tightness.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.FranklinRajagopalanInitial

namespace TopologyByExample.TowerSeqGraph

/-- The locally compact summand `FranklinRajagopalanInitial ⊕ ℕ`. -/
abbrev Summand : Type := FranklinRajagopalanInitial ⊕ ℕ

/-- One-point compactification of `FranklinRajagopalanInitial ⊕ ℕ`. -/
abbrev Base : Type := OnePoint Summand

/-- Countable sequentially dense seed inside `Base`. -/
def seed : Set Base :=
  range (fun n : ℕ ↦ ((Sum.inl (natPoint n) : Summand) : Base)) ∪
    range (fun n : ℕ ↦ ((Sum.inr n : Summand) : Base))

/-- The dense graph on `Base` built over `seed`. -/
abbrev Space : Type := DenseGraph seed

private theorem countable_seed : seed.Countable :=
  (countable_range _).union (countable_range _)

instance : Countable seed := countable_seed.to_subtype

instance : Nontrivial seed :=
  ⟨⟨((Sum.inr 0 : Summand) : Base), Or.inr ⟨0, rfl⟩⟩,
   ⟨((Sum.inr 1 : Summand) : Base), Or.inr ⟨1, rfl⟩⟩,
   fun h ↦ by
     have hval : ((Sum.inr 0 : Summand) : Base) = ((Sum.inr 1 : Summand) : Base) :=
       congrArg Subtype.val h
     exact Nat.zero_ne_one (Sum.inr.inj (OnePoint.coe_injective hval))⟩

private theorem dense_range_natPoint : Dense (range natPoint) := by
  intro y
  rw [mem_closure_iff]
  intro U hUo hyU
  obtain ⟨V, hVo, hVU⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hUo
  have hyV : (y : FranklinRajagopalan) ∈ V := by rw [← hVU] at hyU; exact hyU
  obtain ⟨_, ⟨hxV, n, rfl⟩⟩ :=
    mem_closure_iff.mp (FranklinRajagopalan.dense_range_nat (y : FranklinRajagopalan)) V hVo hyV
  exact ⟨natPoint n, by rw [← hVU]; exact hxV, ⟨n, rfl⟩⟩

private theorem tendsto_inr_infty :
    Tendsto (fun n : ℕ ↦ ((Sum.inr n : Summand) : Base)) atTop (𝓝 OnePoint.infty) := by
  rw [OnePoint.hasBasis_nhds_infty.tendsto_right_iff]
  rintro K ⟨_, hKc⟩
  have hfin : ((Sum.inr : ℕ → Summand) ⁻¹' K).Finite :=
    (Topology.IsClosedEmbedding.inr.isCompact_preimage hKc).finite_of_discrete
  obtain ⟨N, hN⟩ := hfin.bddAbove
  refine eventually_atTop.mpr ⟨N + 1, fun n hn ↦ ?_⟩
  refine Or.inl ⟨Sum.inr n, fun hmem ↦ ?_, rfl⟩
  have hle : n ≤ N := hN hmem
  omega

private theorem seq_dense_seed :
    ∀ x : Base, ∃ u : ℕ → seed, Tendsto (fun n ↦ (u n : Base)) atTop (𝓝 x) := by
  intro x
  induction x using OnePoint.rec with
  | infty =>
    exact ⟨fun n ↦ ⟨((Sum.inr n : Summand) : Base), Or.inr ⟨n, rfl⟩⟩, tendsto_inr_infty⟩
  | coe y =>
    cases y with
    | inl z =>
      obtain ⟨v, hv_mem, hv_tend⟩ := mem_closure_iff_seq_limit.mp (dense_range_natPoint z)
      choose k hk using hv_mem
      refine ⟨fun n ↦ ⟨((Sum.inl (natPoint (k n)) : Summand) : Base), Or.inl ⟨k n, rfl⟩⟩, ?_⟩
      have hcont : Continuous
          (fun w : FranklinRajagopalanInitial ↦ ((Sum.inl w : Summand) : Base)) :=
        OnePoint.continuous_coe.comp continuous_inl
      have ht := (hcont.tendsto z).comp hv_tend
      simpa only [Function.comp_def, hk] using ht
    | inr n =>
      exact ⟨fun _ ↦ ⟨((Sum.inr n : Summand) : Base), Or.inr ⟨n, rfl⟩⟩, tendsto_const_nhds⟩

private theorem dense_seed : Dense seed := fun x ↦ by
  obtain ⟨u, hu⟩ := seq_dense_seed x
  exact mem_closure_of_tendsto hu (Eventually.of_forall fun n ↦ (u n).property)

private theorem base_hasCountableDispersionSet : HasCountableDispersionSet Base := by
  refine ⟨{OnePoint.infty}, countable_singleton _, ?_⟩
  have htd_fr : TotallyDisconnectedSpace FranklinRajagopalanInitial := by
    have : TotallyDisconnectedSpace FranklinRajagopalan := inferInstance
    infer_instance
  have htd_sum : TotallyDisconnectedSpace Summand := inferInstance
  have hrange : ({OnePoint.infty}ᶜ : Set Base) = range ((↑) : Summand → Base) := by
    ext x
    induction x using OnePoint.rec with
    | infty => simp
    | coe y => simp
  rw [hrange]
  exact OnePoint.isOpenEmbedding_coe.isEmbedding.isTotallyDisconnected_range.mpr htd_sum

private theorem base_not_countablyTight : ¬ CountablyTightSpace Base := by
  intro hct
  let coeIdx : OmegaOne → Base := fun α ↦ ((Sum.inl (indexPoint α) : Summand) : Base)
  have hcoeIdx_inj : Function.Injective coeIdx :=
    OnePoint.coe_injective.comp (Sum.inl_injective.comp isClosedEmbedding_indexPoint.injective)
  let A : Set Base := range coeIdx
  have hinfA : (OnePoint.infty : Base) ∈ closure A := by
    rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
    rintro K ⟨_, hKc⟩
    have hKfr : IsCompact ((Sum.inl : FranklinRajagopalanInitial → Summand) ⁻¹' K) :=
      Topology.IsClosedEmbedding.inl.isCompact_preimage hKc
    have hKidx : IsCompact ((Sum.inl ⁻¹' K) ∩ range indexPoint) :=
      hKfr.inter_right isClosedEmbedding_indexPoint.isClosed_range
    have hcov : ((Sum.inl ⁻¹' K) ∩ range indexPoint) ⊆ ⋃ α : OmegaOne, downSetOf α := by
      rintro y ⟨_, α, rfl⟩
      exact mem_iUnion.mpr ⟨α, indexPoint_mem_downSetOf.mpr le_rfl⟩
    obtain ⟨F, hFcov⟩ := hKidx.elim_finite_subcover downSetOf isOpen_downSetOf hcov
    let β : OmegaOne := Order.succ (F.sup id)
    refine ⟨coeIdx β, ⟨β, rfl⟩, Or.inl ⟨Sum.inl (indexPoint β), fun hmem ↦ ?_, rfl⟩⟩
    obtain ⟨α, hαF, hβα⟩ := mem_iUnion₂.mp (hFcov ⟨hmem, ⟨β, rfl⟩⟩)
    have hle : β ≤ α := indexPoint_mem_downSetOf.mp hβα
    have hαle : α ≤ F.sup id := Finset.le_sup (f := id) hαF
    exact (Order.lt_succ (F.sup id)).not_ge (hle.trans hαle)
  obtain ⟨C, hCA, hCc, hinfC⟩ := hct.out A OnePoint.infty hinfA
  let S : Set OmegaOne := coeIdx ⁻¹' C
  have hSc : S.Countable := hCc.preimage hcoeIdx_inj
  let K : Set Summand := Sum.inl '' closure (indexPoint '' S)
  have hKk : IsCompact K := (isCompact_closure_image_indexPoint hSc).image continuous_inl
  have hKcl : IsClosed K := Topology.IsClosedEmbedding.inl.isClosedMap _ isClosed_closure
  have hnhd : (((↑) '' Kᶜ ∪ {OnePoint.infty}) : Set Base) ∈ 𝓝 OnePoint.infty :=
    OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKcl, hKk⟩
  obtain ⟨z, hz1, hzC⟩ := mem_closure_iff_nhds.mp hinfC _ hnhd
  obtain ⟨α, rfl⟩ := hCA hzC
  rcases hz1 with ⟨x, hxK, hx⟩ | hinf
  · have hxe : x = Sum.inl (indexPoint α) := OnePoint.coe_injective hx
    exact hxK (hxe ▸ ⟨indexPoint α, subset_closure ⟨α, hzC, rfl⟩, rfl⟩)
  · exact OnePoint.coe_ne_infty _ hinf

private theorem base_card_le_continuum : #Base ≤ 𝔠 := by
  have hfr : #FranklinRajagopalanInitial ≤ 𝔠 := by
    have hle : #FranklinRajagopalanInitial ≤ #(ℕ ⊕ OmegaOne) := by
      refine mk_le_of_surjective (f := fun s : ℕ ⊕ OmegaOne ↦
        match s with | .inl n => natPoint n | .inr α => indexPoint α) fun y ↦ ?_
      rcases natPoint_or_indexPoint y with ⟨n, rfl⟩ | ⟨α, rfl⟩
      · exact ⟨Sum.inl n, rfl⟩
      · exact ⟨Sum.inr α, rfl⟩
    refine hle.trans ?_
    rw [mk_sum, lift_id, lift_id, mk_nat, OrdinalCardinalities.omegaOne]
    calc ℵ₀ + ℵ₁ ≤ 𝔠 + 𝔠 := add_le_add aleph0_le_continuum aleph_one_le_continuum
      _ = 𝔠 := add_eq_self aleph0_le_continuum
  have hsum : #Summand ≤ 𝔠 := by
    rw [mk_sum, lift_id, lift_id, mk_nat]
    calc #FranklinRajagopalanInitial + ℵ₀ ≤ 𝔠 + 𝔠 := add_le_add hfr aleph0_le_continuum
      _ = 𝔠 := add_eq_self aleph0_le_continuum
  have hopt : #Base = #(Option Summand) := rfl
  rw [hopt, mk_option]
  calc #Summand + 1 ≤ 𝔠 + 1 := add_le_add hsum le_rfl
    _ = 𝔠 := add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)

instance : Nonempty Space := ⟨DenseGraph.v OnePoint.infty⟩

instance : Nontrivial Space :=
  ⟨DenseGraph.v OnePoint.infty, DenseGraph.v ((Sum.inr 0 : Summand) : Base),
    fun h ↦ OnePoint.coe_ne_infty _ (DenseGraph.v.inj h).symm⟩

instance : T1Space Space := inferInstance

instance : RegularSpace Space := inferInstance

instance : T2Space Space := inferInstance

instance : SigmaCompactSpace Space := inferInstance

instance : SeparableSpace Space :=
  have : SeparableSpace Base := ⟨seed, countable_seed, dense_seed⟩
  inferInstance

instance : ConnectedSpace Space := DenseGraph.connected dense_seed

instance : LocallyPathConnectedSpace Space := by
  refine DenseGraph.locallyPathConnected_of_seq fun U hUo x hxU ↦ ?_
  obtain ⟨u, hu⟩ := seq_dense_seed x
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu.eventually (hUo.mem_nhds hxU))
  refine ⟨fun n ↦ u (n + N), fun n ↦ hN (n + N) (Nat.le_add_left N n), ?_⟩
  exact hu.comp (tendsto_add_atTop_nat N)

instance : HasCountableDispersionSet Space :=
  have : HasCountableDispersionSet Base := base_hasCountableDispersionSet
  inferInstance

theorem not_countablyTightSpace : ¬ CountablyTightSpace Space := fun _ ↦
  base_not_countablyTight (DenseGraph.countablyTight_seed (S := seed))

theorem secondCategory : ¬ IsMeagre (Set.univ : Set Space) :=
  DenseGraph.secondCategory

theorem card : #Space = 𝔠 := by
  rw [DenseGraph.cardinality]
  exact max_eq_right base_card_le_continuum

end TopologyByExample.TowerSeqGraph
