/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Basic
import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Diagonalization at a P-point

Lemma 4.4 of Blass and Shelah (1987, pp. 230–231). Given a
pseudointersection, choose cutoffs where its tails lie in the respective
sets. The ultrafilter selects either the even intervals between successive
cutoffs or the odd ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IsPPointIn

variable {M : Set ZFSet.{u}} [TransitiveModel M] {U f d Z : ZFSet.{u}}

private theorem thresholds (hu : IsPPointIn M U) (hf : f ∈ M)
    (hF : ZFSet.IsFunc ZFSet.omega U f) :
    ∃ Z ∈ U, ∃ d ∈ M, ZFSet.IsFunc ZFSet.omega ZFSet.omega d ∧
      ∀ n ∈ ZFSet.omega, n ∈ apply d n ∧ ∀ k ∈ Z, apply d n ⊆ k → k ∈ apply f n := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsub : ran f ⊆ U := by
    intro X h
    obtain ⟨n, hn⟩ := mem_ran.mp h
    exact (ZFSet.pair_mem_prod.mp (hF.1 hn)).2
  have hfn := isFunction_of_isFunc hF
  have hc : IsCountableIn M (ran f) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hf) (dom_mem hf)
      ⟨f, hf, hfn.isFunc_dom_ran, fun _ h ↦ by
        obtain ⟨n, hn⟩ := mem_ran.mp h
        exact ⟨n, mem_dom.mpr ⟨_, hn⟩, hn⟩⟩
      ((dom_eq_of_isFunc hF).symm ▸ isCountableIn_omega)
  obtain ⟨Z, hz, hp⟩ := hu.pseudo (ran_mem hf) hsub hc
  let R (n b : ZFSet.{u}) := n ∈ b ∧ ∃ A ∈ U, ZFSet.pair n A ∈ f ∧
    ∀ k ∈ Z, b ⊆ k → k ∈ A
  have hR : Definable2 M R := ((Delta0Pred.mem he 0 1).and
    (Delta0Pred.bex_const ht hu.mem ((Delta0Pred.pair_mem_const ht he hf 1 0).and
      (Delta0Pred.ball_const ht (hu.mem_model hz)
        ((Delta0Pred.subset ht he 3 0).imp (Delta0Pred.mem he 0 1)))))).toDefinable
  have hall : ∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, R n b := by
    intro n hn
    have hpair := pair_apply_mem hfn ((dom_eq_of_isFunc hF).symm ▸ hn)
    obtain ⟨N, hN, h⟩ := hp _ (mem_ran.mpr ⟨_, hpair⟩)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hN
    have hi : i < max i j + 1 := Nat.lt_succ_of_le (le_max_left _ _)
    have hj : j < max i j + 1 := Nat.lt_succ_of_le (le_max_right _ _)
    exact ⟨_, zfNat_mem_omega (max i j + 1), zfNat_mem_iff.mpr hi,
      _, apply_mem_codomain hF hn, hpair, fun k hk hbk ↦ h k hk (hbk (zfNat_mem_iff.mpr hj))⟩
  obtain ⟨d, hd, hD, hd'⟩ := exists_selector_of_definable hw hw hR hall
  refine ⟨Z, hz, d, hd, hD, fun n hn ↦ ?_⟩
  obtain ⟨hb, X, -, hx, hs⟩ := hd' _ hn
  rw [apply_eq_of_mem hfn hx]
  exact ⟨hb, hs⟩

private theorem intervals (hd : d ∈ M) (hD : ZFSet.IsFunc ZFSet.omega ZFSet.omega d) :
    ∃ a : ℕ → ZFSet.{u}, (∀ i, a i ∈ ZFSet.omega) ∧
      (∀ i, apply d (apply d (a i)) = a (i+1)) ∧
        ∃ E ∈ M, E ⊆ ZFSet.omega ∧
          ∀ k ∈ ZFSet.omega, k ∈ E ↔ ∃ i : ℕ, a i ⊆ k ∧ k ∈ apply d (a i) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let R (_ x y : ZFSet.{u}) := ∃ b ∈ ZFSet.omega, ZFSet.pair x b ∈ d ∧ ZFSet.pair b y ∈ d
  have hR : Definable3 M R := (Delta0Pred.bex_const ht hw
    ((Delta0Pred.pair_mem_const ht he hd 2 0).and
      (Delta0Pred.pair_mem_const ht he hd 0 3))).toDefinable
  have hd' (n) (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply d n) ∈ d :=
    pair_apply_mem (isFunction_of_isFunc hD) ((dom_eq_of_isFunc hD).symm ▸ hn)
  obtain ⟨f, hf, hF, -, hs⟩ := exists_sequence_of_definable hw ZFSet.omega_zero hR
    fun _ _ x hx ↦ ⟨_, apply_mem_codomain hD (apply_mem_codomain hD hx),
      _, apply_mem_codomain hD hx, hd' x hx, hd' _ (apply_mem_codomain hD hx)⟩
  let a (i) := apply f (zfNat i)
  have ha (i) : a i ∈ ZFSet.omega := apply_mem_codomain hF (zfNat_mem_omega i)
  let Q (k) := ∃ i ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, ∃ y ∈ ZFSet.omega,
    ZFSet.pair i x ∈ f ∧ ZFSet.pair x y ∈ d ∧ x ⊆ k ∧ k ∈ y
  have hQ : Definable1 M Q := (Delta0Pred.bex_const ht hw (Delta0Pred.bex_const ht hw
    (Delta0Pred.bex_const ht hw
      ((Delta0Pred.pair_mem_const ht he hf 2 1).and
        ((Delta0Pred.pair_mem_const ht he hd 1 0).and
          ((Delta0Pred.subset ht he 1 3).and (Delta0Pred.mem he 3 0))))))).toDefinable
  refine ⟨a, ha, ?_, _, TransitiveModel.sep_mem_of_definable hQ hw, ZFSet.sep_subset,
    fun k hk ↦ ?_⟩
  · intro i
    obtain ⟨b, -, hb, hc⟩ := hs _ (zfNat_mem_omega i)
    exact (congrArg (apply d) (apply_eq_of_mem (isFunction_of_isFunc hD) hb)).trans
      (apply_eq_of_mem (isFunction_of_isFunc hD) hc)
  rw [ZFSet.mem_sep, and_iff_right hk]
  constructor
  · rintro ⟨i, hi, x, -, y, -, hix, hxy, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hF) hix
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hD) hxy
    exact ⟨m, h⟩
  rintro ⟨i, h⟩
  exact ⟨_, zfNat_mem_omega i, _, ha i, _, apply_mem_codomain hD (ha i),
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega i),
    hd' _ (ha i), h⟩

/-- There is a member Y of U whose tail from n lies in the nth set of the
sequence for arbitrarily large n. -/
theorem diagonal (hu : IsPPointIn M U) (hf : f ∈ M) (hF : ZFSet.IsFunc ZFSet.omega U f) :
    ∃ Y ∈ U, ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ⊆ n ∧
      ∀ k ∈ Y, n ⊆ k → k ∈ apply f n := by
  obtain ⟨Z, hz, d, hd, hD, hh⟩ := hu.thresholds hf hF
  obtain ⟨a, ha, hnext, E, he, hes, hE⟩ := intervals hd hD
  let b (i) := apply d (a i)
  have hb (i) : b i ∈ ZFSet.omega := apply_mem_codomain hD (ha i)
  have hab (i) : a i ∈ b i := (hh _ (ha i)).1
  have hba (i) : b i ∈ a (i+1) := (hnext i) ▸ (hh _ (hb i)).1
  have haa (i) : a i ∈ a (i+1) :=
    (isOrdinal_omega.mem (ha _)).isTransitive _ (hba i) (hab i)
  have hmono (i j : ℕ) (h : i ≤ j) : a i ⊆ a j := by
    induction j, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih =>
      exact fun _ h ↦ (isOrdinal_omega.mem (ha _)).isTransitive _ (haa j) (ih h)
  have hbound (i) : zfNat i ⊆ a i := by
    induction i with
    | zero => exact ZFSet.empty_subset _
    | succ i ih =>
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (ha i)
      obtain ⟨n, hn⟩ := mem_omega_iff.mp (ha (i+1))
      rw [hn, zfNat_subset_iff]
      rw [hm, zfNat_subset_iff] at ih
      have h := haa i
      rw [hm, hn, zfNat_mem_iff] at h
      exact Nat.succ_le_of_lt (lt_of_le_of_lt ih h)
  rcases hu.dichotomy he hes with h | h
  · refine ⟨_, hu.inter hz h, fun N hN ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hN
    refine ⟨b i, hb i, fun _ hx ↦
      (isOrdinal_omega.mem (hb i)).isTransitive _ (hab i) (hbound i hx), fun k hk hk' ↦ ?_⟩
    obtain ⟨hkz, hke⟩ := ZFSet.mem_inter.mp hk
    obtain ⟨j, hj, hj'⟩ := (hE k (hes hke)).mp hke
    apply (hh _ (hb i)).2 k hkz
    change apply d (apply d (a i)) ⊆ k
    rw [hnext]
    rcases lt_trichotomy j i with hji | rfl | hij
    · have hbi : b j ∈ a i := hmono (j+1) i hji (hba j)
      have hki : k ∈ a i := (isOrdinal_omega.mem (ha i)).isTransitive _ hbi hj'
      exact (ZFSet.mem_irrefl k
        (hk' ((isOrdinal_omega.mem (hb i)).isTransitive _ (hab i) hki))).elim
    · exact (ZFSet.mem_irrefl k (hk' hj')).elim
    exact fun _ hx ↦ hj (hmono (i+1) j hij hx)
  refine ⟨_, hu.inter hz h, fun N hN ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hN
  refine ⟨a i, ha i, hbound i, fun k hk hk' ↦ ?_⟩
  obtain ⟨hkz, hke⟩ := ZFSet.mem_inter.mp hk
  obtain ⟨hkw, hne⟩ := ZFSet.mem_sdiff.mp hke
  apply (hh _ (ha i)).2 k hkz
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hkw)
    (isOrdinal_omega.mem (hb i)) with h | h | h
  · exact (hne ((hE k hkw).mpr ⟨i, hk', h⟩)).elim
  · exact h.symm ▸ fun _ h ↦ h
  exact (isOrdinal_omega.mem hkw).isTransitive _ h

end TopologyByExample.Forcing.IsPPointIn
