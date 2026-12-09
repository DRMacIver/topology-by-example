/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Minimality of groups inside compact groups

Two halves of a criterion going back to R. M. Stephenson (*Minimal topological groups*,
Math. Ann. 192 (1971), 193–195; not read) for subgroups of a compact Hausdorff group, in the
generality needed for TBE-OP-1153. The special case for dense subgroups of compact abelian groups
is quoted, without proof, by D. L. Grant and W. W. Comfort, *Products and cardinal invariants of
minimal topological groups*, Canad. Math. Bull. 29 (1986), 44–49, §4, p. 47 (read). The proofs
here follow an argument proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean.

* `isMinimalGroup_of_forall_closedSubgroup`: if `f : D →* K` is an injective inducing hom into a
  compact Hausdorff group and every nontrivial closed subgroup of `K` contains `f d` for some
  `d ≠ 1`, then `D` is minimal. (If `σ` is a coarser Hausdorff group topology on `D`, the cluster
  points of `f` along the `σ`-neighbourhoods of `1` form a closed subgroup meeting the image of `f`
  only in `1`; so `1` is the only one, and compactness gives convergence.)
* `not_isMinimalGroup_of_closedSubgroup`: if `f : D →* K` is continuous with dense range and a
  nontrivial closed normal subgroup `N` of `K` meets the image of `f` only in `1`, then `D` is not
  minimal: the topology induced by `D → K ⧸ N` is a strictly coarser Hausdorff group topology.

Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1153

open Topology Filter Set Function TopologyByExample.OpenProblems

variable {D K : Type*} [Group D] [Group K] [TopologicalSpace K] [IsTopologicalGroup K]

/-- If `f : D →* K` maps into a compact group, every open set of the group topology of `D` is a
preimage of an open set of `K`, and every nontrivial closed subgroup of `K` contains a nontrivial
value of `f`, then `f` tends to `1` along the neighbourhoods of `1`. -/
theorem tendsto_one_of_forall_closedSubgroup [TopologicalSpace D] [IsTopologicalGroup D]
    [T2Space D] [CompactSpace K] (f : D →* K)
    (hopen : ∀ V : Set D, IsOpen V → ∃ O : Set K, IsOpen O ∧ f ⁻¹' O = V)
    (h : ∀ H : Subgroup K, IsClosed (H : Set K) → H ≠ ⊥ → ∃ d, d ≠ 1 ∧ f d ∈ H) :
    Tendsto f (𝓝 1) (𝓝 1) := by
  have key : ∀ a : K, MapClusterPt a (𝓝 1) f ↔ ∀ U ∈ 𝓝 (1 : D), a ∈ closure (f '' U) := by
    intro a
    simp only [MapClusterPt, mem_closure_iff_clusterPt]
    refine ⟨fun ha U hU => ha.mono (by simpa using image_mem_map hU), fun ha => ?_⟩
    rw [clusterPt_iff_forall_mem_closure]
    intro s hs
    obtain ⟨U, hU, hUs⟩ := mem_map_iff_exists_image.mp hs
    exact closure_mono hUs (mem_closure_iff_clusterPt.mpr (ha U hU))
  let M : Subgroup K :=
    { carrier := {a | ∀ U ∈ 𝓝 (1 : D), a ∈ closure (f '' U)}
      one_mem' := fun U hU => subset_closure ⟨1, mem_of_mem_nhds hU, map_one f⟩
      mul_mem' := by
        intro a b ha hb U hU
        obtain ⟨V, hV, hVV⟩ := exists_nhds_one_split hU
        refine map_mem_closure₂ continuous_mul (ha V hV) (hb V hV) ?_
        rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩
        exact ⟨u * v, hVV u hu v hv, map_mul f u v⟩
      inv_mem' := by
        intro a ha U hU
        refine map_mem_closure continuous_inv (ha _ (inv_mem_nhds_one D hU)) ?_
        rintro _ ⟨u, hu, rfl⟩
        exact ⟨u⁻¹, hu, map_inv f u⟩ }
  have hMc : IsClosed (M : Set K) := by
    have : (M : Set K) = {a | MapClusterPt a (𝓝 1) f} := by
      ext a; exact (key a).symm
    rw [this]; exact isClosed_setOfPred_clusterPt
  have hMf : ∀ d, f d ∈ M → d = 1 := by
    intro d hd
    by_contra hd1
    obtain ⟨U, V, hU, hV, h1U, hdV, hUV⟩ := t2_separation (Ne.symm hd1)
    obtain ⟨O, hO, rfl⟩ := hopen V hV
    obtain ⟨_, hxO, ⟨u, hu, rfl⟩⟩ :=
      mem_closure_iff.mp (hd U (hU.mem_nhds h1U)) O hO hdV
    exact hUV.ne_of_mem hu hxO rfl
  have hM : M = ⊥ := by
    by_contra hne
    obtain ⟨d, hd1, hdM⟩ := h M hMc hne
    exact hd1 (hMf d hdM)
  refine tendsto_nhds_of_unique_mapClusterPt fun a ha => ?_
  have : a ∈ M := (key a).mp ha
  rw [hM] at this
  exact this

/-- A Hausdorff group topology `s` that is coarser than a group topology `t` for which
`f : D →* K` is inducing equals `t`, under the hypothesis of
`tendsto_one_of_forall_closedSubgroup`. -/
theorem eq_of_forall_closedSubgroup [CompactSpace K] (f : D →* K)
    (s t : TopologicalSpace D) (hsg : @IsTopologicalGroup D s _) (hs2 : @T2Space D s)
    (htg : @IsTopologicalGroup D t _) (hf : @IsInducing D K t _ f) (hle : t ≤ s)
    (h : ∀ H : Subgroup K, IsClosed (H : Set K) → H ≠ ⊥ → ∃ d, d ≠ 1 ∧ f d ∈ H) :
    s = t := by
  have hopen : ∀ V : Set D, IsOpen[s] V → ∃ O : Set K, IsOpen O ∧ f ⁻¹' O = V := fun V hV =>
    (@IsInducing.isOpen_iff D K f _ t hf V).mp (hle V hV)
  have htend := @tendsto_one_of_forall_closedSubgroup D K _ _ _ _ s hsg hs2 _ f hopen h
  refine @IsTopologicalGroup.ext D _ s t hsg htg (le_antisymm ?_ (@nhds_mono D t s 1 hle))
  rw [@IsInducing.nhds_eq_comap D K f _ t hf 1, map_one]
  exact htend.le_comap

/-- **Minimality criterion.** Let `f : D →* K` be an injective inducing homomorphism into a
compact Hausdorff group. If every nontrivial closed subgroup of `K` contains `f d` for some
`d ≠ 1`, then `D` is a minimal group. -/
theorem isMinimalGroup_of_forall_closedSubgroup [t : TopologicalSpace D] [CompactSpace K]
    [T2Space K] (f : D →* K) (hf : IsInducing f) (hinj : Injective f)
    (h : ∀ H : Subgroup K, IsClosed (H : Set K) → H ≠ ⊥ → ∃ d, d ≠ 1 ∧ f d ∈ H) :
    IsMinimalGroup D := by
  have htg : IsTopologicalGroup D := hf.isTopologicalGroup f
  have ht2 : T2Space D := (IsEmbedding.mk hf hinj).t2Space
  exact ⟨htg, ht2, fun σ hle hσg hσ2 =>
    eq_of_forall_closedSubgroup f σ t hσg hσ2 htg hf hle h⟩

/-- **Non-minimality criterion.** Let `f : D →* K` be a continuous homomorphism with dense range
into a Hausdorff topological group. If a nontrivial closed normal subgroup `N` of `K` meets the
image of `f` only in `1`, then `D` is not a minimal group. -/
theorem not_isMinimalGroup_of_closedSubgroup [t : TopologicalSpace D] [T2Space K] (f : D →* K)
    (hc : Continuous f) (hd : DenseRange f) (N : Subgroup K) [N.Normal]
    (hN : IsClosed (N : Set K)) (hne : N ≠ ⊥) (hmeet : ∀ d, f d ∈ N → d = 1) :
    ¬ IsMinimalGroup D := by
  rintro ⟨-, -, hmin⟩
  have : IsClosed (N : Set K) := hN
  let g : D →* K ⧸ N := (QuotientGroup.mk' N).comp f
  have ginj : Injective g := by
    rw [injective_iff_map_eq_one]
    intro a ha
    exact hmeet a ((QuotientGroup.eq_one_iff _).mp ha)
  have htg' : @IsTopologicalGroup D (TopologicalSpace.induced g inferInstance) _ :=
    isTopologicalGroup_induced g
  have ht2' : @T2Space D (TopologicalSpace.induced g inferInstance) := by
    let : TopologicalSpace D := TopologicalSpace.induced g inferInstance
    exact (IsEmbedding.mk (IsInducing.induced g) ginj).t2Space
  have hle : t ≤ TopologicalSpace.induced g inferInstance :=
    (continuous_iff_le_induced (t₁ := t)).mp (QuotientGroup.continuous_mk.comp hc)
  have heq := hmin _ hle htg' ht2'
  have hnhds : @nhds D t 1 = comap g (𝓝 (g 1)) := by
    rw [← heq]; exact nhds_induced g 1
  obtain ⟨⟨a, haN⟩, ha1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hne
  have ha1' : (1 : K) ≠ a := fun h => ha1 (Subtype.ext h.symm)
  obtain ⟨U, V, hU, hV, h1U, haV, hUV⟩ := t2_separation ha1'
  have hfU : f ⁻¹' U ∈ @nhds D t 1 :=
    hc.continuousAt.preimage_mem_nhds (by rw [map_one]; exact hU.mem_nhds h1U)
  rw [hnhds] at hfU
  obtain ⟨W, hW, hWU⟩ := mem_comap.mp hfU
  have hmk : Tendsto (QuotientGroup.mk : K → K ⧸ N) (𝓝 a) (𝓝 1) := by
    have := (QuotientGroup.continuous_mk (N := N)).tendsto a
    rwa [(QuotientGroup.eq_one_iff a).mpr haN] at this
  have hW' : (QuotientGroup.mk : K → K ⧸ N) ⁻¹' W ∈ 𝓝 a := hmk (by simpa [g] using hW)
  obtain ⟨_, ⟨hxW, hxV⟩, ⟨d, rfl⟩⟩ :=
    mem_closure_iff_nhds.mp (hd a) _ (inter_mem hW' (hV.mem_nhds haV))
  have hdU : f d ∈ U := hWU (show g d ∈ W from hxW)
  exact hUV.ne_of_mem hdU hxV rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1153
