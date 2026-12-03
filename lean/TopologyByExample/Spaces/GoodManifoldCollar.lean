/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCarrier

/-!
# Stretching a bounded long-ray collar

An order isomorphism between two closed terminal intervals extends by the
identity below their common left endpoint. Restricting to the open initial
intervals gives a homeomorphism which changes only the terminal collar. Every
bounded long-ray interval has the order isomorphisms needed here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology

namespace TopologyByExample.GoodManifold

/-- Closed bounded long-ray intervals of positive length have the same order type. -/
theorem nonempty_orderIso_longRay_Icc {c b d : LongRay} (hcb : c < b) (hcd : c < d) :
    Nonempty (Icc c b ≃o Icc c d) := by
  have interval (v : LongRay) (hcv : c < v) : Nonempty (Icc c v ≃o Icc (0 : ℝ) 1) := by
    let a := Order.succ (ofLex v).1
    apply nonempty_orderIso_Icc_of_countable_dense hcv (LongRay.countable_denseSet a)
    intro x y _ hxy hyv
    apply LongRay.exists_mem_denseSet hxy
    exact hyv.trans (LongRay.lt_toLex_succ v).le
  obtain ⟨e⟩ := interval b hcb
  obtain ⟨f⟩ := interval d hcd
  exact ⟨e.trans f.symm⟩

/-- An isomorphism of closed intervals preserves their common left endpoint. -/
theorem intervalIso_left {c b d : LongRay} (hcb : c ≤ b) (hcd : c ≤ d)
    (e : Icc c b ≃o Icc c d) : (e ⟨c, le_rfl, hcb⟩).val = c := by
  apply le_antisymm
  · have h := e.monotone (show (⟨c, le_rfl, hcb⟩ : Icc c b) ≤ e.symm ⟨c, le_rfl, hcd⟩
      from (e.symm _).property.1)
    change (e ⟨c, le_rfl, hcb⟩).val ≤ (e (e.symm ⟨c, le_rfl, hcd⟩)).val at h
    simpa only [OrderIso.apply_symm_apply] using h
  · exact (e _).property.1

/-- An isomorphism of closed intervals preserves their right endpoints. -/
theorem intervalIso_right {c b d : LongRay} (hcb : c ≤ b) (hcd : c ≤ d)
    (e : Icc c b ≃o Icc c d) : (e ⟨b, hcb, le_rfl⟩).val = d := by
  apply le_antisymm
  · exact (e _).property.2
  · have h := e.monotone (show e.symm ⟨d, hcd, le_rfl⟩ ≤ (⟨b, hcb, le_rfl⟩ : Icc c b)
      from (e.symm _).property.2)
    change (e (e.symm ⟨d, hcd, le_rfl⟩)).val ≤ (e ⟨b, hcb, le_rfl⟩).val at h
    simpa only [OrderIso.apply_symm_apply] using h

/-- Extend a closed terminal-interval isomorphism by the identity below its left endpoint. -/
def collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) : Ioo (⊥ : LongRay) d :=
  if h : p.val ≤ c then ⟨p.val, p.property.1, h.trans_lt hcd⟩ else
    ⟨e ⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩,
      hc.trans_le (e _).property.1, by
        have ht := e.strictMono (show (⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩ : Icc c b) <
          ⟨b, hcb.le, le_rfl⟩ from p.property.2)
        change (e ⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩).val <
          (e ⟨b, hcb.le, le_rfl⟩).val at ht
        simpa only [intervalIso_right hcb.le hcd.le e] using ht⟩

/-- The collar map fixes all points below the chosen collar. -/
theorem collarMap_of_le {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) (hp : p.val ≤ c) :
    (collarMap hc hcb hcd e p).val = p.val := by simp [collarMap, hp]

/-- A point strictly inside the changed collar stays strictly above its left endpoint. -/
theorem collarMap_gt {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) (hp : c < p.val) :
    c < (collarMap hc hcb hcd e p).val := by
  simp only [collarMap, not_le.mpr hp, dite_false]
  have h := e.strictMono (show (⟨c, le_rfl, hcb.le⟩ : Icc c b) <
    ⟨p.val, hp.le, p.property.2.le⟩ from hp)
  change (e ⟨c, le_rfl, hcb.le⟩).val < (e ⟨p.val, hp.le, p.property.2.le⟩).val at h
  simpa only [intervalIso_left hcb.le hcd.le e] using h

/-- The extended map is strictly increasing across the unchanged and changed pieces. -/
theorem strictMono_collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : StrictMono (collarMap hc hcb hcd e) := by
  intro p q hpq
  change (collarMap hc hcb hcd e p).val < (collarMap hc hcb hcd e q).val
  by_cases hp : p.val ≤ c
  · rw [collarMap_of_le hc hcb hcd e p hp]
    by_cases hq : q.val ≤ c
    · rw [collarMap_of_le hc hcb hcd e q hq]
      exact hpq
    · exact hp.trans_lt (collarMap_gt hc hcb hcd e q (lt_of_not_ge hq))
  · have hq : ¬q.val ≤ c := not_le.mpr ((lt_of_not_ge hp).trans hpq)
    simp only [collarMap, hp, hq, dite_false]
    exact e.strictMono hpq

/-- The collar map reaches the entire enlarged open initial interval. -/
theorem surjective_collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : Function.Surjective (collarMap hc hcb hcd e) := by
  intro q
  by_cases hq : q.val ≤ c
  · refine ⟨⟨q.val, q.property.1, hq.trans_lt hcb⟩, ?_⟩
    apply Subtype.ext
    exact collarMap_of_le hc hcb hcd e _ hq
  · let r : Icc c b := e.symm ⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩
    have hcr : c < r.val := by
      have h := e.symm.strictMono (show (⟨c, le_rfl, hcd.le⟩ : Icc c d) <
        ⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩ from lt_of_not_ge hq)
      change (e.symm ⟨c, le_rfl, hcd.le⟩).val < r.val at h
      simpa only [intervalIso_left hcd.le hcb.le e.symm] using h
    have hrb : r.val < b := by
      have h := e.symm.strictMono (show (⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩ :
        Icc c d) < ⟨d, hcd.le, le_rfl⟩ from q.property.2)
      change r.val < (e.symm ⟨d, hcd.le, le_rfl⟩).val at h
      simpa only [intervalIso_right hcd.le hcb.le e.symm] using h
    refine ⟨⟨r.val, hc.trans hcr, hrb⟩, ?_⟩
    apply Subtype.ext
    simp only [collarMap, not_le.mpr hcr, dite_false]
    exact congrArg Subtype.val (e.apply_symm_apply _)

/-- The collar stretch as an order isomorphism of open initial intervals. -/
def collarOrderIso {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : Ioo (⊥ : LongRay) b ≃o Ioo (⊥ : LongRay) d :=
  StrictMono.orderIsoOfSurjective (collarMap hc hcb hcd e)
    (strictMono_collarMap hc hcb hcd e) (surjective_collarMap hc hcb hcd e)

end TopologyByExample.GoodManifold
