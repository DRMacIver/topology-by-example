/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.Resolved.PointFilterSpace
public import TopologyByExample.OpenProblems.Resolved.SparseBlocks
import Mathlib.Tactic

/-!
# The `k_ω`-property is not preserved by `u`-equivalence

We give two countable spaces with one nonisolated point which are `u`-equivalent. One of
them is a sequential fan, which is a hemicompact `k`-space. The other one is not a
`k`-space: the zero levels of the blocks form a set which is not closed, but it meets every
compact set in a finite set, because an infinite set which has at most one member in each
block has a closed discrete copy in the space.

This answers a question of Arhangel'skii from Tkachuk's problem book in the negative.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.KOmega

open PointFilterSpace SparseBlocks

private theorem eventually_block {S : Set Idx} (hS : S ∈ cofinite) :
    ∀ᶠ t in atTop, ∀ p : Idx, p.1 = t → p ∈ S := by
  obtain ⟨n, hn⟩ := ((mem_cofinite.1 hS).image Sigma.fst).bddAbove
  filter_upwards [eventually_gt_atTop n] with t ht p hp
  by_contra hpS
  exact (hp ▸ hn ⟨p, hpS, rfl⟩ : t ≤ n).not_gt ht

theorem fan_le_cofinite : fan ≤ cofinite := fun _ hS ↦ mem_fan.2 fun _ ↦
  (eventually_block hS).mono fun _ ht _ _ ↦ ht _ rfl

theorem sparse_le_cofinite : sparse ≤ cofinite := fun S hS ↦ mem_sparse.2 fun M ↦
  (eventually_block hS).mono fun t ht ↦ by
    refine ⟨?_, fun _ _ _ _ _ ↦ ht _ rfl⟩
    have : {i | (⟨t, 0, i⟩ : Idx) ∉ S} = ∅ := eq_empty_of_forall_notMem fun i hi ↦ hi (ht _ rfl)
    rw [this, encard_empty]
    exact zero_le

theorem finite_blocks (n : ℕ) : {p : Idx | p.1 ≤ n}.Finite := by
  have h : {p : Idx | p.1 ≤ n} = ⋃ t ∈ Iic n, range fun q ↦ (⟨t, q⟩ : Idx) := by
    ext ⟨t, q⟩
    simp
  rw [h]
  exact (finite_Iic n).biUnion fun t _ ↦ finite_range _

section Compact

variable {A : Type} {l : Filter A}

/-- A closed discrete set of isolated points in a compact set is finite. -/
private theorem finite_of_compl_mem {K : Set (Pt l)} (hK : IsCompact K)
    {S : Set A} (hS : Sᶜ ∈ l) (hSK : pt '' S ⊆ K) : S.Finite := by
  have h0 : (infty : Pt l) ∉ pt '' S := fun ⟨a, _, ha⟩ ↦ pt_ne_infty a ha
  have h1 : IsCompact (pt '' S : Set (Pt l)) := by
    refine hK.of_isClosed_subset ((isClosed_iff_of_notMem h0).2 ?_) hSK
    rw [preimage_image_eq _ pt_injective]
    exact hS
  obtain ⟨t, -, ht⟩ := h1.elim_nhds_subcover (fun x ↦ {x}) fun x hx ↦
    (isOpen_of_notMem fun h ↦ h0 (mem_singleton_iff.1 h ▸ hx)).mem_nhds rfl
  refine Finite.of_finite_image (t.finite_toSet.subset fun x hx ↦ ?_) pt_injective.injOn
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht hx)
  exact mem_singleton_iff.1 hxy ▸ hy

private theorem isCompact_of_finite {K : Set (Pt l)} (h0 : infty ∈ K)
    (h : ∀ S ∈ l, {a | pt a ∈ K ∧ a ∉ S}.Finite) : IsCompact K := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hKU ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hKU h0)
  have h1 := h _ (hU i hi)
  obtain ⟨t, ht⟩ := (h1.image (pt : A → Pt l)).isCompact.elim_finite_subcover U hU (by
    rintro _ ⟨a, ha, rfl⟩
    exact hKU ha.1)
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  rcases cases x with rfl | ⟨a, rfl⟩
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hi⟩
  · by_cases ha : pt a ∈ U i
    · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, ha⟩
    · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht ⟨a, ⟨hx, ha⟩, rfl⟩)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

end Compact

/-- The first levels of all blocks, with the point at infinity. -/
private def comp (n : ℕ) : Set (Pt fan) := {x | ∀ p : Idx, x = pt p → p.2.1.val ≤ n}

private theorem infty_mem_comp (n : ℕ) : infty ∈ comp n := fun p hp ↦ (pt_ne_infty p hp.symm).elim

private theorem pt_mem_comp {n : ℕ} {p : Idx} : pt p ∈ comp n ↔ p.2.1.val ≤ n :=
  ⟨fun h ↦ h p rfl, fun h _ hq ↦ pt_injective hq ▸ h⟩

private theorem isCompact_comp (n : ℕ) : IsCompact (comp n) := by
  refine isCompact_of_finite (infty_mem_comp n) fun S hS ↦ ?_
  have h1 : ∀ᶠ t in atTop, ∀ m ∈ Finset.range (n + 1), ∀ (h : m < t + 1) i,
      (⟨t, ⟨m, h⟩, i⟩ : Idx) ∈ S := (eventually_all_finset _).2 fun m _ ↦ mem_fan.1 hS m
  obtain ⟨T, hT⟩ := eventually_atTop.1 h1
  refine (finite_blocks T).subset fun ⟨t, m, i⟩ hp ↦ ?_
  by_contra hc
  have hc : ¬ t ≤ T := hc
  exact hp.2 (hT t (not_le.1 hc).le m (Finset.mem_range_succ_iff.2 (pt_mem_comp.1 hp.1)) m.isLt i)

/-- The sequential fan is a hemicompact `k`-space. -/
theorem isKOmegaSpace_fan : TkachukCpVol4.IsKOmegaSpace (Pt fan) := by
  have := t35Space fan_le_cofinite
  refine ⟨⟨comp, isCompact_comp, fun K hK ↦ ?_⟩, fun C hC ↦ ?_⟩
  · by_contra! h
    have h1 (n : ℕ) : ∃ p : Idx, pt p ∈ K ∧ n < p.2.1.val := by
      obtain ⟨x, hx, hxn⟩ := not_subset.1 (h n)
      rcases cases x with rfl | ⟨p, rfl⟩
      · exact (hxn (infty_mem_comp n)).elim
      · exact ⟨p, hx, not_le.1 fun h ↦ hxn (pt_mem_comp.2 h)⟩
    choose p hp hpn using h1
    have h2 : (range p)ᶜ ∈ fan := mem_fan.2 fun m ↦ by
      have hfin : (Sigma.fst '' (p '' Iio m)).Finite := ((finite_Iio m).image _).image _
      obtain ⟨T, hT⟩ := hfin.bddAbove
      filter_upwards [eventually_gt_atTop T] with t ht hm i
      rintro ⟨n, hn⟩
      have h3 := hpn n
      rw [hn] at h3
      exact (hT ⟨_, ⟨n, h3, hn⟩, rfl⟩).not_gt ht
    have h3 := finite_of_compl_mem hK h2 (by rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩; exact hp n)
    obtain ⟨N, hN⟩ := (h3.image fun p : Idx ↦ p.2.1.val).bddAbove
    exact (hN ⟨_, ⟨N, rfl⟩, rfl⟩).not_gt (hpn N)
  · by_cases h0 : infty ∈ C
    · exact isClosed_of_mem h0
    refine (isClosed_iff_of_notMem h0).2 (mem_fan.2 fun m ↦ ?_)
    have h1 : IsClosed (comp m ∩ C) := by
      rw [← Subtype.image_preimage_coe]
      exact (isCompact_comp m).isClosed.isClosedEmbedding_subtypeVal.isClosedMap _
        (hC _ (isCompact_comp m))
    have h0' : infty ∉ comp m ∩ C := fun h ↦ h0 h.2
    have h2 := mem_fan.1 ((isClosed_iff_of_notMem h0').1 h1) m
    exact h2.mono fun t ht hm i hi ↦ ht hm i ⟨pt_mem_comp.2 le_rfl, hi⟩

/-- The space of the sparse filter is not a `k`-space. -/
theorem not_isKSpace_sparse : ¬ IsKSpace (Pt sparse) := by
  have := t35Space sparse_le_cofinite
  intro h
  let S : Set Idx := {p | p.2.1 = 0}
  have h0 {T : Set Idx} : (infty : Pt sparse) ∉ pt '' T := fun ⟨a, _, ha⟩ ↦ pt_ne_infty a ha
  have h1 := h (pt '' S) fun K hK ↦ by
    have hfin : {p ∈ S | pt p ∈ K}.Finite := by
      -- one member in each block
      have hb : (Sigma.fst '' {p ∈ S | pt p ∈ K}).Finite := by
        choose! p hp using fun t (ht : t ∈ Sigma.fst '' {p ∈ S | pt p ∈ K}) ↦ ht
        have h2 : (p '' (Sigma.fst '' {p ∈ S | pt p ∈ K}))ᶜ ∈ sparse := mem_sparse.2 fun M ↦ by
          refine .of_forall fun t ↦ ⟨?_, fun m _ hm0 hm i ⟨s, hs, hsp⟩ ↦ ?_⟩
          · refine (encard_le_one_iff.2 fun i j hi hj ↦ ?_).trans
              (by exact_mod_cast Nat.one_le_two_pow)
            obtain ⟨s, hs, hsi⟩ := not_not.1 hi
            obtain ⟨s', hs', hsj⟩ := not_not.1 hj
            have h3 : s = t := (hp s hs).2.symm.trans (congrArg Sigma.fst hsi)
            have h4 : s' = t := (hp s' hs').2.symm.trans (congrArg Sigma.fst hsj)
            subst h3 h4
            simpa using hsi.symm.trans hsj
          · have h3 : (p s).2.1 = 0 := (hp s hs).1.1
            rw [hsp] at h3
            exact hm0 (congrArg Fin.val h3)
        have h3 := finite_of_compl_mem hK h2 (by
          rintro _ ⟨_, ⟨s, hs, rfl⟩, rfl⟩
          exact (hp s hs).1.2)
        exact Finite.of_finite_image h3 fun s hs s' hs' hss ↦
          (hp s hs).2.symm.trans ((congrArg Sigma.fst hss).trans (hp s' hs').2)
      obtain ⟨N, hN⟩ := hb.bddAbove
      exact (finite_blocks N).subset fun p hp ↦ hN ⟨p, hp, rfl⟩
    have h2 : (Subtype.val : K → Pt sparse) ⁻¹' (pt '' S) =
        Subtype.val ⁻¹' (pt '' {p ∈ S | pt p ∈ K}) := by
      ext ⟨x, hx⟩
      constructor
      · rintro ⟨p, hp, hpx⟩
        have hpx : pt p = x := hpx
        exact ⟨p, ⟨hp, hpx ▸ hx⟩, hpx⟩
      · rintro ⟨p, hp, hpx⟩
        exact ⟨p, hp.1, hpx⟩
    rw [h2]
    exact (hfin.image _).isClosed.preimage continuous_subtypeVal
  rw [isClosed_iff_of_notMem h0, preimage_image_eq _ pt_injective, mem_sparse] at h1
  obtain ⟨t, ht, ht1⟩ := ((h1 1).and (eventually_ge_atTop 1)).exists
  have h2 : {i | (⟨t, 0, i⟩ : Idx) ∉ Sᶜ} = univ := eq_univ_of_forall fun i hi ↦ hi rfl
  have h3 := ht.1
  rw [h2, encard_univ, ENat.card_eq_coe_fintype_card, Fintype.card_fin, Nat.cast_le] at h3
  exact h3.not_gt (Nat.pow_lt_pow_right (by norm_num) (by omega))

/-- **TBE-OP-3218**, negative answer. -/
theorem op3218 : ¬ TkachukCpVol4.UEquivPreservesKOmega := by
  intro h
  obtain ⟨Θ, hΘ, hΘ', hc⟩ := exists_equiv (l := sparse) (l' := fan) fanEquiv
    uniformContinuous_fanEquiv uniformContinuous_fanEquiv_symm fun _ ↦ tendsto_fanEquiv
  refine not_isKSpace_sparse (h (Pt fan) (Pt sparse) (t35Space fan_le_cofinite)
    (t35Space sparse_le_cofinite) (uEquivalent Θ.symm hΘ' hΘ fun f ↦ ?_) isKOmegaSpace_fan).2
  rw [← hc, Θ.apply_symm_apply]

end TopologyByExample.OpenProblems.Resolved.KOmega

end
