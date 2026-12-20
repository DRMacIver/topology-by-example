/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCosetsProduct

/-!
# Closed subgroups of countable index

For a first countable subgroup, a countable base in the subgroup gives a
countable local base modulo inverse images under the coset projection. If the
subgroup is closed and the index is countable, continuous partial sections
over closed parts of the coset space extend. Neither compactness nor
normality is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace Topology Filter

namespace TopologyByExample.DispersionCosets

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem control {X : Type*} [TopologicalSpace X] {W : Set X} {f : G → X}
    (hf : Continuous f) (hw : W ∈ 𝓝 (f 1)) (x : G) :
    ∃ B ∈ 𝓝 x, ∀ a ∈ B, ∀ b ∈ B, f (a⁻¹ * b) ∈ W := by
  have h : (fun p : G × G ↦ f (p.1⁻¹ * p.2)) ⁻¹' W ∈ 𝓝 (x, x) :=
    (hf.comp (continuous_fst.inv.mul continuous_snd)).continuousAt.preimage_mem_nhds
      (by simpa using hw)
  rw [nhds_prod_eq] at h
  obtain ⟨L, hL, R, hR, hsub⟩ := mem_prod_iff.mp h
  exact ⟨L ∩ R, inter_mem hL hR, fun a ha b hb ↦ hsub (show (a, b) ∈ L ×ˢ R from
    ⟨ha.1, hb.2⟩)⟩

/-- The left coset space of any subgroup of a topological group is regular. -/
theorem regular_cosets (H : Subgroup G) : RegularSpace (G ⧸ H) := by
  let q : G → G ⧸ H := QuotientGroup.mk
  have hq : Continuous q := QuotientGroup.continuous_mk
  have ho : IsOpenMap q := QuotientGroup.isOpenMap_coe
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro y W hw
  obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective y
  obtain ⟨U, hu, hU⟩ := control (f := fun a ↦ q (a * x))
    (hq.comp (continuous_id.mul continuous_const)) (W := W) (by simpa using hw) 1
  have h (z : G) : q '' ((· * z) '' U) ∈ 𝓝 (q z) :=
    ho.image_mem_nhds (by simpa using (isOpenMap_mul_right z).image_mem_nhds hu)
  refine ⟨_, mem_of_superset (h x) subset_closure, isClosed_closure, ?_⟩
  intro t ht
  obtain ⟨z, rfl⟩ := QuotientGroup.mk_surjective t
  obtain ⟨_, ⟨_, ⟨a, ha, rfl⟩, rfl⟩, _, ⟨b, hb, rfl⟩, he⟩ :=
    mem_closure_iff_nhds.mp ht _ (h z)
  have hh := congrArg (fun u : G ⧸ H ↦ a⁻¹ • u) he
  change q (a⁻¹ * (b * x)) = q (a⁻¹ * (a * z)) at hh
  rw [inv_mul_cancel_left, ← mul_assoc] at hh
  change q z ∈ W
  rw [← hh]
  exact hU a ha b hb

/-- Neighbourhoods in the subgroup control the topology in the total space
once inverse images of neighbourhoods in the quotient are allowed. -/
theorem relative_basis_of_subgroup (H : Subgroup G) [FirstCountableTopology H] (x : G) :
    ∃ B : ℕ → Set G, (∀ i, B i ∈ 𝓝 x) ∧ ∀ W ∈ 𝓝 x,
      ∃ i, ∃ V ∈ 𝓝 (x : G ⧸ H), B i ∩ (QuotientGroup.mk : G → G ⧸ H) ⁻¹' V ⊆ W := by
  let q : G → G ⧸ H := QuotientGroup.mk
  obtain ⟨U, hU, hu⟩ := (nhds_basis_opens (1 : H)).exists_antitone_subbasis
  have lift (i : ℕ) : ∃ B ∈ 𝓝 x, ∀ a ∈ B, ∀ b ∈ B,
      ∀ h : a⁻¹ * b ∈ H, (⟨a⁻¹ * b, h⟩ : H) ∈ U i := by
    obtain ⟨T, ht, htu⟩ := (mem_nhds_subtype (H : Set G) 1 _).mp
      ((hU i).2.mem_nhds (hU i).1)
    obtain ⟨B, hb, hB⟩ := control continuous_id ht x
    exact ⟨B, hb, fun a ha b hb' h ↦ htu (show (⟨a⁻¹ * b, h⟩ : H) ∈
      Subtype.val ⁻¹' T from hB a ha b hb')⟩
  choose B hb hB using lift
  refine ⟨B, hb, fun W hw ↦ ?_⟩
  have h : (fun p : G × G ↦ p.1 * p.2) ⁻¹' W ∈ 𝓝 (x, 1) :=
    (continuous_fst.mul continuous_snd).continuousAt.preimage_mem_nhds (by simpa using hw)
  rw [nhds_prod_eq] at h
  obtain ⟨L, hL, D, hD, hsub⟩ := mem_prod_iff.mp h
  obtain ⟨i, hi⟩ := hu.mem_iff.mp
    (show (Subtype.val : H → G) ⁻¹' D ∈ 𝓝 (1 : H) from
      continuous_subtypeVal.continuousAt.preimage_mem_nhds hD)
  have ho : IsOpenMap q := QuotientGroup.isOpenMap_coe
  refine ⟨i, _, ho.image_mem_nhds (inter_mem hL (hb i)), ?_⟩
  rintro b ⟨hbi, a, ⟨hal, hai⟩, he⟩
  have hd : a⁻¹ * b ∈ D := hi (hB i a hai b hbi (QuotientGroup.eq.mp he))
  have hmem : a * (a⁻¹ * b) ∈ W := hsub
    (show (a, a⁻¹ * b) ∈ L ×ˢ D from ⟨hal, hd⟩)
  rwa [mul_inv_cancel_left] at hmem

/-- Sections prescribed on closed parts of a countable coset space extend
if the subgroup is closed and first countable. -/
theorem extend_coset_section (H : Subgroup G) [FirstCountableTopology H] [Countable (G ⧸ H)]
    (hH : IsClosed (H : Set G)) {E : Set (G ⧸ H)} (hE : IsClosed E) {p : G ⧸ H → G}
    (hc : ContinuousOn p E) (hp : ∀ y ∈ E, (p y : G ⧸ H) = y) :
    ∃ s : C(G ⧸ H, G), (∀ y, (s y : G ⧸ H) = y) ∧ EqOn s p E := by
  have := regular_cosets H
  have : T1Space (G ⧸ H) := QuotientGroup.t1Space_iff.mpr hH
  have : ZeroDimensionalSpace (G ⧸ H) := inferInstance
  exact extend_section QuotientGroup.isOpenMap_coe QuotientGroup.mk_surjective
    (relative_basis_of_subgroup H) hE hc hp

/-- A closed first countable subgroup of countable index splits off
as a topological factor, even if it is not normal. -/
theorem product_of_closed (H : Subgroup G) [FirstCountableTopology H] [Countable (G ⧸ H)]
    (hH : IsClosed (H : Set G)) : Nonempty (G ≃ₜ H × (G ⧸ H)) := by
  have hs : Surjective (QuotientGroup.mk : G → G ⧸ H) := QuotientGroup.mk_surjective
  obtain ⟨s, h, -⟩ := extend_coset_section H hH (p := surjInv hs) isClosed_empty
    (continuousOn_empty _) (fun y _ ↦ rightInverse_surjInv hs y)
  exact product_of_section H s h

end TopologyByExample.DispersionCosets
