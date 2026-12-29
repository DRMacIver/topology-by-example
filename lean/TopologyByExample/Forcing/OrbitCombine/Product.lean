/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.PropertyK
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Preserving the chain condition in triple products

One can check the countable chain condition of a triple product by combining
the first two coordinates in another order. The projection from that order
onto pairs need only preserve extensions. The first factor may itself use
several names for each condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitCombine

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q U T : ForcingPoset V}

private theorem compat {p q u p' q' u' : ZFSet.{u}}
    (hp : p ∈ P.P) (hq : q ∈ Q.P) (hu : u ∈ U.P)
    (hp' : p' ∈ P.P) (hq' : q' ∈ Q.P) (hu' : u' ∈ U.P) :
    (prodPoset P (prodPoset Q U)).Compat
      (ZFSet.pair p (ZFSet.pair q u)) (ZFSet.pair p' (ZFSet.pair q' u')) ↔
      P.Compat p p' ∧ Q.Compat q q' ∧ U.Compat u u' :=
  (prodPoset_compat_iff (Q := prodPoset Q U) hp (ZFSet.pair_mem_prod.mpr ⟨hq, hu⟩)
    hp' (ZFSet.pair_mem_prod.mpr ⟨hq', hu'⟩)).trans
      (and_congr_right fun _ ↦ prodPoset_compat_iff hq hu hq' hu')

/-- Swap the first two factors. -/
theorem rotate (h : HasCCC V (prodPoset Q (prodPoset P U))) :
    HasCCC V (prodPoset P (prodPoset Q U)) := by
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hU := U.P_mem
  refine h.of_relation
    (R := fun x y ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P, ∃ u ∈ U.P,
      x = ZFSet.pair p (ZFSet.pair q u) ∧ y = ZFSet.pair q (ZFSet.pair p u))
    (by zfdef) (fun x hx ↦ ?_) ?_
  · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨q, hq, u, hu, rfl⟩ := ZFSet.mem_prod.mp ht
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.pair_mem_prod.mpr ⟨hp, hu⟩⟩,
      p, hp, q, hq, u, hu, rfl, rfl⟩
  rintro _ - _ - _ - _ - ⟨p, hp, q, hq, u, hu, rfl, rfl⟩
    ⟨p', hp', q', hq', u', hu', rfl, rfl⟩ hc
  obtain ⟨hq₁, hp₁, hu₁⟩ := (compat hq hp hu hq' hp' hu').mp hc
  exact (compat hp hq hu hp' hq' hu').mpr ⟨hp₁, hq₁, hu₁⟩

/-- Adjoin a singleton as the third factor. -/
theorem point (h : HasCCC V (prodPoset P Q)) (hu : ∀ u ∈ U.P, u = U.one) :
    HasCCC V (prodPoset P (prodPoset Q U)) := by
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hU := U.one_mem
  refine h.of_relation
    (R := fun x y ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P,
      x = ZFSet.pair p (ZFSet.pair q U.one) ∧ y = ZFSet.pair p q)
    (by zfdef) (fun x hx ↦ ?_) ?_
  · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨q, hq, u, hu', rfl⟩ := ZFSet.mem_prod.mp ht
    rw [hu u hu']
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, p, hp, q, hq, rfl, rfl⟩
  rintro _ - _ - _ - _ - ⟨p, hp, q, hq, rfl, rfl⟩ ⟨p', hp', q', hq', rfl, rfl⟩ hc
  obtain ⟨h₁, h₂⟩ := (prodPoset_compat_iff hp hq hp' hq').mp hc
  exact (compat hp hq U.one_mem_P hp' hq' U.one_mem_P).mpr ⟨h₁, h₂, .refl U.one_mem_P⟩

/-- Combine the first two coordinates in an order projecting onto pairs,
allowing a surjective change of labels in the first coordinate. -/
theorem combine {W w R e : ZFSet.{u}} (hp : P.P = W) (hq : Q.P = W) (ht : T.P = W)
    (hw : w ∈ V) (hf : ZFSet.IsFunc W W w) (honto : ∀ i ∈ W, ∃ j ∈ W, apply w j = i)
    (hrel : ∀ i ∈ W, ∀ j ∈ W, ZFSet.pair i j ∈ P.le ↔
      ZFSet.pair (apply w i) (apply w j) ∈ R)
    (he : e ∈ V) (hef : ZFSet.IsFunc W (ZFSet.prod W W) e)
    (heo : ∀ i ∈ W, ∀ j ∈ W, ∃ k ∈ W, apply e k = ZFSet.pair i j)
    (hec : ∀ i ∈ W, ∀ j ∈ W, ∀ a b a' b', apply e i = ZFSet.pair a b →
      apply e j = ZFSet.pair a' b' → ZFSet.pair i j ∈ T.le →
      ZFSet.pair a a' ∈ R ∧ ZFSet.pair b b' ∈ Q.le)
    (h : HasCCC V (prodPoset T U)) : HasCCC V (prodPoset P (prodPoset Q U)) := by
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hU := U.P_mem
  have hT := T.P_mem
  refine h.of_relation
    (R := fun x y ↦ ∃ i ∈ P.P, ∃ j ∈ Q.P, ∃ u ∈ U.P, ∃ k ∈ T.P,
      x = ZFSet.pair i (ZFSet.pair j u) ∧ y = ZFSet.pair k u ∧
      apply e k = ZFSet.pair (apply w i) j)
    (by zfdef) (fun x hx ↦ ?_) ?_
  · obtain ⟨i, hi, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨j, hj, u, hu, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨k, hk, hk'⟩ := heo _ (apply_mem_codomain hf (hp ▸ hi)) j (hq ▸ hj)
    have hkT : k ∈ T.P := ht ▸ hk
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hkT, hu⟩, i, hi, j, hj, u, hu, k, hkT, rfl, rfl, hk'⟩
  rintro _ - _ - _ - _ - ⟨i, hi, j, hj, u, hu, k, hk, rfl, rfl, h₁⟩
    ⟨i', hi', j', hj', u', hu', k', hk', rfl, rfl, h₂⟩ hc
  obtain ⟨⟨t, htm, hl, hl'⟩, h₃⟩ := (prodPoset_compat_iff hk hu hk' hu').mp hc
  have htW : t ∈ W := ht ▸ htm
  obtain ⟨a, ha, b, hb, hpair⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hef htW)
  obtain ⟨d, hd, rfl⟩ := honto a ha
  obtain ⟨hr, hs⟩ := hec _ htW _ (ht ▸ hk) _ _ _ _ hpair h₁ hl
  obtain ⟨hr', hs'⟩ := hec _ htW _ (ht ▸ hk') _ _ _ _ hpair h₂ hl'
  exact (compat hi hj hu hi' hj' hu').mpr
    ⟨⟨d, hp ▸ hd, (hrel d hd i (hp ▸ hi)).mpr hr, (hrel d hd i' (hp ▸ hi')).mpr hr'⟩,
      ⟨b, hq ▸ hb, hs, hs'⟩, h₃⟩

end TopologyByExample.Forcing.OrbitCombine
