/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.Tauto

/-!
# Pasting hereditarily unicoherent pieces

Two closed pieces meeting in at most one point preserve hereditary
unicoherence under union. We also treat closed arcs and degenerate arcs
uniformly as injective images of compact subsets of an ordered space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.DendroidPasting


variable {X : Type*} [TopologicalSpace X] {A B K L : Set X}

private theorem not_separated (ha : IsClosed A) (hb : IsClosed B)
    (hp : IsPreconnected K) (hk : K ⊆ A ∪ B) {U V : Set X}
    (hu : IsClosed U) (hv : IsClosed V) (hc : K ∩ A ⊆ U ∪ V)
    (hx : (K ∩ A ∩ U).Nonempty) (hy : (K ∩ A ∩ V).Nonempty)
    (hn : ¬ (K ∩ A ∩ B ∩ V).Nonempty) :
    (K ∩ A ∩ (U ∩ V)).Nonempty := by
  obtain ⟨x, ⟨hxk, hxa⟩, hxu⟩ := hx
  obtain ⟨y, ⟨hyk, hya⟩, hyv⟩ := hy
  have sub : K ⊆ (A ∩ U ∪ B) ∪ (A ∩ V) := by
    intro z hz
    rcases hk hz with h | h
    · exact (hc ⟨hz, h⟩).elim (fun u => .inl (.inl ⟨h, u⟩)) fun v => .inr ⟨h, v⟩
    exact .inl (.inr h)
  obtain ⟨z, hzk, hzl, hza, hzv⟩ :=
    isPreconnected_closed_iff.mp hp _ _ ((ha.inter hu).union hb) (ha.inter hv) sub
      ⟨x, hxk, .inl ⟨hxa, hxu⟩⟩ ⟨y, hyk, hya, hyv⟩
  rcases hzl with hz | hz
  · exact ⟨z, ⟨hzk, hza⟩, hz.2, hzv⟩
  exact (hn ⟨z, ⟨⟨hzk, hza⟩, hz⟩, hzv⟩).elim

/-- Cutting a connected set along two closed pieces with at most one
point in common leaves a connected part on either side, possibly empty. -/
theorem cut (ha : IsClosed A) (hb : IsClosed B) (hi : (A ∩ B).Subsingleton)
    (hp : IsPreconnected K) (hk : K ⊆ A ∪ B) : IsPreconnected (K ∩ A) := by
  refine isPreconnected_closed_iff.mpr fun U V hu hv hc hx hy => ?_
  by_cases hn : (K ∩ A ∩ B ∩ V).Nonempty
  · by_cases hm : (K ∩ A ∩ B ∩ U).Nonempty
    · obtain ⟨x, ⟨⟨hxk, hxa⟩, hxb⟩, hxu⟩ := hm
      obtain ⟨y, ⟨⟨-, hya⟩, hyb⟩, hyv⟩ := hn
      have he := hi (show x ∈ A ∩ B from ⟨hxa, hxb⟩) ⟨hya, hyb⟩
      exact ⟨x, ⟨hxk, hxa⟩, hxu, he.symm ▸ hyv⟩
    rw [inter_comm U V]
    exact not_separated ha hb hp hk hv hu (hc.trans_eq (union_comm ..)) hy hx hm
  exact not_separated ha hb hp hk hu hv hc hx hy hn

/-- Relative hereditary unicoherence in the ambient space. -/
def UnicoherentIn (S : Set X) : Prop :=
  ∀ K L : Set X, K ⊆ S → L ⊆ S → IsCompact K → IsPreconnected K →
    IsCompact L → IsPreconnected L → IsPreconnected (K ∩ L)

/-- The union of two closed hereditarily unicoherent subsets meeting in at
most one point is hereditarily unicoherent. -/
theorem UnicoherentIn.union (ha : UnicoherentIn A) (hb : UnicoherentIn B)
    (hca : IsClosed A) (hcb : IsClosed B) (hi : (A ∩ B).Subsingleton) :
    UnicoherentIn (A ∪ B) := by
  intro K L hk hl hck hpk hcl hpl
  have h1 : IsPreconnected (K ∩ L ∩ A) := by
    rw [show K ∩ L ∩ A = (K ∩ A) ∩ (L ∩ A) by ext; simp; tauto]
    exact ha _ _ inter_subset_right inter_subset_right (hck.inter_right hca)
      (cut hca hcb hi hpk hk) (hcl.inter_right hca) (cut hca hcb hi hpl hl)
  have h2 : IsPreconnected (K ∩ L ∩ B) := by
    rw [show K ∩ L ∩ B = (K ∩ B) ∩ (L ∩ B) by ext; simp; tauto]
    have hi' : (B ∩ A).Subsingleton := inter_comm A B ▸ hi
    exact hb _ _ inter_subset_right inter_subset_right (hck.inter_right hcb)
      (cut hcb hca hi' hpk (hk.trans_eq (union_comm ..))) (hcl.inter_right hcb)
      (cut hcb hca hi' hpl (hl.trans_eq (union_comm ..)))
  by_cases hxa : (K ∩ L ∩ A).Nonempty
  · by_cases hxb : (K ∩ L ∩ B).Nonempty
    · obtain ⟨x, ⟨hx, hx'⟩, hxa'⟩ := hxa
      obtain ⟨y, ⟨hy, hy'⟩, hyb⟩ := hxb
      obtain ⟨z, hz, hz'⟩ := isPreconnected_closed_iff.mp hpk A B hca hcb hk
        ⟨x, hx, hxa'⟩ ⟨y, hy, hyb⟩
      obtain ⟨w, hw, hw'⟩ := isPreconnected_closed_iff.mp hpl A B hca hcb hl
        ⟨x, hx', hxa'⟩ ⟨y, hy', hyb⟩
      have he := hi hz' hw'
      have hzl : z ∈ L := he.symm ▸ hw
      have hu : IsPreconnected ((K ∩ L ∩ A) ∪ (K ∩ L ∩ B)) :=
        IsPreconnected.union' ⟨z, ⟨⟨hz, hzl⟩, hz'.1⟩, ⟨hz, hzl⟩, hz'.2⟩ h1 h2
      rwa [← inter_union_distrib_left,
        inter_eq_self_of_subset_left (inter_subset_left.trans hk)] at hu
    have hs : K ∩ L ⊆ A := fun x hx => (hk hx.1).resolve_right fun h => hxb ⟨x, hx, h⟩
    rwa [inter_eq_self_of_subset_left hs] at h1
  have hs : K ∩ L ⊆ B := fun x hx => (hk hx.1).resolve_left fun h => hxa ⟨x, hx, h⟩
  rwa [inter_eq_self_of_subset_left hs] at h2

/-- In an ordered space every two connected sets have connected or
empty intersection. This persists under embeddings of compact sets. -/
theorem UnicoherentIn.ordered [T2Space X] {Y : Type*} [ConditionallyCompleteLinearOrder Y]
    [DenselyOrdered Y] [TopologicalSpace Y] [OrderTopology Y] {S : Set Y} (hs : IsCompact S)
    {f : Y → X} (hf : Continuous f) (hi : InjOn f S) : UnicoherentIn (f '' S) := by
  let g := S.domRestrict f
  have hgi : Function.Injective g := fun _ _ h => Subtype.ext (hi (Subtype.coe_prop _)
    (Subtype.coe_prop _) h)
  have hg : Continuous g := hf.comp continuous_subtypeVal
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs
  rw [← range_domRestrict]
  intro K L hk hl _ hp _ hq
  have hp' := IsInducing.subtypeVal.isPreconnected_image.mpr
    (hp.preimage_of_isClosedMap hgi hg.isClosedMap hk)
  have hq' := IsInducing.subtypeVal.isPreconnected_image.mpr
    (hq.preimage_of_isClosedMap hgi hg.isClosedMap hl)
  have hu := (hp'.ordConnected.inter hq'.ordConnected).isPreconnected
  rw [← image_inter Subtype.val_injective, ← preimage_inter,
    IsInducing.subtypeVal.isPreconnected_image] at hu
  have hsub : K ∩ L ⊆ range g := inter_subset_left.trans hk
  rwa [← image_preimage_eq_of_subset hsub, IsInducing.isPreconnected_image
    (hg.isClosedEmbedding hgi).isEmbedding.isInducing]

end TopologyByExample.DendroidPasting
