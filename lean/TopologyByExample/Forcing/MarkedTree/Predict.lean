/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Protected
public import TopologyByExample.Forcing.ThinSets.Proper

/-!
# Deciding reflection requests in the ideal forcing

For each table consider the rows attainable on every tail of some member
of the ideal. If a row is attainable at the given height, reflect such a
row and meet it in the submodel. Otherwise the sets avoiding this row
are cofinal modulo finite. Promise to use only one of those sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit PartitionTight ThinSets
open FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd fst_mem snd_mem)

namespace Ideal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ θ' K W X I p q a c δ f D A : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

/-- A refinement of a condition in the given row of a table. -/
def Hits (Q : ForcingPoset V) (D δ q : ZFSet.{u}) : Prop :=
  ∃ u ∈ Q.P, ZFSet.pair u δ ∈ D ∧ Q.Le q u

private def Fits (I b q a f : ZFSet.{u}) : Prop :=
  ∃ t ∈ I, ∃ y ∈ q, ∃ r ∈ y, q = ZFSet.pair t r ∧ ∀ x ∈ t, x ∉ b → x ∈ a ∧ x ∉ f

private theorem fits_iff (hq : q ∈ conds V X I) :
    Fits I (fst p) q a f ↔ ∀ x ∈ fst q, x ∉ fst p → x ∈ a ∧ x ∉ f := by
  constructor
  · rintro ⟨t, -, y, -, r, -, rfl, h⟩
    rwa [fst_pair]
  · intro h
    refine ⟨_, (mem_conds hq).1, {fst q, snd q}, ?_, snd q, ZFSet.mem_pair.mpr (.inr rfl), ?_, h⟩
    · rw [eq_cond hq, ThinSets.cond, fst_pair, snd_pair]
      exact ZFSet.mem_pair.mpr (.inr rfl)
    · rw [eq_cond hq, ThinSets.cond, fst_pair, snd_pair]

private def Attainable (Q : ForcingPoset V) (I T p D δ : ZFSet.{u}) : Prop :=
  ∃ a ∈ I, ∀ f ∈ T, ∃ q ∈ Q.P, Hits Q D δ q ∧ Q.Le q p ∧ Fits I (fst p) q a f

/-- The positive alternative. No restriction on `δ` is needed, since
attainability itself puts the row in the support of the table. -/
private theorem attain (S : IsPIdeal V X I) (hK : Model V θ K) (hP : S.poset.P ∈ K)
    (hl : S.poset.le ∈ K) (hp : p ∈ conds V X I) (hpK : p ∈ K) (hD : D ∈ K)
    (hA : A ⊆ K) (hrel : Reflects K δ A) (hc : ThinSets.Bounds I 𝒯 K c)
    (h : Attainable S.poset I 𝒯 p D δ) :
    ∃ q ∈ K, S.poset.Le q p ∧ (∀ x ∈ fst q, x ∉ fst p → x ∈ c) ∧
      ∃ a ∈ A, Hits S.poset D a q := by
  obtain ⟨hb, -, hi, ht⟩ := components hK hp hpK
  have he : ∃ x, x ∈ K := ⟨_, hpK⟩
  let U := ZFSet.sUnion (ZFSet.sUnion D)
  have hu : U ∈ K := hK.sUnion_mem (hK.sUnion_mem hD)
  let B := ZFSet.sep (Attainable S.poset I 𝒯 p D) U
  have hB : B ∈ K := sep_mem_model hK hu (by unfold Attainable Hits Fits ForcingPoset.Le; bdef he)
  have hd : δ ∈ B := by
    refine ZFSet.mem_sep.mpr ⟨?_, h⟩
    obtain ⟨_, -, h⟩ := h
    obtain ⟨_, -, ⟨_, -, hu, -⟩, -⟩ := h _ (empty_mem_finSubsetsIn S.space)
    exact snd_mem_sUnion_sUnion hu
  obtain ⟨a, ha, haB⟩ := hrel _ hB hd
  have haK := hA ha
  let E := ZFSet.sep (Hits S.poset D a) S.poset.P
  have hE : E ∈ K := sep_mem_model hK hP (by unfold Hits ForcingPoset.Le; bdef he)
  have h' : ∃ b ∈ I, ∀ f ∈ 𝒯, ∃ q ∈ E, S.poset.Le q p ∧
      ∀ x ∈ fst q, x ∉ fst p → x ∈ b ∧ x ∉ f := by
    obtain ⟨-, b, hb, hh⟩ := ZFSet.mem_sep.mp haB
    refine ⟨b, hb, fun f hf ↦ ?_⟩
    obtain ⟨q, hq, hh, hl, hfit⟩ := hh f hf
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hh⟩, hl, (fits_iff hq).mp hfit⟩
  obtain ⟨q, hq, hk, hqp, hfit⟩ := S.step_of_catch hK hl hp hpK hE h' hc
  exact ⟨q, hk, hqp, hfit, a, ha, (ZFSet.mem_sep.mp hq).2⟩

/-- If no member of the ideal catches the given row, the sets on which the
row cannot be attained form a cofinal family. The promise based on this
family precludes any future response on that row. -/
private theorem avoid (S : IsPIdeal V X I) (hW : Model V θ' W) (hP : S.poset.P ∈ W)
    (hl : S.poset.le ∈ W) (hp : p ∈ conds V X I) (hpW : p ∈ W) (hD : D ∈ W) (hδ : δ ∈ W)
    (hc : c ∈ I) (hb : ThinSets.Bounds I 𝒯 W c)
    (h : ¬ Attainable S.poset I 𝒯 p D δ) :
    ∃ d ∈ I, ThinSets.Bounds I 𝒯 W d ∧ d ⊆ c ∧ ∃ z ∈ W, z ∈ base V I ∧
      ThinSets.Keeps I 𝒯 z (fst p) d ∧
      ∀ v ∈ S.poset.P, S.poset.Le v p → Hits S.poset D δ v → z ∉ promises v := by
  obtain ⟨hbW, -, hi, -⟩ := components hW hp hpW
  have he : ∃ x, x ∈ W := ⟨_, hpW⟩
  have heW := elemSubmodel_empty_mem hW.mem hW.regular hW.omega hW.elem.2.2 he
  let Avoid := fun a ↦ ¬ ∃ q ∈ S.poset.P, Hits S.poset D δ q ∧
    S.poset.Le q p ∧ Fits I (fst p) q a ∅
  let B := ZFSet.sep Avoid I
  have hB : B ∈ W := sep_mem_model hW hi (by unfold Avoid Hits Fits ForcingPoset.Le; bdef he)
  have hco : Cofinal I 𝒯 B := by
    intro a ha
    by_contra hn
    refine h ⟨a, ha, fun f hf ↦ ?_⟩
    have hsub : a \ f ⊆ a := fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
    have hf' := S.mono (sdiff_mem (trans S.mem ha) (mem_of_mem_finSubsetsIn S.space hf)) hsub ha
    have hv : ¬ Avoid (a \ f) := fun h ↦ hn ⟨_, ZFSet.mem_sep.mpr ⟨hf', h⟩,
      f, hf, fun _ hx hh ↦ ZFSet.mem_sdiff.mpr ⟨hx, hh⟩⟩
    obtain ⟨q, hq, hit, hqp, hfit⟩ := not_not.mp hv
    refine ⟨q, hq, hit, hqp, (fits_iff hq).mpr fun x hx hx' ↦ ?_⟩
    exact ZFSet.mem_sdiff.mp (((fits_iff hq).mp hfit) x hx hx').1
  let z := ZFSet.pair (fst p) B
  have hz : z ∈ W := hW.pair hbW hB
  have hz' : z ∈ base V I := ZFSet.pair_mem_prod.mpr
    ⟨(mem_conds hp).1, (mem_powersetIn S.mem).mpr ⟨hW.trans hB, ZFSet.sep_subset⟩⟩
  have hkeep : ThinSets.Keeps I 𝒯 z (fst p) ∅ := by
    simp only [ThinSets.Keeps, z, fst_pair, snd_pair]
    intro a ha
    obtain ⟨e, he, he'⟩ := hco a ha
    exact ⟨e, he, he', fun _ hx hn ↦ (hn hx).elim, ZFSet.empty_subset _⟩
  obtain ⟨f, hf, hk⟩ := S.tail (hW.trans hz) (hW.trans hbW) hkeep hc
  have hs : c \ f ⊆ c := fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
  refine ⟨_, S.mono (sdiff_mem (trans S.mem hc) (mem_of_mem_finSubsetsIn S.space hf)) hs hc,
    hb.tail S.space hf, hs, z, hz, hz', hk, fun v hv hvp hit hzv ↦ ?_⟩
  have ht := (mem_conds hv).2.2 z hzv
  simp only [ThinSets.Keeps, z, fst_pair, snd_pair] at ht
  obtain ⟨e, he, -, hfit, -⟩ := ht _ S.empty
  exact (ZFSet.mem_sep.mp he).2 ⟨v, hv, hit, hvp,
    (fits_iff hv).mpr fun x hx hn ↦ ⟨hfit _ hx hn, ZFSet.notMem_empty _⟩⟩

/-- At the chosen stage, meet a reflected row or use a promise compatible
with the remaining allowance to rule out the original row. -/
def Demand (Q : ForcingPoset V) (I T K W δ A D q c : ZFSet.{u}) : Prop :=
  D ∈ K → (∃ a ∈ A, Hits Q D a q) ∨ ∃ z ∈ W, z ∈ base V I ∧
    ThinSets.Keeps I T z (fst q) c ∧
    ∀ v ∈ Q.P, Q.Le v q → Hits Q D δ v → z ∉ promises v

theorem demand_def (S : IsPIdeal V X I) (hK : K ∈ V) (hW : W ∈ V)
    (hδ : δ ∈ V) (hA : A ∈ V) : Definable3 V (Demand S.poset I 𝒯 K W δ A) := by
  have hp := S.poset.P_mem
  have hl := S.poset.le_mem
  have hi := S.mem
  have ht := finSubsetsIn_mem S.space
  have hb := S.base_mem
  unfold Demand Hits ForcingPoset.Le ThinSets.Keeps Almost promises
  zfdef [definable_fst, definable_snd] <;>
    first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

theorem exists_demand (S : IsPIdeal V X I) (hK : Model V θ K) (hW : Model V θ' W)
    (hw : K ⊆ W) (hP : S.poset.P ∈ K) (hl : S.poset.le ∈ K)
    (hp : p ∈ conds V X I) (hpK : p ∈ K) (hδ : δ ∈ W)
    (hA : A ⊆ K) (hrel : Reflects K δ A) (hc : c ∈ I) (hb : ThinSets.Bounds I 𝒯 W c) :
    ∃ q ∈ K, ∃ d ∈ I, S.poset.Le q p ∧ ThinSets.Bounds I 𝒯 W d ∧ d ⊆ c ∧
      (∀ i ∈ fst q, i ∉ fst p → i ∈ c) ∧ Demand S.poset I 𝒯 K W δ A D q d := by
  by_cases hD : D ∈ K
  · by_cases h : Attainable S.poset I 𝒯 p D δ
    · obtain ⟨q, hk, hqp, hfit, hit⟩ := attain S hK hP hl hp hpK hD hA hrel
        (fun _ ha haK ↦ hb _ ha (hw haK)) h
      exact ⟨q, hk, c, hc, hqp, hb, subset_rfl, hfit, fun _ ↦ .inl hit⟩
    obtain ⟨d, hd, hd', hs, ha⟩ := avoid S hW (hw hP) (hw hl) hp (hw hpK) (hw hD) hδ hc hb h
    exact ⟨p, hpK, d, hd, .refl hp, hd', hs, fun _ h hn ↦ (hn h).elim, fun _ ↦ .inr ha⟩
  exact ⟨p, hpK, c, hc, .refl hp, hb, subset_rfl,
    fun _ h hn ↦ (hn h).elim, fun h ↦ (hD h).elim⟩

end Ideal

end TopologyByExample.Forcing.MarkedTree
