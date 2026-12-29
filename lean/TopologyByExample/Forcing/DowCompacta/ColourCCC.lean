/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.CountableHits
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# The chain condition for finite colourings

In an antichain with bounded finite size, fix a common set of positive
tags. Outside a countable exceptional family a countable set of points
meets every remaining petal. Specifying a hit and its colour enlarges
the common set and decreases the bound on the remaining tags.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H A R : ZFSet.{u}}
  {hd : d ∈ V} {hH : H ∈ V}

private theorem restrict_antichain (ha : (colourOrder hd hH).IsAntichain A)
    (P : ZFSet.{u} → Prop) : (colourOrder hd hH).IsAntichain (ZFSet.sep P A) :=
  ⟨ZFSet.sep_subset.trans ha.1,
    fun p hp q hq ↦ ha.2 p (ZFSet.mem_sep.mp hp).1 q (ZFSet.mem_sep.mp hq).1⟩

private theorem bounded (hR : Rows V d H) (ht : Tight V d H) (k : ℕ)
    (hA : A ∈ V) (ha : (colourOrder hd hH).IsAntichain A) (hr : R ∈ V)
    (hfix : ∀ p ∈ A, Fixed d R p) (hb : ∀ p ∈ A, (extra d R p).ncard < k) :
    IsCountableIn V A := by
  induction k generalizing A R with
  | zero =>
    have h : A = ∅ := ZFSet.ext fun p ↦
      ⟨fun hp ↦ (Nat.not_lt_zero _ (hb p hp)).elim, fun hp ↦ (ZFSet.notMem_empty p hp).elim⟩
    exact h.symm ▸ isCountableIn_empty
  | succ k ih =>
    obtain ⟨C, hc, hcc, X, hx, -, hxc, hh⟩ := countable_hits hR ht hA ha hr hfix
    let T := ZFSet.prod X ZFSet.omega
    have hm : T ∈ V := prod_mem hx omega_mem
    let F (a p : ZFSet.{u}) := Own d p a ∧ a ∉ R
    have hf : Definable2 V F := by unfold F Own mark; zfdef
    have hy : ZFSet.sep (fun p ↦ ∃ a ∈ T, F a p) A ∈ V :=
      sep_mem_of_definable (by zfdef [hf]) hA
    refine isCountableIn_of_subset hA (union_mem hc hy) ?_
      (isCountableIn_union hc hy hcc (isCountableIn_biUnion hm hA
        (isCountableIn_prod hx omega_mem hxc isCountableIn_omega) hf ?_))
    · intro p hp
      by_cases h : p ∈ C
      · exact ZFSet.mem_union.mpr (.inl h)
      obtain ⟨x, hxt, hxp⟩ := hh p hp h
      obtain ⟨hxd, y, hyd, n, hn, hnR, hmark⟩ := ZFSet.mem_sep.mp hxp
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hp, _, ZFSet.pair_mem_prod.mpr
        ⟨hxt, hn⟩, ⟨x, hxd, y, hyd, n, hn, rfl, hmark⟩, hnR⟩))
    intro a haT
    have haV := trans hm haT
    refine ih (sep_mem_of_definable (by zfdef [hf]) hA)
      (restrict_antichain ha (F a)) (insert_mem (trans hm haT) hr) ?_ ?_
    · intro p hp b hbR
      obtain ⟨hpA, hpF⟩ := ZFSet.mem_sep.mp hp
      rcases ZFSet.mem_insert_iff.mp hbR with rfl | hbR
      · exact hpF.1
      exact hfix p hpA b hbR
    intro p hp
    obtain ⟨hpA, hpF⟩ := ZFSet.mem_sep.mp hp
    have he : extra d (insert a R) p ⊂ extra d R p :=
      ⟨fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (ZFSet.mem_insert_iff.mpr (.inr h'))⟩,
        fun h ↦ (h (show a ∈ extra d R p from hpF)).2 (ZFSet.mem_insert_iff.mpr (.inl rfl))⟩
    have hfin := finite_of_mem_finSubsetsIn (triples_mem hd) ((mem_colour hd hH).mp (ha.1 hpA)).1
    exact lt_of_lt_of_le (Set.ncard_lt_ncard he (extra_finite d R hfin))
      (Nat.le_of_lt_succ (hb p hpA))

/-- The finite colouring order for a tight system of countable rows is ccc. -/
theorem colour_ccc (hd : d ∈ V) (hH : H ∈ V) (hR : Rows V d H) (ht : Tight V d H) :
    HasCCC V (colourOrder hd hH) := by
  intro A hA ha
  have hf (p) (hp : p ∈ A) : {m | m ∈ p}.Finite :=
    finite_of_mem_finSubsetsIn (triples_mem hd) ((mem_colour hd hH).mp (ha.1 hp)).1
  have hdef : Definable2 V (fun n p ↦ HasInjectionIn V p n) := by
    zfdef [definable_hasInjectionIn (V := V)]
  refine isCountableIn_of_cover omega_mem hA isCountableIn_omega hdef ?_ ?_
  · intro n hn
    have hnV := trans (omega_mem (M := V)) hn
    refine bounded hR ht (k := {i | i ∈ n}.ncard + 1)
      (sep_mem_of_definable (by zfdef [definable_hasInjectionIn (V := V)]) hA)
      (restrict_antichain ha _) (empty_mem V) (fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim) ?_
    intro p hp
    obtain ⟨hpA, hi⟩ := ZFSet.mem_sep.mp hp
    have hfin := hf p hpA
    refine Nat.lt_succ_of_le ((Set.ncard_le_ncard extra_subset (hfin.image _)).trans
      ((Set.ncard_image_le hfin).trans ?_))
    have hs := size_le_of_injection hi
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    rw [size, ← hfin.cast_ncard_eq, size_zfNat, Nat.cast_le] at hs
    have hk : {i | i ∈ zfNat.{u} k}.ncard = k := by
      have hkf : {i | i ∈ zfNat.{u} k}.Finite :=
        Set.encard_ne_top_iff.mp (by change size _ ≠ ⊤; simp [size_zfNat])
      exact_mod_cast hkf.cast_ncard_eq.trans (size_zfNat k)
    exact hs.trans_eq hk.symm
  intro p hp
  let k := {m | m ∈ p}.ncard
  refine ⟨zfNat k, zfNat_mem_omega _, (hasInjectionIn_iff_size (trans hA hp) (zfNat_mem _)
    (by simp [size_zfNat])).mpr ?_⟩
  rw [size_zfNat]
  exact (hf p hp).cast_ncard_eq.symm.le

end TopologyByExample.Forcing.DowCompacta
