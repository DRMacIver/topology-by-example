/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Window

/-!
# Preventing an unavailable test

A non-small family of missed boxes can be added as a new promise, leaving all the
previous commitments intact. Even the second of two unavailable tests can be
prevented after the first, as the support stays unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel TreePoset PPointLimit PartitionTight PointProduct PointProduct.Single
open SplittingLimit.Frame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {K θ p q D B : ZFSet.{u}} (A : Diagram Q)

private theorem prevent_uncoded {X τ φ J : ZFSet.{u}} (S : Setting V X τ φ J)
    (hp : p ∈ S.poset.P) (h : missed V X D p ∈ proms V X J) :
    ∃ q ∈ S.poset.P, S.poset.Le q p ∧ sup q = sup p ∧ ∀ r ∈ D, ¬ S.poset.Le r q := by
  obtain ⟨hq, hl⟩ := S.insert_promise hp h
  refine ⟨_, hq, S.le_iff.mpr ⟨hq, hp, hl⟩, sup_mk, fun r hr he ↦ ?_⟩
  have he' := (S.le_iff.mp he).2.2
  have hn := S.restr_not_mem he.mem_left he' (by rw [pro_mk]; exact ZFSet.mem_insert _ _)
  rw [sup_mk] at hn
  refine hn (?_ : _ ∈ J)
  rw [show restr V X _ (sup p) (sup r) = ∅ from (ZFSet.eq_empty _).mpr fun b hb ↦ by
    obtain ⟨hb, hf⟩ := mem_restr.mp hb
    exact (ZFSet.mem_sep.mp hb).2 ⟨r, hr, he'.trans hl, hf⟩]
  exact S.ideal.empty_mem' S.fams

theorem prevent (hK : Model V θ K) (hP : Q.P ∈ K)
    (hp : p ∈ Q.P) (hpK : p ∈ K) (hD : D ∈ K) (hs : D ⊆ Q.P)
    (hn : ¬ (window A p).Available (· ∈ D)) :
    ∃ q ∈ Q.P, q ∈ K ∧ Q.Le q p ∧ sup (apply A.π q) = sup (apply A.π p) ∧
      ∀ r ∈ D, ¬ Q.Le r q := by
  have h := A.data hK hP
  have hI := A.image_model hK hP hD
  have hm := mem_proms.mpr ⟨A.single.missed_family (A.copy.map_mem hp) (hK.trans hI),
    mt (available_iff A hp (hK.trans hD) hs).mpr hn⟩
  obtain ⟨q, hq, hqp, he, hn⟩ := prevent_uncoded A.single.toSetting (A.copy.map_mem hp) hm
  have hπ := A.map_model hK hP hp hpK
  have ha := (pars_model hK (A.copy.map_mem hp) hπ).2.1
  obtain ⟨E, hE, hE'⟩ := A.single.support_relation hK h.pars h.conds (fun _ h ↦ h)
  let R (u : ZFSet.{u}) := A.single.poset.Le u (apply A.π p) ∧
    (∀ x ∈ A.τ, ZFSet.pair u x ∈ E → x ∈ sup (apply A.π p)) ∧
    ∀ r ∈ A.image D, ¬ A.single.poset.Le r u
  have hne : ∃ x, x ∈ K := ⟨_, hP⟩
  have hR : ZFSet.sep R A.single.poset.P ∈ K := by
    have ho := h.order
    have hτ := h.pars.points
    exact sep_mem_model hK h.conds (by unfold R ForcingPoset.Le; bdef hne)
  obtain ⟨u, huK, hu⟩ := hK.pick hR ⟨q, ZFSet.mem_sep.mpr ⟨hq, hqp,
    fun x _ hx ↦ he ▸ (hE' _ hq x).mp hx, hn⟩⟩
  obtain ⟨hu, hup, hsub, hn⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨r, hr, he⟩ := A.copy.onto u hu
  obtain ⟨r, hr, hrK, rfl⟩ := A.preimage hK hP hP (fun _ h ↦ h)
    (ZFSet.mem_sep.mpr ⟨hu, r, hr, (A.copy.pair_iff hr).mpr he⟩) huK
  refine ⟨r, hr, hrK, (A.copy.le_iff r hr _ hp).mpr hup, ?_, fun s hs' hl ↦ ?_⟩
  · ext x
    refine ⟨fun hx ↦ ?_, fun hx ↦ (A.single.le_iff.mp hup).2.2.1 hx⟩
    have hx' := ((mem_ctbl A.single.fams.points_mem).mp (mem_conds hu).1).2.1 hx
    exact hsub x hx' ((hE' _ hu _).mpr hx)
  · exact hn _ (ZFSet.mem_sep.mpr ⟨A.copy.map_mem (hs hs'), s, hs', (A.copy.pair_iff
      (hs hs')).mpr rfl⟩) ((A.copy.le_iff _ (hs hs') _ hr).mp hl)

theorem available_of_same_support {F : ZFSet.{u} → Prop} (hl : Q.Le q p)
    (he : sup (apply A.π q) = sup (apply A.π p)) (ha : (window A q).Available F) :
    (window A p).Available F := by
  obtain ⟨O, hO, h⟩ := ha
  refine ⟨O, hO, fun b hb hb' ↦ ?_⟩
  obtain ⟨r, hr, hm, hr'⟩ := h b hb hb'
  obtain ⟨hrq, hf⟩ := (moves_iff A hb hr).mp hm
  exact ⟨r, hr, (moves_iff A hb hr).mpr ⟨hrq.trans hl, he ▸ hf⟩, hr'⟩

theorem available_or (hK : Model V θ K) (hP : Q.P ∈ K) (hp : p ∈ Q.P) (hpK : p ∈ K)
    (hD : D ∈ K) (hs : D ⊆ Q.P) (hB : B ∈ K) (ht : B ⊆ Q.P)
    (hd : ∀ r ∈ Q.P, Q.Le r p → ∃ s ∈ Q.P, Q.Le s r ∧ (s ∈ D ∨ s ∈ B)) :
    (window A p).Available (· ∈ D) ∨ (window A p).Available (· ∈ B) := by
  by_cases h : (window A p).Available (· ∈ D)
  · exact .inl h
  right
  by_contra hn
  obtain ⟨q, hq, hqK, hqp, he, hnq⟩ := prevent A hK hP hp hpK hD hs h
  obtain ⟨r, hr, -, hrq, -, hnr⟩ := prevent A hK hP hq hqK hB ht
    (mt (available_of_same_support A hqp he) hn)
  obtain ⟨s, -, hsr, hs | hs⟩ := hd r hr (hrq.trans hqp)
  exacts [hnq s hs (hsr.trans hrq), hnr s hs hsr]

end TopologyByExample.Forcing.SplittingLimit.AtPoint
