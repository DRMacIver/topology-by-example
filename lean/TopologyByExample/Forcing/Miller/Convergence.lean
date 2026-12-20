/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ConvergenceBits
public import TopologyByExample.Forcing.Miller.ConvergenceChoice

/-!
# Internal convergence for sequences of finite families of reals

For a uniformly bounded definable relation, find a subsequence along which
all members of a row are approximated, to arbitrarily high precision, by a
single finite family in the ground model. No ultrafilter is required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerConvergence

variable {I A : ZFSet.{u}} {n : ℕ} {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A uniformly bounded relation on an unbounded subset of ω admits
an internal subsequence and a finite nonempty family of approximations.
Each finite bit segment is matched eventually for all entries of a row. -/
theorem thin (hI : I ∈ M) (hi : IsInfiniteSubOmega I) (hp : Definable2 M P)
    (hw : ∀ i ∈ I, ∃ f : Fin n → ZFSet.{u},
      ∀ x ∈ powersetIn M ZFSet.omega, P i x → ∃ t, f t = x) :
    ∃ J ∈ M, J ⊆ I ∧ IsInfiniteSubOmega J ∧ ∃ B ∈ M,
      B ⊆ powersetIn M ZFSet.omega ∧ B ≠ ∅ ∧ IsFiniteIn M B ∧
      ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ J, m ∈ i →
        ∀ x ∈ powersetIn M ZFSet.omega, P i x → ∃ y ∈ B, ∀ j ∈ k, (j ∈ x ↔ j ∈ y) := by
  induction n generalizing I P with
  | zero =>
    have h0 := empty_mem M
    refine ⟨I, hI, fun _ h ↦ h, hi, insert ∅ ∅, insert_mem h0 h0, ?_, ?_,
      isFiniteIn_insert h0 h0 isFiniteIn_empty, fun _ _ ↦ ⟨_, ZFSet.omega_zero, ?_⟩⟩
    · intro x hx
      rcases ZFSet.mem_insert_iff.mp hx with rfl | h
      · exact (mem_powersetIn omega_mem).mpr ⟨h0, ZFSet.empty_subset _⟩
      exact (ZFSet.notMem_empty _ h).elim
    · intro he
      have h := ZFSet.mem_insert (∅ : ZFSet.{u}) ∅
      rw [he] at h
      exact ZFSet.notMem_empty _ h
    intro i hii _ x hx hpx
    obtain ⟨f, hf⟩ := hw i hii
    obtain ⟨t, -⟩ := hf x hx hpx
    exact Fin.elim0 t
  | succ n ih =>
    obtain ⟨F, hf, hF, hr, hbound⟩ := remove_one hI hp hw
    obtain ⟨K, hk, hki, hinf, Y, hy, hconv⟩ :=
      thin_bits (Q := Bit F) hI hi (delta0_bit hf)
    obtain ⟨J, hj, hjk, hinf', B, hb, hsub, -, hfin, htail⟩ :=
      ih hk hinf hr (fun _ hm ↦ hbound _ (hki hm))
    have hym := ((mem_powersetIn omega_mem).mp hy).1
    refine ⟨J, hj, fun _ hm ↦ hki (hjk hm), hinf', insert Y B, insert_mem hym hb, ?_, ?_,
      isFiniteIn_insert hym hb hfin, fun k hkw ↦ ?_⟩
    · intro x hx
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hy
      exact hsub hx
    · intro he
      exact ZFSet.notMem_empty Y (he ▸ ZFSet.mem_insert Y B)
    obtain ⟨m, hm, hrow⟩ := htail k hkw
    obtain ⟨p, hp', hsingle⟩ := hconv k hkw
    refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hm hp', fun i hii hgt x hx hpx ↦ ?_⟩
    have ho := isOrdinal_omega.mem (hinf'.1 hii)
    by_cases hpair : ZFSet.pair i x ∈ F
    · have hpi := (isOrdinal_omega.mem hp').mem_of_subset_of_mem ho
        (fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)) hgt
      refine ⟨Y, ZFSet.mem_insert _ _, fun j hj' ↦ ?_⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc hF) hpair]
      exact (bit_iff hF (hki (hjk hii))).symm.trans (hsingle _ (hjk hii) hpi _ hj')
    have hmi := (isOrdinal_omega.mem hm).mem_of_subset_of_mem ho
      (fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)) hgt
    obtain ⟨y, hy', hh⟩ := hrow _ hii hmi x hx ⟨hpx, hpair⟩
    exact ⟨y, ZFSet.mem_insert_iff.mpr (.inr hy'), hh⟩

/-- The function form, with each row given as an internal family of subsets of ω. -/
theorem thin_function (hI : I ∈ M) (hi : IsInfiniteSubOmega I)
    (hA : A ∈ M) (hF : ZFSet.IsFunc I (powersetIn M (powersetIn M ZFSet.omega)) A)
    (hw : ∀ i ∈ I, ∃ f : Fin n → ZFSet.{u}, ∀ x ∈ apply A i, ∃ t, f t = x) :
    ∃ J ∈ M, J ⊆ I ∧ IsInfiniteSubOmega J ∧ ∃ B ∈ M,
      B ⊆ powersetIn M ZFSet.omega ∧ B ≠ ∅ ∧ IsFiniteIn M B ∧
      ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ J, m ∈ i →
        ∀ x ∈ apply A i, ∃ y ∈ B, ∀ j ∈ k, (j ∈ x ↔ j ∈ y) := by
  let P (i x) := Bit A x i
  have hp : Definable2 M P := (delta0_bit hA 1 0).toDefinable
  have hw' : ∀ i ∈ I, ∃ f : Fin n → ZFSet.{u},
      ∀ x ∈ powersetIn M ZFSet.omega, P i x → ∃ t, f t = x := by
    intro i hii
    obtain ⟨f, hf⟩ := hw i hii
    exact ⟨f, fun x _ hx ↦ hf _ ((bit_iff hF hii).mp hx)⟩
  obtain ⟨J, hj, hji, hinf, B, hb, hs, hn, hfin, hh⟩ := thin hI hi hp hw'
  refine ⟨J, hj, hji, hinf, B, hb, hs, hn, hfin, fun k hk ↦ ?_⟩
  obtain ⟨m, hm, hrow⟩ := hh k hk
  refine ⟨m, hm, fun i hii hi' x hx ↦ ?_⟩
  have hs' := ((mem_powersetIn (powersetIn_mem omega_mem)).mp
    (apply_mem_codomain hF (hji hii))).2
  exact hrow i hii hi' x (hs' hx) ((bit_iff hF (hji hii)).mpr hx)

end MillerConvergence

end TopologyByExample.Forcing
