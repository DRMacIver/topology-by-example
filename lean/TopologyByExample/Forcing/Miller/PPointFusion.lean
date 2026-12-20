/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PPointRoute

/-!
# Fusion along a branching family of Miller conditions

Take the prefixes of all stems reached by following the selected
steps. Every split of the resulting tree is a reached stem, since two
paths with incomparable endpoints must have diverged at an earlier
state.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPPoint

variable {R S T C V W k r s v w : ZFSet.{u}}
  {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Prefixes of stems in the family. -/
def fusion (T C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ R ∈ C, ∃ r ∈ R, IsMillerStem R r ∧ t ⊆ r) T

/-- Each state has unboundedly many choices of next child. -/
def Branching (C : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ R ∈ C, ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ V ∈ C, E R k V

private theorem fork_bound {i j : ZFSet.{u}} (hr : r ∈ finSeqs ZFSet.omega)
    (hs : s ∈ finSeqs ZFSet.omega) (hv : v ∈ finSeqs ZFSet.omega)
    (hw : w ∈ finSeqs ZFSet.omega) (hrv : r ⊆ v) (hrw : r ⊆ w)
    (hi : snoc s i ⊆ v) (hj : snoc s j ⊆ w) (hne : i ≠ j) : r ⊆ s := by
  by_contra hn
  have hsr := (finSeqs_prefix_linear hs hr hv (fun _ hx ↦ hi (subset_snoc _ _ hx))
    hrv).resolve_right hn
  obtain ⟨-, h⟩ := exists_snoc_subset_of_ssubset hs hr hsr (fun he ↦ hn (he ▸ fun _ hx ↦ hx))
  exact hne ((snoc_index_eq_of_subset hv hi (fun _ hx ↦ hrv (h hx))).trans
    (snoc_index_eq_of_subset hw (fun _ hx ↦ hrw (h hx)) hj))

namespace Family

variable (h : Family M T C E)
include h

theorem fusion_mem : fusion T C ∈ M := by
  refine sep_mem_of_definable ?_ (h.tree h.root).1
  exact DefinablePred.bex_const trans h.internal (DefinablePred.bex trans 0
    ((DefinablePred.millerStem 1 0).and (PureDelta0.subset 2 0).toDefinablePred))

theorem mem_fusion_iff :
    v ∈ fusion T C ↔ ∃ R ∈ C, ∃ r, IsMillerStem R r ∧ v ⊆ r ∧ v ∈ finSeqs ZFSet.omega := by
  constructor
  · intro hv
    obtain ⟨ht, R, hr, r, -, hs, hv⟩ := ZFSet.mem_sep.mp hv
    exact ⟨R, hr, r, hs, hv, (h.tree h.root).2.1 ht⟩
  rintro ⟨R, hr, r, hs, hv, hf⟩
  exact ZFSet.mem_sep.mpr ⟨h.below (h.path hr) ((h.tree hr).prefix_mem hs.1 hf hv),
    R, hr, r, hs.1, hs, hv⟩

theorem stem_mem (hr : R ∈ C) (hs : IsMillerStem R r) : r ∈ fusion T C :=
  h.mem_fusion_iff.mpr ⟨R, hr, r, hs, fun _ hx ↦ hx, (h.tree hr).2.1 hs.1⟩

theorem split (hb : Branching C E) (hr : R ∈ C) (hs : IsMillerStem R r) :
    MillerSplit (fusion T C) r := by
  intro m hm
  obtain ⟨k, hk, hmk, V, hv, he⟩ := hb R hr m hm
  obtain ⟨v, ht⟩ := (h.tree hv).exists_stem
  exact ⟨k, hk, hmk, h.mem_fusion_iff.mpr ⟨V, hv, v, ht,
    (h.step he).child (h.tree hr) (h.tree hv) hs ht,
    snoc_mem_finSeqs ((h.tree hr).2.1 hs.1) hk⟩⟩

theorem fork {i j : ZFSet.{u}} (hr : r ∈ fusion T C) (hi : snoc r i ∈ fusion T C)
    (hj : snoc r j ∈ fusion T C) (hne : i ≠ j) : ∃ R ∈ C, IsMillerStem R r := by
  have hr' := (h.tree h.root).2.1 (ZFSet.mem_sep.mp hr).1
  obtain ⟨V, hv, v, hv', hvi, -⟩ := h.mem_fusion_iff.mp hi
  obtain ⟨W, hw, w, hw', hwj, -⟩ := h.mem_fusion_iff.mp hj
  have hvf := (h.tree hv).2.1 hv'.1
  have hwf := (h.tree hw).2.1 hw'.1
  rcases h.compare (h.path hv) (h.path hw) hv' hw' with p | p | ⟨R, hR, s, hs, a, b, hn, ha, hb⟩
  · have hsub := hw'.subset_of_tree_subset (h.tree hv).2.1 (h.below p) hv'
    exact (hne (snoc_index_eq_of_subset hwf (fun _ hx ↦ hsub (hvi hx)) hwj)).elim
  · have hsub := hv'.subset_of_tree_subset (h.tree hw).2.1 (h.below p) hw'
    exact (hne (snoc_index_eq_of_subset hvf hvi (fun _ hx ↦ hsub (hwj hx)))).elim
  have hsf := (h.tree hR).2.1 hs.1
  have hrs := fork_bound hr' hsf hvf hwf (fun _ hx ↦ hvi (subset_snoc _ _ hx))
    (fun _ hx ↦ hwj (subset_snoc _ _ hx)) ha hb hn
  have hsr := fork_bound hsf hr' hvf hwf (fun _ hx ↦ ha (subset_snoc _ _ hx))
    (fun _ hx ↦ hb (subset_snoc _ _ hx)) hvi hwj hne
  have he : r = s := ZFSet.ext fun _ ↦ ⟨fun hx ↦ hrs hx, fun hx ↦ hsr hx⟩
  exact ⟨R, hR, he.symm ▸ hs⟩

theorem fused (hb : Branching C E) : IsMillerTree M (fusion T C) := by
  have ht := h.tree h.root
  refine ⟨h.fusion_mem, fun _ hx ↦ ht.2.1 (ZFSet.mem_sep.mp hx).1, ?_, ?_, ?_, ?_⟩
  · obtain ⟨r, hr⟩ := ht.exists_stem
    exact h.mem_fusion_iff.mpr ⟨T, h.root, r, hr, ZFSet.empty_subset _, empty_mem_finSeqs_omega⟩
  · intro x hx y hy hxy
    obtain ⟨R, hr, r, hs, hxr, -⟩ := h.mem_fusion_iff.mp hx
    exact h.mem_fusion_iff.mpr ⟨R, hr, r, hs, fun _ hz ↦ hxr (hxy hz), hy⟩
  · intro x hx
    obtain ⟨R, hr, r, hs, hxr, -⟩ := h.mem_fusion_iff.mp hx
    exact ⟨r, h.stem_mem hr hs, hxr, h.split hb hr hs⟩
  intro x hx i _ j _ hne hxi hxj
  obtain ⟨R, hr, hs⟩ := h.fork hx hxi hxj hne
  exact h.split hb hr hs

theorem cone_subset (hr : R ∈ C) (hs : IsMillerStem R r) :
    millerSubtree (fusion T C) r ⊆ R := by
  intro x hx
  obtain ⟨hx, hxr⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨V, hv, v, ht, hxv, hf⟩ := h.mem_fusion_iff.mp hx
  rcases hxr with hxr | hrx
  · exact (h.tree hr).prefix_mem hs.1 hf hxr
  exact h.below (h.follows hr hv hs ht (fun _ hz ↦ hxv (hrx hz)))
    ((h.tree hv).prefix_mem ht.1 hf hxv)

end Family

end MillerPPoint

end TopologyByExample.Forcing
