/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupFullTrapping
public import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Algebra.Group.Conj

/-!
# An open subgroup with a quotient without small subgroups

When the Hilbert cube does not embed, the compact subgroup trapping small subgroups
can be shrunk to a compact totally disconnected subgroup with the same property.
Its normalizer is open, and the quotient of the normalizer by the subgroup has an
identity neighbourhood trapping only the powers of the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {N : Subgroup G}

/-- The normalizer of a compact subgroup isolating powers is open. -/
public theorem IsolatesPowers.isOpen_normalizer (hn : IsolatesPowers N)
    (hc : IsCompact (N : Set G)) : IsOpen (Subgroup.normalizer (N : Set G) : Set G) := by
  obtain ⟨_, W, hw, hNW, ht⟩ := hn
  let S := {p : G × G | p.1 * p.2 * p.1⁻¹ ∈ W}
  have ho : IsOpen S :=
    hw.preimage ((continuous_fst.mul continuous_snd).mul continuous_fst.inv)
  have hsub : ({1} : Set G) ×ˢ (N : Set G) ⊆ S := by
    rintro ⟨a, x⟩ ⟨rfl : a = 1, hx⟩
    simpa only [S, mem_ofPred_eq, one_mul, inv_one, mul_one] using hNW hx
  obtain ⟨V, U, hv, _, hV, hU, hVU⟩ := generalized_tube_lemma isCompact_singleton hc ho hsub
  have hconj (g : G) (hg : g ∈ V) (x : G) (hx : x ∈ N) : g * x * g⁻¹ ∈ N := by
    apply ht
    intro j
    rw [conj_pow]
    exact hVU (show (g, x ^ j) ∈ V ×ˢ U from ⟨hg, hU (N.pow_mem hx j)⟩)
  have h1 := hv.mem_nhds (hV (mem_singleton (1 : G)))
  apply Subgroup.isOpen_of_mem_nhds _ (g := (1 : G))
  filter_upwards [h1, inv_mem_nhds_one G h1] with g hg hg'
  intro x
  exact ⟨hconj g hg x, fun hx ↦ by
    change x ∈ N
    simpa only [inv_inv, ← mul_assoc, inv_mul_cancel, one_mul, inv_mul_cancel_right] using
      hconj g⁻¹ hg' _ hx⟩

/-- In the normalizer quotient, the trapping neighbourhood can be chosen to be a
union of cosets of the compact kernel. -/
public theorem IsolatesPowers.noSmallPowers (hn : IsolatesPowers N)
    (hc : IsCompact (N : Set G)) :
    NoSmallPowers (Subgroup.normalizer (N : Set G) ⧸
        N.subgroupOf (Subgroup.normalizer (N : Set G))) := by
  obtain ⟨_, W, hw, hNW, ht⟩ := hn
  have hsub : ({1} : Set G) ×ˢ (N : Set G) ⊆ {p : G × G | p.1 * p.2 ∈ W} := by
    rintro ⟨a, x⟩ ⟨rfl : a = 1, hx⟩
    simpa only [mem_ofPred_eq, one_mul] using hNW hx
  obtain ⟨V, U, hv, _, hV, hU, hVU⟩ := generalized_tube_lemma isCompact_singleton hc
    (hw.preimage (continuous_fst.mul continuous_snd)) hsub
  let A := Subgroup.normalizer (N : Set G)
  let M := N.subgroupOf A
  let R := (Subtype.val : A → G) ⁻¹' V
  refine ⟨(QuotientGroup.mk : A → A ⧸ M) '' R,
    (QuotientGroup.isOpenMap_coe (N := M) R (hv.preimage continuous_subtypeVal)).mem_nhds
      ⟨1, hV (mem_singleton _), rfl⟩, ?_⟩
  intro y hy
  obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective y
  apply (QuotientGroup.eq_one_iff x).mpr
  apply ht x
  intro j
  have hmem : x ^ j ∈ (QuotientGroup.mk : A → A ⧸ M) ⁻¹'
      ((QuotientGroup.mk : A → A ⧸ M) '' R) := by
    rw [mem_preimage, QuotientGroup.mk_pow]
    exact hy j
  rw [QuotientGroup.preimage_image_mk_eq_mul] at hmem
  obtain ⟨a, ha, b, hb, he⟩ := hmem
  have he' : a.val * b.val = x.val ^ j := congrArg Subtype.val he
  rw [← he']
  exact hVU (show (a.val, b.val) ∈ V ×ˢ U from ⟨ha, hU hb⟩)

/-- If there is no Hilbert cube, some open subgroup admits a compact totally disconnected
normal subgroup with quotient having no small subgroups. -/
public theorem exists_open_normalizer [FirstCountableTopology G] [LocallyCompactSpace G]
    [T2Space G] (hno : ¬∃ f : C(ℕ → unitInterval, G), IsClosedEmbedding f) :
    ∃ N : Subgroup G, IsCompact (N : Set G) ∧ TotallyDisconnectedSpace N ∧
      IsOpen (Subgroup.normalizer (N : Set G) : Set G) ∧
      NoSmallPowers (Subgroup.normalizer (N : Set G) ⧸
        N.subgroupOf (Subgroup.normalizer (N : Set G))) := by
  obtain ⟨H, hc, U, hu, ht⟩ := exists_compact_trap (G := G)
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc
  have : FirstCountableTopology H := IsEmbedding.subtypeVal.firstCountableTopology
  have hno' : ¬∃ f : C(ℕ → unitInterval, H), IsClosedEmbedding f := by
    rintro ⟨f, hf⟩
    exact hno ⟨⟨fun x ↦ (f x).val, f.continuous.subtypeVal⟩,
      f.continuous.subtypeVal.isClosedEmbedding (Subtype.val_injective.comp hf.injective)⟩
  obtain ⟨N, hn, hsub, hd⟩ := exists_totallyDisconnected_isolatesPowers hno'
    (V := (Subtype.val : H → G) ⁻¹' interior U)
    (continuous_subtypeVal.continuousAt (interior_mem_nhds.mpr hu))
  obtain ⟨hm, W, hw, hNW, hWU, hp⟩ := lift_isolatesPowers H hc N hn hsub
  have hm' : IsolatesPowers (N.map H.subtype) := ⟨hm.isClosed, W, hw, hNW,
    fun x hx ↦ hp x (ht x fun j ↦ hWU (hx j)) hx⟩
  exact ⟨_, hm, totallyDisconnectedSpace_subtype_iff.mpr
    (IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr
      (totallyDisconnectedSpace_subtype_iff.mp hd)),
    hm'.isOpen_normalizer hm, hm'.noSmallPowers hm⟩

end TopologyByExample.LocalGroup
