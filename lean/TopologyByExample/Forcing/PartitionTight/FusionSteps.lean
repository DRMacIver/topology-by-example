/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Forced
import TopologyByExample.Forcing.LaverHitting.Fusion
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Meeting countably many predensity requirements by fusion

A family can be treated by fusion if each requirement can be met at
an arbitrary fusion level, while keeping the current condition in the
countable submodel. This applies in particular to traces of dense sets.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {θ N A L K I D p q : ZFSet.{u}}

/-- Fuse countably many requirements inside `N`. -/
theorem Fusing.fusion (h : Fusing V Q L K I) (hn : N ∈ V)
    (ha : A ∈ V) (hc : IsCountableIn V A) (hpN : p ∈ N) (hp : p ∈ Q.P)
    (step : ∀ E ∈ A, ∀ n : ℕ, ∀ x ∈ N, x ∈ Q.P → ∃ y ∈ N,
      ZFSet.pair (zfNat n) (ZFSet.pair y x) ∈ L ∧ IsPredenseBelow Q E y) :
    ∃ q, Q.Le q p ∧ ∀ E ∈ A, IsPredenseBelow Q E q := by
  rcases (isCountableIn_iff_empty_or_surj ha).mp hc with rfl | ⟨g, hg, hf, hs⟩
  · exact ⟨p, .refl hp, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  let R (n x y : ZFSet.{u}) := ZFSet.pair n (ZFSet.pair y x) ∈ L ∧
    ∃ E ∈ A, ZFSet.pair n E ∈ g ∧ IsPredenseBelow Q E y
  have hL := h.mem
  have hm := TransitiveModel.trans (M := V)
  have hR : Definable3 V R :=
    (show Definable3 V (fun n x y ↦ ZFSet.pair n (ZFSet.pair y x) ∈ L) from by zfdef).and
      (DefinablePred.bex_const hm ha
        ((Delta0Pred.pair_mem_const hm TransitiveModel.nonempty hg 1 0).toDefinable.and
          ((LaverHitting.definable2_predense Q).reindex (fun | 0 => 0 | _ => 3))))
  obtain ⟨f, hfv, hff, hstart, hstep⟩ := exists_sequence_of_definable
    (inter_mem Q.P_mem hn) (ZFSet.mem_inter.mpr ⟨hp, hpN⟩) hR (by
      intro n hn x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hE := apply_mem_codomain hf hn
      obtain ⟨hxp, hxn⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨y, hyn, hy, he⟩ := step _ hE n x hxn hxp
      exact ⟨y, ZFSet.mem_inter.mpr ⟨(h.le n _ _ hy).mem_left, hyn⟩, hy, _, hE,
        pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn), he⟩)
  have hf' : ZFSet.IsFunc ZFSet.omega Q.P f := by
    refine ⟨fun z hz ↦ ?_, hff.2⟩
    obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.mem_inter.mp hy).1⟩
  obtain ⟨q, _, hq⟩ := h.fuse f hfv hf' fun n ↦ (hstep _ (zfNat_mem_omega n)).1
  refine ⟨q, hstart ▸ h.le 0 _ _ (hq 0), fun E he ↦ ?_⟩
  obtain ⟨n, hn, hnE⟩ := hs E he
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨E', _, hnE', hpre⟩ := (hstep _ hn).2
  obtain rfl := (isFunction_of_isFunc hf).2 _ _ _ hnE hnE'
  exact fun r hr ↦ hpre r (hr.trans (h.le (n + 1) _ _ (hq _)))

/-- The conditions `c` such that the pieces of `c` which are below members of `D` are predense
below `c`. -/
@[expose] def pieceSet (Q : ForcingPoset V) (K I D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ ∀ r ∈ Q.P, ZFSet.pair r c ∈ Q.le → ∃ t ∈ I, ∃ a ∈ Q.P,
    ZFSet.pair t (ZFSet.pair a c) ∈ K ∧ (∃ d ∈ D, ZFSet.pair a d ∈ Q.le) ∧
      ∃ r' ∈ Q.P, ZFSet.pair r' r ∈ Q.le ∧ ZFSet.pair r' a ∈ Q.le) Q.P

theorem exists_pieceSet (h : Fusing V Q L K I) (hDV : D ∈ V)
    (hD : ∀ r ∈ Q.P, ∃ d ∈ D, Q.Le d r) (n : ℕ) {r : ZFSet.{u}} (hr : r ∈ Q.P) :
    ∃ c ∈ pieceSet Q K I D, ZFSet.pair (zfNat n) (ZFSet.pair c r) ∈ L := by
  have hP := Q.P_mem
  have hl := Q.le_mem
  have hD' : ZFSet.sep (fun a ↦ ∃ d ∈ D, ZFSet.pair a d ∈ Q.le) Q.P ∈ V :=
    sep_mem_of_definable (by zfdef) hP
  obtain ⟨q, hq, E, -, hE, hpre⟩ := h.fin _ hD' ZFSet.sep_subset (fun a ha b hb ↦ by
    obtain ⟨-, d, hd, had⟩ := ZFSet.mem_sep.mp ha
    exact ZFSet.mem_sep.mpr ⟨hb.mem_left, d, hd, hb.trans had⟩) r hr (fun a ha ↦ by
      obtain ⟨d, hd, hda⟩ := hD a ha.mem_left
      exact ⟨d, ZFSet.mem_sep.mpr ⟨hda.mem_left, d, hd, Q.le_refl d hda.mem_left⟩, hda⟩) n
  refine ⟨q, ZFSet.mem_sep.mpr ⟨(h.le n q r hq).mem_left, fun b _ hb ↦ ?_⟩, hq⟩
  obtain ⟨a, ha, r', h1, h2⟩ := hpre b hb
  obtain ⟨h3, t, ht, h4⟩ := hE a ha
  obtain ⟨h5, h6⟩ := ZFSet.mem_sep.mp h3
  exact ⟨t, ht, a, h5, h4, h6, r', h1.mem_left, h1, h2⟩

/-- A condition in the submodel whose pieces meet a dense set
has the trace of that set predense below it. -/
theorem Fusing.predense_trace (h : Fusing V Q L K I) (hm : Model V θ N)
    (hP : Q.P ∈ N) (hl : Q.le ∈ N) (hK : K ∈ N) (hIN : ∀ t ∈ I, t ∈ N)
    (hD : D ∈ N) (hq : q ∈ N) (hqD : q ∈ pieceSet Q K I D) :
    IsPredenseBelow Q (D ∩ N) q := by
  have hne : ∃ x, x ∈ N := ⟨_, hP⟩
  intro v hv
  obtain ⟨t, ht, a, haP, ha, had, w, -, hwv, hwa⟩ := (ZFSet.mem_sep.mp hqD).2 v hv.mem_left hv
  have htN := hIN t ht
  obtain ⟨a', haN, ha'⟩ := hm.pick (sep_mem_model hm hP (R := fun a ↦
    ZFSet.pair t (ZFSet.pair a q) ∈ K) (by bdef hne)) ⟨a, ZFSet.mem_sep.mpr ⟨haP, ha⟩⟩
  obtain rfl := h.func _ _ _ _ ha (ZFSet.mem_sep.mp ha').2
  obtain ⟨d, hdN, hd⟩ := hm.pick (sep_mem_model hm hD (R := fun d ↦ ZFSet.pair a d ∈ Q.le)
    (by bdef hne)) (by
      obtain ⟨d, hd, h1⟩ := had
      exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, h1⟩⟩)
  obtain ⟨hdD, hd⟩ := ZFSet.mem_sep.mp hd
  have hd : Q.Le a d := hd
  have hwa : Q.Le w a := hwa
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, w, hwa.mem_left, hwv, hwa.trans hd⟩

/-- Predensity of a dense trace can be arranged at any fusion level. -/
theorem Fusing.trace (h : Fusing V Q L K I) (A : ArithModel V θ N)
    (hP : Q.P ∈ N) (hl : Q.le ∈ N) (hL : L ∈ N) (hK : K ∈ N)
    (hI : I ∈ N) (hIN : ∀ t ∈ I, t ∈ N)
    (hD : D ∈ N) (hd : Q.IsDense D) (n : ℕ) (hpN : p ∈ N) (hp : p ∈ Q.P) :
    ∃ q ∈ N, ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L ∧ IsPredenseBelow Q (D ∩ N) q := by
  have hne := A.nonempty
  have hn := A.nat n
  have hE : pieceSet Q K I D ∈ N := sep_mem_model A.model hP (by bdef hne)
  obtain ⟨u, hu, hu'⟩ := exists_pieceSet h (A.model.trans hD) hd n hp
  obtain ⟨q, hq, hm⟩ := A.model.pick (sep_mem_model A.model hE
    (R := fun q ↦ ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L) (by bdef hne))
    ⟨u, ZFSet.mem_sep.mpr ⟨hu, hu'⟩⟩
  obtain ⟨hqD, hle⟩ := ZFSet.mem_sep.mp hm
  exact ⟨q, hq, hle, h.predense_trace A.model hP hl hK hIN hD hq hqD⟩

end TopologyByExample.Forcing.PartitionTight
