/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Fault

/-!
# Correctness of the certificate

If a certificate occurs in the filter then the proposed predictor
fails on a positive ordinal closed under the specified function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open CoherentNormality

variable {M : CTM.{u}} {D : Edges.{u}} {B a b c E Q R H s e m t f r X Y A : ZFSet.{u}}
variable {G : Set ZFSet.{u}} {h : Run M D B}

/-- The bits of A are read from the marks on strip a. -/
def Bits (G : Set ZFSet.{u}) (a A : ZFSet.{u}) : Prop :=
  ∀ t ∈ G, ∀ e ∈ aleph1In M.carrier, ∀ v, mark a e v ∈ t → (e ∈ A ↔ v = zfNat 1)

theorem Reading.shrink (hr : Reading h G b (ZFSet.prod (aleph1In M.carrier)
    (aleph1In M.carrier)) r R) (hG : IsGeneric h.order G)
    (hf : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) r)
    (hs : s ∈ G) (he : e ∈ aleph1In M.carrier) (hc : Closed R e s) :
    ∀ x ∈ e, ∀ i, ZFSet.pair x i ∈ r → i ∈ e ∧ Accept R (ZFSet.pair x i) s := by
  intro x hx i hi
  obtain ⟨j, hj, ha⟩ := hc x hx
  have hu := isOrdinal_aleph1In.subset_of_mem he
  have hjr := hr.positive hG (ZFSet.pair_mem_prod.mpr ⟨hu hx, hu hj⟩) hs ha
  obtain rfl := (isFunction_of_isFunc hf).2 _ _ _ hi hjr
  exact ⟨hj, ha⟩

theorem Prepared.correct (hp : Prepared E Q R H e s) (hG : IsGeneric h.order G)
    (hq : Reading h G a (indices (aleph1In M.carrier)) Y Q)
    (hr : Reading h G b (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) r R)
    (hf : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) r)
    (hs : s ∈ G) (he : e ∈ aleph1In M.carrier) (hm : m ∈ ZFSet.omega) :
    Forecast Q R s e m ↔ Answers (aleph1In M.carrier) Y r e m := by
  have hu := isOrdinal_aleph1In.subset_of_mem he
  have hl (x i) (hx : x ∈ e) (hi : i ∈ e) : entry e m x i ∈ localIndices e :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hm⟩,
      ZFSet.pair_mem_prod.mpr ⟨hx, hi⟩⟩
  constructor
  · rintro ⟨x, hx, i, hi, hxr, hxq⟩
    exact ⟨x, hx, i, hu hi, hr.positive hG (ZFSet.pair_mem_prod.mpr ⟨hu hx, hu hi⟩) hs hxr,
      hq.positive hG (local_sub he (hl _ _ hx hi)) hs hxq⟩
  rintro ⟨x, hx, i, -, hxr, hxq⟩
  obtain ⟨hi, ha⟩ := hr.shrink hG hf hs he hp.2.2.1 x hx i hxr
  have hxi := hl x i hx hi
  exact ⟨x, hx, i, hi, ha, (hp.2.2.2.2 _ hxi).resolve_right
    fun hn ↦ hq.negative hG (local_sub he hxi) hs hn hxq⟩

theorem Fault.fails (hG : IsGeneric h.order G) (ht : t ∈ G)
    (hw : Fault h.order.P (aleph1In M.carrier) a E Q R H t)
    (hx : Reading h G a (aleph1In M.carrier) X E)
    (hq : Reading h G a (indices (aleph1In M.carrier)) Y Q)
    (hr : Reading h G b (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) r R)
    (hf : Reading h G c (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) f H)
    (hrr : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) r)
    (hff : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f)
    (hb : Bits (M := M) G a A) :
    FailsBelow (aleph1In M.carrier) ZFSet.omega X Y A r f := by
  obtain ⟨s, hs, hst, e, he, hp, hw⟩ := hw
  have hg := hG.upward ht hs (h.le.mpr ⟨hG.subset ht, hs, hst⟩)
  have hc := hf.shrink hG hff hg he hp.2.2.2.1
  refine ⟨e, he, hx.positive hG he hg hp.2.1, ⟨⟨_, isOrdinal_aleph1In.subset_of_mem he hp.1,
    hp.1⟩, fun x hx i _ hi ↦ (hc x hx i hi).1⟩, ?_⟩
  rcases hw with ⟨hz, ho⟩ | ⟨hu, hn⟩
  · refine .inr ⟨fun ha ↦ Nat.zero_ne_one (zfNat_injective ((hb t ht e he _ hz).mp ha)),
      fun n hn ↦ ?_⟩
    obtain ⟨m, hm, hnm, hy⟩ := ho n hn
    exact ⟨m, hm, hnm, (hp.correct hG hq hr hrr hg he hm).mp hy⟩
  refine .inl ⟨(hb t ht e he _ hu).mpr rfl, fun n hn' ↦ ?_⟩
  unfold Often at hn
  push Not at hn
  obtain ⟨k, hk, hno⟩ := hn
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn'
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
  have hm := zfNat_mem_omega.{u} (max i j + 1)
  exact ⟨_, hm, zfNat_mem_iff.mpr (by omega), fun hy ↦
    hno _ hm (zfNat_mem_iff.mpr (by omega)) ((hp.correct hG hq hr hrr hg he hm).mpr hy)⟩

end TopologyByExample.Forcing.VariableLadders
