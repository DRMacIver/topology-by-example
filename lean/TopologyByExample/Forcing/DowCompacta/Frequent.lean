/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.ColourCCC
public import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Root tags in an indexed family of finite colourings

Thin to a fixed finite size bound, and then maximise the common set
of positive tags. A countable set of points can meet the remaining
petals only at boundedly many indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel PartitionForcing

/-- Members of the family occur at arbitrarily large countable indices. -/
def Frequent (V : Set ZFSet.{u}) [TransitiveModel V] (W C : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph1In V, ∃ ξ ∈ aleph1In V, ∃ p ∈ C, γ ∈ ξ ∧ ZFSet.pair ξ p ∈ W

/-- After removing the common tags, the petals eventually miss each countable set. -/
def Sparse (V : Set ZFSet.{u}) [TransitiveModel V] (d W C R : ZFSet.{u}) : Prop :=
  ∀ X ∈ V, IsCountableIn V X → ∃ γ ∈ aleph1In V, ∀ ξ ∈ aleph1In V, γ ∈ ξ →
    ∀ p ∈ C, ZFSet.pair ξ p ∈ W → ∀ x ∈ X, x ∉ petal d R p

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W C J d H R : ZFSet.{u}}
  {hd : d ∈ V} {hH : H ∈ V}

/-- For a countable cover it suffices that the union occurs cofinally. -/
private theorem piece (hW : W ∈ V) (hC : C ∈ V) (hJ : J ∈ V) (hc : IsCountableIn V J)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 V P)
    (hu : ∀ γ ∈ aleph1In V, ∃ ξ ∈ aleph1In V, ∃ p ∈ C, γ ∈ ξ ∧
      ZFSet.pair ξ p ∈ W ∧ ∃ j ∈ J, P j p) :
    ∃ j ∈ J, Frequent V W (ZFSet.sep (P j) C) := by
  have hw : aleph1In V ∈ V := aleph1In_mem
  let Q (j γ : ZFSet.{u}) := ∀ ξ ∈ aleph1In V, ∀ p ∈ C, γ ∈ ξ →
    ZFSet.pair ξ p ∈ W → ¬ P j p
  have hq : Definable2 V Q := by unfold Q; zfdef [hp]
  by_contra! h
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hJ hc hq fun j hj ↦ by
    have hn := h j hj
    unfold Frequent at hn
    push Not at hn
    obtain ⟨γ, hγ, he⟩ := hn
    exact ⟨γ, hγ, fun ξ hξ p hC hγξ hmem hx ↦
      he ξ hξ p (ZFSet.mem_sep.mpr ⟨hC, hx⟩) hγξ hmem⟩
  obtain ⟨ξ, hξ, p, hpC, hαξ, hm, j, hj, hr⟩ := hu α hα
  obtain ⟨γ, hγ, he⟩ := hb j hj
  exact he ξ hξ p hpC ((isOrdinal_aleph1In.mem hξ).isTransitive _ hαξ hγ) hm hr

private theorem sparsify (hd : d ∈ V) (hW : W ∈ V) (k : ℕ) (hC : C ∈ V)
    (hu : Frequent V W C) (hf : ∀ p ∈ C, {m | m ∈ p}.Finite)
    (hr : R ∈ V) (hfix : ∀ p ∈ C, Fixed d R p) (hb : ∀ p ∈ C, (extra d R p).ncard < k) :
    ∃ B ∈ V, B ⊆ C ∧ Frequent V W B ∧ ∃ S ∈ V, (∀ p ∈ B, Fixed d S p) ∧ Sparse V d W B S := by
  induction k generalizing C R with
  | zero =>
    obtain ⟨_, -, p, hp, -⟩ := hu _ omega_mem_aleph1In
    exact (Nat.not_lt_zero _ (hb p hp)).elim
  | succ k ih =>
    by_cases hs : Sparse V d W C R
    · exact ⟨C, hC, fun _ h ↦ h, hu, R, hr, hfix, hs⟩
    unfold Sparse at hs
    push Not at hs
    obtain ⟨X, hX, hc, hs⟩ := hs
    let P (a p : ZFSet.{u}) := Own d p a ∧ a ∉ R
    have hp : Definable2 V P := by unfold P Own mark; zfdef
    obtain ⟨a, ha, haC⟩ := piece hW hC (prod_mem hX omega_mem)
      (isCountableIn_prod hX omega_mem hc isCountableIn_omega) hp fun γ hγ ↦ by
        obtain ⟨ξ, hξ, hγξ, p, hpc, hm, x, hx, hxp⟩ := hs γ hγ
        obtain ⟨hxd, y, hyd, n, hn, hnr, hmark⟩ := ZFSet.mem_sep.mp hxp
        exact ⟨ξ, hξ, p, hpc, hγξ, hm, _, ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩,
          ⟨x, hxd, y, hyd, n, hn, rfl, hmark⟩, hnr⟩
    have ham := trans (prod_mem hX omega_mem) ha
    obtain ⟨B, hB, hsB, hbu, ht⟩ := ih (sep_mem_of_definable (by zfdef [hp]) hC) haC
      (fun p h ↦ hf p (ZFSet.mem_sep.mp h).1) (insert_mem ham hr)
      (fun p h b hbr ↦ by
        obtain ⟨hpC, hP⟩ := ZFSet.mem_sep.mp h
        rcases ZFSet.mem_insert_iff.mp hbr with rfl | hbr
        · exact hP.1
        exact hfix p hpC b hbr)
      (fun p h ↦ by
        obtain ⟨hpC, hP⟩ := ZFSet.mem_sep.mp h
        have he : extra d (insert a R) p ⊂ extra d R p :=
          ⟨fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (ZFSet.mem_insert_iff.mpr (.inr h'))⟩,
            fun h ↦ (h (show a ∈ extra d R p from hP)).2 (ZFSet.mem_insert _ _)⟩
        exact lt_of_lt_of_le (Set.ncard_lt_ncard he (extra_finite d R (hf p hpC)))
          (Nat.le_of_lt_succ (hb p hpC)))
    exact ⟨_, hB, hsB.trans ZFSet.sep_subset, hbu, ht⟩

theorem Frequent.sparse (hW : W ∈ V) (hu : Frequent V W (colourOrder hd hH).P) :
    ∃ C ∈ V, C ⊆ (colourOrder hd hH).P ∧ Frequent V W C ∧
      ∃ R ∈ V, (∀ p ∈ C, Fixed d R p) ∧ Sparse V d W C R := by
  have hP := (colourOrder hd hH).P_mem
  have hf (p) (hp : p ∈ (colourOrder hd hH).P) : {m | m ∈ p}.Finite :=
    colour_finite hp
  have hdef : Definable2 V (fun n p ↦ HasInjectionIn V p n) := by
    zfdef [definable_hasInjectionIn (V := V)]
  obtain ⟨n, hn, hpc⟩ := piece hW hP omega_mem isCountableIn_omega hdef fun γ hγ ↦ by
    obtain ⟨ξ, hξ, p, hp, hγξ, hm⟩ := hu γ hγ
    let k := {m | m ∈ p}.ncard
    refine ⟨ξ, hξ, p, hp, hγξ, hm, zfNat k, zfNat_mem_omega _,
      (hasInjectionIn_iff_size (trans hP hp) (zfNat_mem _) (by simp [size_zfNat])).mpr ?_⟩
    rw [size_zfNat]
    exact (hf p hp).cast_ncard_eq.symm.le
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hk := zfNat_mem (M := V) k
  obtain ⟨B, hB, hs, hbu, ht⟩ := sparsify hd hW (k + 1)
    (sep_mem_of_definable (by zfdef [hdef]) hP) hpc (fun p h ↦ hf p (ZFSet.mem_sep.mp h).1)
    (empty_mem V) (fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim) fun p hp ↦ by
      obtain ⟨hpP, hi⟩ := ZFSet.mem_sep.mp hp
      have hfin := hf p hpP
      refine Nat.lt_succ_of_le ((Set.ncard_le_ncard extra_subset (hfin.image _)).trans
        ((Set.ncard_image_le hfin).trans ?_))
      have hs := size_le_of_injection hi
      rw [size, ← hfin.cast_ncard_eq, size_zfNat, Nat.cast_le] at hs
      exact hs
  exact ⟨_, hB, hs.trans ZFSet.sep_subset, hbu, ht⟩

end TopologyByExample.Forcing.DowCompacta
