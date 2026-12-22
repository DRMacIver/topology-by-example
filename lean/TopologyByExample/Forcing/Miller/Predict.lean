/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PredictRows
public import TopologyByExample.Forcing.Miller.PredictBound
public import TopologyByExample.Forcing.Miller.PredictSplit

/-!
# Predicting a finite family approximation with one Miller real

A single function in the Miller extension works for every external real
admitting a ground-model family of approximations with ground-model
thresholds along the generic branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPredict

variable {H : Set ZFSet.{u}} {E d T x B m : ZFSet.{u}}

/-- Interlace the finite rows. Given any ground-model b, the generic real
crosses the threshold at some split at a precision exceeding the b-value
on one representative of each member of that row. -/
theorem predict (hH : IsGeneric (millerPoset M) H) (he : E ∈ M) (hE : Coding E)
    (hd : ∀ n ∈ ZFSet.omega, ∀ s, Slot E n s →
      apply d n = apply (val H (millerRealName M)) (dom s))
    (ht : T ∈ H) (hb : B ∈ M)
    (hB : ZFSet.IsFunc (finSeqs ZFSet.omega) (powersetIn M (powersetIn M ZFSet.omega)) B)
    (hfin : ∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn M (apply B s))
    (hm : m ∈ M) (hF : ZFSet.IsFunc (finSeqs ZFSet.omega) (omegaFunsIn M) m)
    (happ : ∀ s ∈ T, MillerSplit T s → ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      snoc s i ⊆ val H (millerRealName M) → apply (apply m s) k ∈ i →
        ∃ y ∈ apply B s, ∀ j ∈ k, (j ∈ x ↔ j ∈ y)) :
    ∃ a ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega),
      ∀ b ∈ omegaFunsIn M, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
        ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply a n) := by
  obtain ⟨a, ha, hrep⟩ := interlace he hE hb hB hfin
  obtain ⟨ham, hA⟩ := (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha
  refine ⟨a, ha, fun b hbm ↦ ?_⟩
  obtain ⟨hbm, hf⟩ := mem_omegaFunsIn.mp hbm
  have hT := mem_millerP.mp (hH.subset ht)
  obtain ⟨s, hs, hsp, i, hi, hreal, Y, -, hy, p, -, hp, k, hk, hki, hbound, l, hli, hl⟩ :=
    hit_split hH ht (definable_test he ham hbm hb hm) (fun s hs _ ↦
      test_above hB hF hf (hT.2.1 hs) (hfin _ (hT.2.1 hs)).2 (hrep _ (hT.2.1 hs)))
  have hmki : apply (apply m s) k ∈ i := by
    have hfun := (mem_omegaFunsIn.mp (apply_mem_codomain hF (hT.2.1 hs))).2
    rw [← apply_eq_of_mem (isFunction_of_isFunc hF) hp] at hl
    rwa [apply_eq_of_mem (isFunction_of_isFunc hfun) hl]
  obtain ⟨y, hys, hx⟩ := happ _ hs hsp _ hk _ hi hreal hmki
  rw [apply_eq_of_mem (isFunction_of_isFunc hB) hy] at hys
  obtain ⟨n, hn, hslot, hny, r, hr, hnr⟩ := hbound _ hys
  refine ⟨n, hn, ?_, ?_⟩
  · rw [apply_eq_of_mem (isFunction_of_isFunc hf) hnr, hd n hn s hslot,
      apply_eq_of_mem (isFunction_of_isFunc (isFunc_millerReal hH))
        (hreal (mem_snoc.mpr (.inl rfl)))]
    exact (isOrdinal_omega.mem hi).isTransitive _ hki hr
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hnr, apply_eq_of_mem (isFunction_of_isFunc hA) hny]
  exact fun j hj ↦ hx _ ((isOrdinal_omega.mem hk).isTransitive _ hr hj)

/-- There is one predictor d in the Miller extension, chosen independently of
the target x, the condition T and the families of approximations and thresholds. -/
theorem exists_predictor (N : CTM.{u}) (hH : IsGeneric (millerPoset N.carrier) H) :
    ∃ d ∈ omegaFunsIn (N.extend _ hH).carrier, ∀ x : ZFSet.{u}, ∀ T ∈ H, ∀ B ∈ N.carrier,
      ZFSet.IsFunc (finSeqs ZFSet.omega)
        (powersetIn N.carrier (powersetIn N.carrier ZFSet.omega)) B →
      (∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn N.carrier (apply B s)) →
      ∀ m ∈ N.carrier, ZFSet.IsFunc (finSeqs ZFSet.omega) (omegaFunsIn N.carrier) m →
      (∀ s ∈ T, MillerSplit T s → ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
        snoc s i ⊆ val H (millerRealName N.carrier) → apply (apply m s) k ∈ i →
          ∃ y ∈ apply B s, ∀ j ∈ k, (j ∈ x ↔ j ∈ y)) →
      ∃ a ∈ funsIn N.carrier ZFSet.omega (powersetIn N.carrier ZFSet.omega),
        ∀ b ∈ omegaFunsIn N.carrier, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
          ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply a n) := by
  obtain ⟨E, he, hE⟩ := exists_coding N.carrier
  have he' : E ∈ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem he
  obtain ⟨d, hd, hh⟩ := read_lengths he' hE (millerReal_mem_omegaFunsIn N hH)
  exact ⟨d, hd, fun _ _ ht _ hb hB hfin _ hm hF ↦ predict hH he hE hh ht hb hB hfin hm hF⟩

end MillerPredict

end TopologyByExample.Forcing
