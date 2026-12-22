/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Sites

/-!
# Grafting subtrees under protected Miller splits

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set of grafting sites retaining all reservations and enough
additional children to preserve each split. -/
structure MillerSites (n T I : ZFSet.{u}) : Prop where
  site : ∀ v ∈ I, MillerSite n T v
  split : ∀ u, MillerProtected n T u → MillerSplit I u
  reserve : ∀ u, MillerProtected n T u → ∀ k ∈ ZFSet.omega, MillerReserved n T u k →
    ¬ MillerBounded n (snoc u k) → snoc u k ∈ I

/-- An internal family of Miller conditions indexed by the selected sites.
Each graft refines the corresponding cone. -/
structure MillerGraft (M : Set ZFSet.{u}) [TransitiveModel M] (n T I F : ZFSet.{u}) : Prop where
  tree : IsMillerTree M T
  sites : MillerSites n T I
  internal : F ∈ M
  func : ZFSet.IsFunc I (millerP M) F
  below : ∀ v ∈ I, (millerPoset M).Le (apply F v) (millerSubtree T v)

variable {n T I F t u v R : ZFSet.{u}}

theorem millerSites_all (T : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
    MillerSites n T (ZFSet.sep (MillerSite n T) T) where
  site := fun _ hv ↦ (ZFSet.mem_sep.mp hv).2
  split := fun _ hu _ hm ↦ by
    obtain ⟨k, hk, hmk, hs⟩ := hu.sites hn hm
    exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hs.1, hs⟩⟩
  reserve := fun _ hu _ hk hr hb ↦ ZFSet.mem_sep.mpr ⟨hr.child, hu.site hk hr.child hb⟩

namespace MillerGraft

theorem piece (h : MillerGraft M n T I F) (hv : v ∈ I) : IsMillerTree M (apply F v) :=
  (millerPoset_le_iff.mp (h.below v hv)).1

theorem piece_subset (h : MillerGraft M n T I F) (hv : v ∈ I) :
    apply F v ⊆ millerSubtree T v :=
  (millerPoset_le_iff.mp (h.below v hv)).2.2

theorem piece_mem (h : MillerGraft M n T I F) (hv : v ∈ I) : v ∈ apply F v := by
  obtain ⟨t, ht, -, hsp⟩ := (h.piece hv).exists_split (h.piece hv).2.2.1
  have hm := (h.sites.site v hv).1
  have hc := h.tree.subtree hm
  have hv' : v ∈ millerSubtree T v := ZFSet.mem_sep.mpr ⟨hm, .inl fun _ hx ↦ hx⟩
  have hs := (hsp.mono (h.piece_subset hv)).above_trunk hc.2.1 (h.piece_subset hv ht) hv'
    (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
  exact (h.piece hv).prefix_mem ht (h.tree.2.1 hm) hs

theorem mem_iff (h : MillerGraft M n T I F) :
    t ∈ ZFSet.sUnion (ran F) ↔ ∃ v ∈ I, t ∈ apply F v := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨S, hs, ht⟩
    obtain ⟨v, hv⟩ := mem_ran.mp hs
    exact ⟨v, (ZFSet.pair_mem_prod.mp (h.func.1 hv)).1,
      (apply_eq_of_mem (isFunction_of_isFunc h.func) hv).symm ▸ ht⟩
  · rintro ⟨v, hv, ht⟩
    exact ⟨_, mem_ran.mpr ⟨v, pair_apply_mem (isFunction_of_isFunc h.func)
      ((dom_eq_of_isFunc h.func).symm ▸ hv)⟩, ht⟩

theorem sites_subset (h : MillerGraft M n T I F) : I ⊆ ZFSet.sUnion (ran F) :=
  fun _ hv ↦ h.mem_iff.mpr ⟨_, hv, h.piece_mem hv⟩

theorem subset (h : MillerGraft M n T I F) : ZFSet.sUnion (ran F) ⊆ T := by
  intro t ht
  obtain ⟨v, hv, hm⟩ := h.mem_iff.mp ht
  exact (ZFSet.mem_sep.mp (h.piece_subset hv hm)).1

theorem split (h : MillerGraft M n T I F) (hu : MillerProtected n T u) :
    MillerSplit (ZFSet.sUnion (ran F)) u :=
  (h.sites.split u hu).mono h.sites_subset

theorem above (h : MillerGraft M n T I F) (hv : v ∈ I) (ht : t ∈ ZFSet.sUnion (ran F))
    (hs : v ⊆ t) : t ∈ apply F v := by
  obtain ⟨w, hw, hm⟩ := h.mem_iff.mp ht
  have hv' := h.sites.site v hv
  have hw' := h.sites.site w hw
  have he : v = w := by
    rcases (ZFSet.mem_sep.mp (h.piece_subset hw hm)).2 with htw | hwt
    · exact hv'.equal_of_subset h.tree hw' (fun _ hx ↦ htw (hs hx))
    have hc := finSeqs_prefix_linear (h.tree.2.1 hv'.1) (h.tree.2.1 hw'.1)
      (h.tree.2.1 (h.subset ht)) hs hwt
    exact hc.elim (hv'.equal_of_subset h.tree hw') fun hwv ↦
      (hw'.equal_of_subset h.tree hv' hwv).symm
  exact he.symm ▸ hm

theorem union_tree (h : MillerGraft M n T I F) : IsMillerTree M (ZFSet.sUnion (ran F)) := by
  refine ⟨sUnion_mem (ran_mem h.internal), fun _ hx ↦ h.tree.2.1 (h.subset hx), ?_, ?_, ?_, ?_⟩
  · obtain ⟨u, hu⟩ := h.tree.firstSplit h.tree.2.2.1
    have hp : MillerProtected n T u :=
      ⟨∅, h.tree.2.2.1, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, hu⟩
    obtain ⟨_, -, -, hv⟩ := h.sites.split u hp _ ZFSet.omega_zero
    exact h.mem_iff.mpr ⟨_, hv, (h.piece hv).2.2.1⟩
  · intro x hx y hy hyx
    obtain ⟨v, hv, hm⟩ := h.mem_iff.mp hx
    exact h.mem_iff.mpr ⟨v, hv, (h.piece hv).prefix_mem hm hy hyx⟩
  · intro x hx
    obtain ⟨v, hv, hm⟩ := h.mem_iff.mp hx
    obtain ⟨y, hy, hxy, hsp⟩ := (h.piece hv).exists_split hm
    exact ⟨y, h.mem_iff.mpr ⟨v, hv, hy⟩, hxy,
      hsp.mono fun _ hz ↦ h.mem_iff.mpr ⟨v, hv, hz⟩⟩
  intro x hx i hi j hj hne hxi hxj
  obtain ⟨v, hv, hm⟩ := h.mem_iff.mp hx
  by_cases hs : v ⊆ x
  · have hc := (h.piece hv).split_of_two hm hi hj hne
      (h.above hv hxi (fun _ hz ↦ subset_snoc _ _ (hs hz)))
      (h.above hv hxj (fun _ hz ↦ subset_snoc _ _ (hs hz)))
    exact hc.mono fun _ hz ↦ h.mem_iff.mpr ⟨v, hv, hz⟩
  have hsp := h.tree.split_of_two (h.subset hx) hi hj hne (h.subset hxi) (h.subset hxj)
  exact h.split ((h.sites.site v hv).protected_of_below h.tree (h.subset hx) hsp
    ((ZFSet.mem_sep.mp (h.piece_subset hv hm)).2.resolve_right hs)
    (fun he ↦ hs (he ▸ fun _ hz ↦ hz)))

/-- The selected grafts preserve the fusion order. -/
theorem leAt (h : MillerGraft M n T I F) : MillerLeAt M n (ZFSet.sUnion (ran F)) T := by
  refine ⟨millerPoset_le_iff.mpr ⟨h.union_tree, h.tree, h.subset⟩,
    fun u _ hu ↦ ⟨h.split hu, fun k hk hr ↦ ?_⟩⟩
  by_cases hb : MillerBounded n (snoc u k)
  · obtain ⟨v, hv⟩ := h.tree.firstSplit hr.child
    have hp : MillerProtected n T v := ⟨_, hr.child, hb, hv⟩
    exact h.union_tree.prefix_mem ((h.split hp).mem h.union_tree (h.tree.2.1 hp.mem))
      (h.tree.2.1 hr.child) hv.1
  exact h.sites_subset (h.sites.reserve u hu k hk hr hb)

/-- Every stronger tree meets a graft. -/
theorem predense (h : MillerGraft M n T I F) (hn : n ∈ ZFSet.omega)
    (hr : (millerPoset M).Le R (ZFSet.sUnion (ran F))) :
    ∃ v ∈ I, (millerPoset M).Compat R (apply F v) := by
  obtain ⟨hR, -, hs⟩ := millerPoset_le_iff.mp hr
  obtain ⟨t, ht, hsp, hnp⟩ := h.tree.unprotected hR (fun _ hx ↦ h.subset (hs hx)) hn
  obtain ⟨v, hv, hm⟩ := h.mem_iff.mp (hs ht)
  have hvt : v ⊆ t := by
    rcases (ZFSet.mem_sep.mp (h.piece_subset hv hm)).2 with htv | hvt
    · by_cases he : t = v
      · exact he ▸ fun _ hz ↦ hz
      exact (hnp ((h.sites.site v hv).protected_of_below h.tree (h.subset (hs ht))
        hsp htv he)).elim
    exact hvt
  have hvr := hR.prefix_mem ht (h.tree.2.1 (h.sites.site v hv).1) hvt
  refine ⟨v, hv, _, mem_millerP.mpr (hR.subtree hvr), millerSubtree_le hR hvr,
    millerPoset_le_iff.mpr ⟨hR.subtree hvr, h.piece hv, ?_⟩⟩
  intro x hx
  obtain ⟨hx, hxv | hvx⟩ := ZFSet.mem_sep.mp hx
  · exact (h.piece hv).prefix_mem (h.piece_mem hv) (hR.2.1 hx) hxv
  exact h.above hv (hs hx) hvx

end MillerGraft

end TopologyByExample.Forcing
