/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.CohenPairs.Strings
import TopologyByExample.Forcing.Cohen.Gaps

/-!
# Fresh pairs of Cohen reals meet dense relations

For a dense relation represented by a nice name, the coordinates outside
its support can be prescribed independently of any membership witness.
The conditions that write a pair of strings and extend a witness to its
membership form a definable set cofinal below the generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPairs

open CohenSymmetry TransitiveModel

variable {κ F R i j p : ZFSet.{u}}

private def Success (F i j q : ZFSet.{u}) : Prop :=
  ∃ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs,
    Writes ZFSet.omega q i s ∧ Writes ZFSet.omega q j t ∧
    ∃ A ∈ ran F, ZFSet.pair (ZFSet.pair s t) A ∈ F ∧ ∃ u ∈ A, u ⊆ q

private theorem success_def {M : Set ZFSet.{u}} [TransitiveModel M] (hi : i ∈ M) (hj : j ∈ M)
    (hf : F ∈ M) : Definable1 M (Success F i j) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ s ∈ ρ 1, ∃ t ∈ ρ 1,
      Writes (ρ 2) (ρ 0) (ρ 3) s ∧ Writes (ρ 2) (ρ 0) (ρ 4) t ∧
      ∃ A ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair s t) A ∈ ρ 5 ∧ ∃ u ∈ A, u ⊆ ρ 0) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((writes_def 4 2 5 1).and
      ((writes_def 4 2 6 0).and (PureDelta0.bex_ran 7
        ((rnd_pureDelta0_pairPairMem 2 1 0 8).and (PureDelta0.bex 0 (PureDelta0.subset 0 4)))))))
  exact h.toDefinable1 (M := M) [rndBinSeqs, ZFSet.omega, i, j, F]
    (by simp [rndBinSeqs_mem, omega_mem, hi, hj, hf])

variable (N : CTM.{u}) (hk : κ ∈ N.carrier) {G : Set ZFSet.{u}}
  (hG : IsGeneric (cohenPoset N.carrier κ hk) G)
  (hi : i ∈ κ) (hj : j ∈ κ) (hij : i ≠ j)
  (hf : F ∈ funsIn N.carrier (ZFSet.prod rndBinSeqs rndBinSeqs)
    (antichainsIn N.carrier (cohenPoset N.carrier κ hk)))
  (he : ∀ d ∈ ZFSet.prod rndBinSeqs rndBinSeqs, d ∈ R ↔ ∃ u ∈ apply F d, u ∈ G)
  (hi' : i ∉ support F) (hj' : j ∉ support F)
  (hd : DenseRelation rndBinSeqs R)

include hG hi hj hij hf he hi' hj' hd in
private theorem success_cofinal (hp : p ∈ G) :
    ∃ q ∈ (cohenPoset N.carrier κ hk).P, (cohenPoset N.carrier κ hk).Le q p ∧
      Success F i j q := by
  let P := cohenPoset N.carrier κ hk
  have hd' := prod_mem (M := N.carrier) rndBinSeqs_mem rndBinSeqs_mem
  have hff := ((mem_funsIn hd' (antichainsIn_mem P)).mp hf).2
  obtain ⟨a, ha, ca⟩ := exists_covering_string N hk hi hG hp
  obtain ⟨b, hb, cb⟩ := exists_covering_string N hk hj hG hp
  obtain ⟨s, hs, t, ht, has, hbt, hst⟩ := hd a ha b hb
  have hm := ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
  obtain ⟨u, hu, hug⟩ := (he _ hm).mp hst
  have huw := (mem_witnesses hff).mpr ⟨_, hm, hu⟩
  have cover (k v : ZFSet.{u}) (h : k ∉ support F) (c : Covers p k v) : Covers (p ∪ u) k v :=
    fun n z hbit ↦ c n z ((ZFSet.mem_union.mp hbit).resolve_right
      fun hu' ↦ h (mem_coordinates.mpr ⟨u, huw, n, z, hu'⟩))
  obtain ⟨r, hrg, hrp, hru⟩ := hG.directed hp hug
  have hpu : p ∪ u ∈ P.P := compatible_union hk ⟨r, hG.subset hrg, hrp, hru⟩
  obtain ⟨v, hv, hvu, hw, hv'⟩ := extend_with_string hk hpu hi hs
    (cover i s hi' (fun n z h ↦ has (ca n z h)))
  obtain ⟨q, hq, hqv, hw', -⟩ := extend_with_string hk hv hj ht
    (fun n z h ↦ cover j t hj' (fun n z h ↦ hbt (cb n z h)) n z (hv' j hij.symm n z h))
  have hpair := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hm)
  exact ⟨q, hq, (cohenPoset_le_iff hk).mpr ⟨hq, hG.subset hp, fun _ hz ↦
    hqv (hvu (ZFSet.mem_union.mpr (Or.inl hz)))⟩, s, hs, t, ht,
    fun n hn z hz h ↦ hqv (hw n hn z hz h), hw', _, mem_ran.mpr ⟨_, hpair⟩, hpair,
    u, hu, fun _ hz ↦ hqv (hvu (ZFSet.mem_union.mpr (Or.inr hz)))⟩

include hG hi hj hij hf he hi' hj' hd in
/-- Two different coordinates outside the support of a nice name for
a dense relation meet that relation. -/
public theorem hit_of_fresh :
    Hit ZFSet.omega rndBinSeqs R
      (ZFSet.sUnion (genericSet (cohenPoset N.carrier κ hk) G)) i j := by
  let P := cohenPoset N.carrier κ hk
  have hd' := prod_mem (M := N.carrier) rndBinSeqs_mem rndBinSeqs_mem
  obtain ⟨hf', hff⟩ := (mem_funsIn hd' (antichainsIn_mem P)).mp hf
  have hd₁ := success_def (trans hk hi) (trans hk hj) hf'
  obtain ⟨q, hq, s, hs, t, ht, hw, hw', A, -, hpair, u, hu, hqu⟩ :=
    IsGeneric.meets_of_refinements hG hd₁ (fun _ hp ↦
      success_cofinal N hk hG hi hj hij hf he hi' hj' hd hp)
  have hm := ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
  have huf : u ∈ apply F (ZFSet.pair s t) :=
    (apply_eq_of_mem (isFunction_of_isFunc hff) hpair).symm ▸ hu
  have hup := ((mem_antichainsIn P).mp (apply_mem_codomain hff hm)).2.1 huf
  have hug := hG.upward hq hup ((cohenPoset_le_iff hk).mpr ⟨hG.subset hq, hup, hqu⟩)
  have hsub : q ⊆ ZFSet.sUnion (genericSet P G) := fun _ h ↦
    ZFSet.mem_sUnion.mpr ⟨_, (mem_genericSet hG.subset).mpr hq, h⟩
  exact ⟨s, hs, t, ht, (he _ hm).mpr ⟨u, huf, hug⟩, fun n hn b hb h ↦ hsub (hw n hn b hb h),
    fun n hn b hb h ↦ hsub (hw' n hn b hb h)⟩

end TopologyByExample.Forcing.CohenPairs
