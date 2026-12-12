/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Local compactness from coherence and first countability

Given an ultrafilter missing its limit set, we use first countability to select a
sequence converging to two specified limits but with no term a cluster point.
Coherence then forces the limit set to be directed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]


namespace CoherentFirstLocal

private theorem avoid {V U : Set X} (h : WayBelowOpen V U) (f : Ultrafilter X)
    (hmiss : ∀ x ∈ U, ¬ClusterPt x (f : Filter X)) :
    ∃ C ∈ f, IsClosed C ∧ Disjoint C V := by
  let B := {W : Set X | IsOpen W ∧ Wᶜ ∈ f}
  have hc : U ⊆ ⋃₀ B := by
    intro x hx
    have hn := hmiss x hx
    rw [clusterPt_iff_frequently] at hn
    push Not at hn
    obtain ⟨N, hN, hmiss⟩ := hn
    obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hN
    exact ⟨W, ⟨ho, hmiss.mono fun _ hn hmem ↦ hn (hw hmem)⟩, hxw⟩
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 B (fun _ h ↦ h.1) hc
  have he : ∀ᶠ x in (f : Filter X), ∀ W ∈ F, x ∉ W :=
    (eventually_all_finite hfin).mpr fun W hw ↦ (hf hw).2
  refine ⟨(⋃₀ F)ᶜ, ?_, (isOpen_sUnion fun W hw ↦ (hf hw).1).isClosed_compl,
    disjoint_left.mpr fun _ hx hy ↦ hx (hcov hy)⟩
  exact he.mono fun _ hx ⟨W, hw, hm⟩ ↦ hx W hw hm

private theorem avoid_compact {K : Set X} (h : IsCompact K) (f : Ultrafilter X)
    (hmiss : ∀ x ∈ K, ¬ClusterPt x (f : Filter X)) :
    ∃ C ∈ f, IsClosed C ∧ Disjoint C K := by
  refine avoid (V := K) ⟨subset_rfl, ?_⟩ f hmiss
  intro B ho hc
  rw [sUnion_eq_biUnion] at hc
  obtain ⟨F, hf, hfin, hcov⟩ := h.elim_finite_subcover_image (c := id) ho hc
  exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hcov⟩

private theorem diagonal [FirstCountableTopology X] {f : Ultrafilter X} {K : Set X}
    (hk : K ∈ f) (hmiss : ∀ x ∈ K, ¬ClusterPt x (f : Filter X))
    {x y : X} (hx : (f : Filter X) ≤ 𝓝 x) (hy : (f : Filter X) ≤ 𝓝 y) :
    ∃ s : ℕ → X, (∀ i, s i ∈ K) ∧ Tendsto s atTop (𝓝 x) ∧ Tendsto s atTop (𝓝 y) ∧
      ∀ i, ¬MapClusterPt (s i) atTop s := by
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  obtain ⟨V, hv⟩ := (𝓝 y).exists_antitone_basis
  let A := {S : Set X // S ∈ f}
  have choosePoint (i : ℕ) (S : A) : (S.val ∩ K ∩ (U i ∩ V i)).Nonempty := by
    have hm : S.val ∩ K ∩ (U i ∩ V i) ∈ (f : Filter X) :=
      inter_mem (inter_mem S.property hk) (inter_mem (hx (hu.mem i)) (hy (hv.mem i)))
    exact Filter.nonempty_of_mem hm
  choose p hp using choosePoint
  have avoidPoint (i : ℕ) (S : A) :
      ∃ C ∈ f, IsClosed C ∧ Disjoint C {p i S} := by
    refine avoid_compact isCompact_singleton f ?_
    rintro _ rfl
    exact hmiss _ (hp i S).1.2
  choose C hc hcl hd using avoidPoint
  let B : ℕ → A := Nat.rec ⟨univ, univ_mem⟩ fun i S ↦
    ⟨S.val ∩ C i S, inter_mem S.property (hc i S)⟩
  have hanti : Antitone (fun i ↦ (B i).val) :=
    antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  let s := fun i ↦ p i (B i)
  refine ⟨s, fun i ↦ (hp i _).1.2, hu.tendsto fun i ↦ (hp i _).2.1,
    hv.tendsto fun i ↦ (hp i _).2.2, fun i hi ↦ ?_⟩
  have hnh : (C i (B i))ᶜ ∈ 𝓝 (s i) := (hcl i _).isOpen_compl.mem_nhds fun h ↦
    disjoint_left.mp (hd i _) h (mem_singleton _)
  obtain ⟨j, hj, hji⟩ := ((mapClusterPt_iff_frequently.mp hi _ hnh).and_eventually
    (eventually_ge_atTop (i + 1))).exists
  exact hj ((show s j ∈ (B i).val ∩ C i (B i) from hanti hji (hp j (B j)).1.1).2)


/-- In a first-countable coherent space the limits of an ultrafilter are directed
whenever the limit set does not belong to the ultrafilter. -/
theorem directed_limits [FirstCountableTopology X] [CoherentSpace X] (f : Ultrafilter X)
    (hf : {p | ClusterPt p (f : Filter X)} ∉ f) :
    DirectedOn SpecLE {p | ClusterPt p (f : Filter X)} := by
  intro x hx y hy
  by_contra! hbad
  let K := saturation {x} ∩ saturation {y}
  have hk : IsCompact K := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation isCompact_singleton) (isSaturated_saturation _)
    (IsCompact.saturation isCompact_singleton) (isSaturated_saturation _)
  obtain ⟨C, hc, hcl, hd⟩ := avoid_compact hk f (by
    intro z hz h
    obtain ⟨_, rfl, hxz⟩ := mem_saturation_iff.mp hz.1
    obtain ⟨_, rfl, hyz⟩ := mem_saturation_iff.mp hz.2
    exact hbad z h hxz hyz)
  obtain ⟨s, hs, htx, hty, hmiss⟩ := diagonal
    (inter_mem hc (Ultrafilter.compl_mem_iff_notMem.mpr hf) :
      C ∩ {p | ClusterPt p (f : Filter X)}ᶜ ∈ (f : Filter X))
    (fun _ h ↦ h.2) (Ultrafilter.clusterPt_iff.mp hx) (Ultrafilter.clusterPt_iff.mp hy)
  let A := fun p ↦ saturation (insert p (range s))
  have hcomp : IsCompact (A x ∩ A y) := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation htx.isCompact_insert_range) (isSaturated_saturation _)
    (IsCompact.saturation hty.isCompact_insert_range) (isSaturated_saturation _)
  have hall (p : X) (i : ℕ) : s i ∈ A p := subset_saturation _ (Or.inr (mem_range_self i))
  obtain ⟨z, hz, hcz⟩ := (hcomp.inter_right hcl).exists_mapClusterPt (f := atTop) (u := s)
    (tendsto_principal.mpr (Eventually.of_forall fun i ↦ ⟨⟨hall x i, hall y i⟩, (hs i).1⟩))
  have above (p : X) (hp : z ∈ A p) : z ∈ saturation {p} := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), he⟩ := mem_saturation_iff.mp hp
    · exact mem_saturation_iff.mpr ⟨_, rfl, he⟩
    · exact (hmiss i (mapClusterPt_iff_frequently.mpr fun _ hu ↦
        mapClusterPt_iff_frequently.mp hcz _ ((specLE_iff_specializes.mp he) hu))).elim
  exact disjoint_left.mp hd hz.2 ⟨above x hz.1.1, above y hz.1.2⟩

/-- A first-countable coherent core-compact d-space is locally compact. -/
theorem locallyCompactSpace_of_dSpace [FirstCountableTopology X] [CoherentSpace X]
    [CoreCompactSpace X] [DSpace X] : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
    let B := {O : Set X | IsOpen O ∧ WayBelowOpen V O}
    let K := ⋂₀ B
    have hvk : V ⊆ K := fun _ hy _ h ↦ h.2.1 hy
    have hku : K ⊆ U := fun _ hy ↦ hy U ⟨ho, hw⟩
    have way (O : Set X) (h : O ∈ B) : WayBelowOpen K O := by
      obtain ⟨W, hW, hvw, hwo⟩ := CoreCompactSpace.interpolate h.1 h.2
      exact WayBelowOpen.mono (fun _ hy ↦ hy W ⟨hW, hvw⟩) hwo subset_rfl
    refine ⟨K, mem_of_superset (hv.mem_nhds hxv) hvk, hku.trans hu,
      isCompact_iff_ultrafilter_le_nhds'.mpr ?_⟩
    intro f hf
    let D := {p | ClusterPt p (f : Filter X)}
    have meet (O : Set X) (h : O ∈ B) : ∃ p ∈ O, p ∈ D := by
      by_contra! hmiss
      obtain ⟨C, hc, _, hd⟩ := avoid (way O h) f hmiss
      obtain ⟨z, hzc, hzk⟩ := Filter.nonempty_of_mem
        (inter_mem hc hf : C ∩ K ∈ (f : Filter X))
      exact disjoint_left.mp hd hzc hzk
    by_cases hd : D ∈ f
    · obtain ⟨z, hzk, hzd⟩ := Filter.nonempty_of_mem
        (inter_mem hf hd : K ∩ D ∈ (f : Filter X))
      exact ⟨z, hzk, Ultrafilter.clusterPt_iff.mp hzd⟩
    obtain ⟨p, _, hp⟩ := meet U ⟨ho, hw⟩
    obtain ⟨q, hq, hqc⟩ := DSpace.exists_lub_and_mem_closure D ⟨p, hp⟩ (directed_limits f hd)
    have hc : IsClosed D := isClosed_setOfPred_clusterPt
    rw [hc.closure_eq] at hqc
    refine ⟨q, ?_, Ultrafilter.clusterPt_iff.mp hqc⟩
    intro O hO
    obtain ⟨z, hz, hzd⟩ := meet O hO
    exact specLE_iff_forall_isOpen.mp (hq.1 z hzd) O hO.1 hz

end CoherentFirstLocal

end TopologyByExample
