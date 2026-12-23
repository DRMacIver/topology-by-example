/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairedSpace
public import TopologyByExample.Theorems.SparseTwin023
import TopologyByExample.Spaces.TinyBundle002

/-!
# A paired Bernstein set

In a Bernstein set of real numbers we choose countably many disjoint pairs of points that are dense
in the square, and we fix all other points. The space of orbits is a second-countable strongly
connected Hausdorff space of the second category. Its compact subsets are countable, since the
union of a compact set of orbits is closed in the real line. It is not countably metacompact.

## Main statements

* `TopologyByExample.PairedBernstein.countable_of_isCompact`.
* `TopologyByExample.PairedBernstein.not_countablyMetacompactSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace Cardinal

namespace TopologyByExample.PairedBernstein

open BernsteinUncountableClosed

theorem meets_bern (C : Set ℝ) (hC : IsClosed C) (h : ¬C.Countable) : (C ∩ bern).Nonempty := by
  obtain ⟨a, ha⟩ := enumeration.surjective ⟨C, hC, h⟩
  have hs := (BernsteinRecursion.pairs_spec (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _) a).1
  rw [ha] at hs
  exact ⟨_, hs, mem_range_self a⟩

theorem dense_bern : Dense bern := by
  simpa using VanMill.dense_inter_of_meets_closed meets_bern isOpen_univ.isGδ dense_univ

instance : BaireSpace bern := VanMill.baireSpace_of_meets_closed meets_bern

instance : PerfectSpace bern := by
  refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ?_
  refine mem_closure_iff_nhdsWithin_neBot.1 (mem_closure_iff.2 fun U hU hxU ↦ ?_)
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨y, ⟨hyV, hyx⟩, hy⟩ := dense_bern.inter_open_nonempty (V ∩ {x.val}ᶜ)
    (hV.inter isOpen_compl_singleton) (by
      obtain ⟨z, hz, hzx⟩ := (infinite_of_mem_nhds x.val (hV.mem_nhds hxU)).exists_notMem_finite
        (finite_singleton x.val)
      exact ⟨z, hz, hzx⟩)
  exact ⟨⟨y, hy⟩, hyV, fun h ↦ hyx (congrArg Subtype.val h)⟩

instance : TotallyDisconnectedSpace bern := by
  refine ⟨fun t _ ht ↦ ?_⟩
  by_contra hn
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.1 hn
  have h : (Subtype.val '' t : Set ℝ).OrdConnected :=
    (ht.image _ continuous_subtypeVal.continuousOn).ordConnected
  have key {x y : bern} (hx : x ∈ t) (hy : y ∈ t) (hlt : x.val < y.val) : False := by
    have hs : Icc x.val y.val ⊆ bern := (h.out ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩).trans (by
      rintro _ ⟨z, -, rfl⟩
      exact z.property)
    obtain ⟨z, hz, hzb⟩ := meets_compl isClosed_Icc
      (fun hc ↦ aleph0_lt_continuum.not_ge (mk_Icc_real hlt ▸ hc.le_aleph0))
    exact hzb (hs hz)
  rcases lt_or_gt_of_ne (fun h ↦ hxy (Subtype.ext h)) with h | h
  exacts [key hx hy h, key hy hx h]

/-- A pairing of the Bernstein set that moves only countably many points. -/
noncomputable def pairing : Pairing bern := Paired.exists_countable_pairing.choose

theorem countable_moved : {z | pairing.partner z ≠ z}.Countable :=
  Paired.exists_countable_pairing.choose_spec

/-- The space of orbits of the pairing. -/
abbrev Pairs := Paired pairing

instance : Nonempty bern := dense_bern.nonempty.to_subtype

instance : Nonempty Pairs := ⟨Paired.mk pairing (Classical.arbitrary _)⟩

theorem mk_bern : #bern = 𝔠 := by
  refine le_antisymm ((mk_set_le _).trans mk_real.le) ?_
  have hinj := BernsteinRecursion.first_injective (fun a ↦ (enumeration a).val)
    (fun _ ↦ cardinal_member _)
  rw [← BernsteinRecursion.cardinal_index]
  exact mk_le_of_injective (f := fun a ↦ (⟨(pairs a).1, mem_range_self a⟩ : bern))
    fun a b hab ↦ hinj (congrArg Subtype.val hab)

theorem mk_pairs : #Pairs = 𝔠 := Paired.mk_eq_continuum mk_bern

instance : Nontrivial Pairs := by
  rw [← one_lt_iff_nontrivial, mk_pairs]
  exact one_lt_aleph0.trans aleph0_lt_continuum

theorem countable_of_isCompact {K : Set Pairs} (hK : IsCompact K) : K.Countable := by
  have hC := Paired.isClosed_image_preimage continuous_subtypeVal hK
  have h : (Subtype.val '' (Paired.mk pairing ⁻¹' K) : Set ℝ).Countable := by
    by_contra hn
    obtain ⟨_, ⟨z, -, rfl⟩, hz⟩ := meets_compl hC hn
    exact hz z.property
  have h' := (countable_of_injective_of_countable_image Subtype.val_injective.injOn h).image
    (Paired.mk pairing)
  rwa [image_preimage_eq _ Paired.mk_surjective] at h'

instance totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Pairs :=
  Paired.totallyPathDisconnectedSpace_of_countable fun _ _ γ ↦
    countable_of_isCompact (isCompact_range γ.continuous)

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Pairs := fun _ ↦ by
  have h : (univ : Set Pairs).Countable := by
    rw [← iUnion_compactCovering]
    exact countable_iUnion fun n ↦ countable_of_isCompact (isCompact_compactCovering _ n)
  exact (mk_pairs ▸ aleph0_lt_continuum).not_ge (mk_univ (α := Pairs) ▸ h.le_aleph0)

instance hasCountableDispersionSet : HasCountableDispersionSet Pairs :=
  Paired.hasCountableDispersionSet countable_moved

theorem not_isMeagre_univ : ¬IsMeagre (univ : Set Pairs) :=
  Paired.not_isMeagre_univ countable_moved

theorem not_t25Space : ¬T25Space Pairs := Paired.not_t25Space

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Pairs := by
  let W : Set bern := Subtype.val ⁻¹' Ioo 0 1
  have hW : IsOpen W := isOpen_Ioo.preimage continuous_subtypeVal
  have hne {U : Set ℝ} (hU : IsOpen U) (h : U.Nonempty) :
      (Subtype.val ⁻¹' U : Set bern).Nonempty := by
    obtain ⟨x, hx, hb⟩ := dense_bern.inter_open_nonempty U hU h
    exact ⟨⟨x, hb⟩, hx⟩
  have hWn : W.Nonempty := hne isOpen_Ioo ⟨1 / 2, by norm_num, by norm_num⟩
  have hB := isBasis_countableBasis bern
  obtain ⟨B, hBr⟩ := (countable_countableBasis bern).exists_eq_range
    ((hB.exists_subset_of_mem_open (mem_univ (Classical.arbitrary bern)) isOpen_univ).imp
      fun _ h ↦ h.1)
  -- The points `a k` are dense in `W`, and the partner of `a k` is greater than `k`.
  have key (k : ℕ) : ∃ a : bern, ((B k.unpair.1 ∩ W).Nonempty → a ∈ B k.unpair.1 ∩ W) ∧
      (k : ℝ) < (pairing.partner a).val := by
    have hk := hne (isOpen_Ioi (a := (k : ℝ))) ⟨k + 1, by simp⟩
    by_cases h : (B k.unpair.1 ∩ W).Nonempty
    · obtain ⟨a, ha, ha'⟩ := pairing.dense _ _ ((hB.isOpen (hBr ▸ mem_range_self _)).inter hW)
        (isOpen_Ioi.preimage continuous_subtypeVal) h hk
      exact ⟨a, fun _ ↦ ha, ha'⟩
    · obtain ⟨a, -, ha'⟩ := pairing.dense _ _ hW
        (isOpen_Ioi.preimage continuous_subtypeVal) hWn hk
      exact ⟨a, fun h' ↦ absurd h' h, ha'⟩
  choose a ha hak using key
  refine Paired.not_countablyMetacompactSpace countable_moved hW hWn (a := a)
    (fun n z hz ↦ ?_) fun x ↦ ?_
  · refine hB.mem_closure_iff.2 fun U hU hzU ↦ ?_
    obtain ⟨i, rfl⟩ := hBr ▸ hU
    have h := ha (Nat.pair i n)
    rw [Nat.unpair_pair] at h
    exact ⟨_, (h ⟨z, hzU, hz⟩).1, _, Nat.right_le_pair i n, rfl⟩
  · refine ⟨Subtype.val ⁻¹' Iio (x.val + 1), (isOpen_Iio.preimage continuous_subtypeVal).mem_nhds
      (by simp), ?_⟩
    refine (finite_Iio (⌈x.val + 1⌉₊)).subset ?_
    rintro k ⟨_, rfl, hk⟩
    exact mem_Iio.2 (Nat.lt_ceil.2 ((hak k).trans hk))

end TopologyByExample.PairedBernstein
