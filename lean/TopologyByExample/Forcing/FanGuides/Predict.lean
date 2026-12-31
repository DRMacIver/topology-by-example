/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.RightAt
public import TopologyByExample.Forcing.FanGuides.Realise

/-!
# Simultaneous guide prediction

Use the diamond table to select one candidate per countable ordinal. For each set of
parameters there is an elementary submodel containing them whose dense sets and narrow
tables are exactly those predicted at its height. Thus the selected path and alternatives
are already a small guide for this particular submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A D γ Λ w u d p K θ X e b v : ZFSet.{u}}

/-- A solution to the predicted requirements is a guide for the actual submodel. -/
theorem MeetsTable.guide (hm : Model V θ K) (hg : Growth V A D γ Λ)
    (h : RightAt V A D (widthSet V A D γ Λ) w u d p X e K) (hb : b ∈ V) (hv : v ∈ V)
    (hs : MeetsTable A (finSubsetsIn V D) D γ (widthSet V A D γ Λ)
      w u d p (Model.height V K) b v) :
    Guide V K A (widthSet V A D γ Λ) (fun n ↦ apply b (zfNat n)) (fun n ↦ apply v (zfNat n)) := by
  obtain ⟨hbf, hvf, hp, hl, hd, ht⟩ := hs
  have hseq (n : ℕ) := apply_mem_codomain hbf (zfNat_mem_omega n)
  have hin (n : ℕ) := (h.word _ (hseq n)).mp (hp _ (zfNat_mem_omega n)).2.1
  refine ⟨hseq, hin, fun n ↦ (hp _ (zfNat_mem_omega n)).1,
    fun {m n} hle ↦ hl _ (zfNat_mem_omega m) _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hle),
    pairs_of_graph hb hbf, pairs_of_graph hv hvf, ?_, ?_⟩
  · intro Y hY hsub hh
    obtain ⟨i, hi, h'⟩ := hd _ (h.below hY)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨n, (h.dense _ (h.below hY) _ (hseq n) (hin n)).mp h' Y hY rfl ⟨hsub, hh⟩⟩
  intro Φ hΦ j hj hu he
  have hΦV := hm.trans hΦ
  have hn : Narrow V A (widthSet V A D γ Λ) Φ := by
    refine ⟨fun t _ Y _ Z _ ↦ hu t Y Z, j, hj, fun t h' ↦ ?_⟩
    obtain ⟨Y, hy, hy'⟩ := he t h'
    exact ⟨Y, (pair_mem_parts (trans hΦV hy)).2, hy, hy'⟩
  obtain ⟨k, hk, hh⟩ := ht _ (h.below hΦ)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨m, fun n hle Y hy x hx ↦ ?_⟩
  obtain ⟨Z, hz, hz'⟩ := he _ (hseq n)
  obtain rfl := hu _ _ _ hz hy
  have hfin := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hz').1).2).2
  have hxD := ((mem_finSubsetsIn_iff hg.range).mp hfin).1 hx
  exact hh _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hle) x hxD
    ((h.value _ (h.below hΦ) _ (hseq n) (hin n) x hxD).mpr
      ⟨Φ, hΦ, rfl, hn, (hn.eval hΦV hy).symm ▸ hx⟩)

/-- A guide for a model of the specified height, encoded by the value of a fixed table. -/
@[expose] def Predicted (V : Set ZFSet.{u}) [TransitiveModel V] (A D γ Λ T K : ZFSet.{u}) : Prop :=
  ∃ b ∈ V, ∃ v ∈ V, apply T (Model.height V K) = ZFSet.pair b v ∧
    Guide V K A (widthSet V A D γ Λ) (fun n ↦ apply b (zfNat n)) (fun n ↦ apply v (zfNat n)) ∧
    ∀ n ∈ ZFSet.omega, ZFSet.pair (insert (apply γ (apply b n)) (apply γ (apply b n)))
      (ZFSet.pair (apply b n) (apply v n)) ∈ widthSet V A D γ Λ

/-- Diamond supplies a single table predicting a small guide at the height of a suitable
model for any finite list of parameters. -/
theorem exists_prediction_of_table {d p : ZFSet.{u}} (hd : DiamondTable V d p)
    (hg : Growth V A D γ Λ)
    (hi : HasInjectionIn V (finSeqs A) (aleph1In V)) (hj : IsCountableIn V D) :
    ∃ T ∈ V, ∀ xs : List ZFSet.{u}, (∀ x ∈ xs, x ∈ V) →
      ∃ θ K, Model V θ K ∧ (∀ x ∈ xs, x ∈ K) ∧
        apply d (Model.height V K) ≠ Model.height V K ∧ Predicted V A D γ Λ T K := by
  obtain ⟨w, hw, hi⟩ := hi
  obtain ⟨u, hu, hj⟩ := hj
  have hF := finSeqs_mem_of_mem hg.base
  have hW := hg.widths.mem
  obtain ⟨T, hT, hchoice⟩ := choose_paths hg.base (finSubsetsIn_mem hg.range) hg.range hg.mem
    hW hw hu hd
  refine ⟨T, hT, fun xs hxs ↦ ?_⟩
  obtain ⟨θ, K, X, e, hm, hK, hne, hr⟩ := exists_rightAt hd hg.base hg.range hW hw hi hu hj
    (A :: finSeqs A :: γ :: xs) (by simpa [hg.base, hF, hg.mem] using hxs)
  simp only [List.mem_cons, forall_eq_or_imp] at hK
  obtain ⟨hA, hf, hγ, hxs'⟩ := hK
  obtain ⟨b, hb, v, hv, he, hs⟩ := hchoice _ hm.height_mem
    (exists_meetsTable hg hm hA hf hγ hr)
  exact ⟨θ, K, hm, hxs', hne, b, hb, v, hv, he, hs.guide hm hg hr hb hv,
    fun n hn ↦ (hs.2.2.1 n hn).2.2⟩

/-- The prediction theorem without a prescribed diamond table. -/
theorem exists_prediction (hd : DiamondIn V) (hg : Growth V A D γ Λ)
    (hi : HasInjectionIn V (finSeqs A) (aleph1In V)) (hj : IsCountableIn V D) :
    ∃ T ∈ V, ∀ xs : List ZFSet.{u}, (∀ x ∈ xs, x ∈ V) →
      ∃ θ K, Model V θ K ∧ (∀ x ∈ xs, x ∈ K) ∧ Predicted V A D γ Λ T K := by
  obtain ⟨d, p, hd⟩ := DiamondTable.exists_table hd
  obtain ⟨T, hT, h⟩ := exists_prediction_of_table hd hg hi hj
  refine ⟨T, hT, fun xs hxs ↦ ?_⟩
  obtain ⟨θ, K, hm, hk, -, hp⟩ := h xs hxs
  exact ⟨θ, K, hm, hk, hp⟩

end TopologyByExample.Forcing.FanIteration
