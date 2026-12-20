/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds

/-!
# A diagonal subsequence in a transitive model

At stage `n`, thin an internal infinite set to satisfy a bounded-definable
relation at precision `n`. Internal recursion followed by taking minima
gives a single internal infinite set satisfying each relation on a tail.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.AgreementThin

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S T : ZFSet.{u}}

omit [TransitiveModel M] in
private theorem exists_min (hi : IsInfiniteSubOmega T) :
    ∃ m ∈ T, ∀ k ∈ m, k ∉ T := by
  classical
  have h : ∃ i : ℕ, zfNat i ∈ T := by
    obtain ⟨m, hm, -⟩ := hi.2 _ ZFSet.omega_zero
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hi.1 hm)
    exact ⟨i, hm⟩
  refine ⟨_, Nat.find_spec h, fun k hk hkT ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hi.1 hkT)
  exact Nat.find_min h (zfNat_mem_iff.mp hk) hkT

private theorem minima (hS : S ∈ M) (hi : IsInfiniteSubOmega S) {f : ZFSet.{u}}
    (hf : f ∈ funsIn M ZFSet.omega (powersetIn M S))
    (hdec : ∀ i j : ℕ, i ≤ j → apply f (zfNat j) ⊆ apply f (zfNat i))
    (hinf : ∀ i : ℕ, IsInfiniteSubOmega (apply f (zfNat i)))
    (hgt : ∀ i : ℕ, ∀ m ∈ apply f (zfNat (i + 1)), zfNat i ∈ m) :
    ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧
      ∀ n : ℕ, AlmostSubset T (apply f (zfNat (n + 1))) := by
  have hP := powersetIn_mem hS
  obtain ⟨hfm, hff⟩ := (mem_funsIn omega_mem hP).mp hf
  let P (m : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ q ∈ powersetIn M S,
    ZFSet.pair n q ∈ f ∧ m ∈ q ∧ ∀ k ∈ m, k ∉ q
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : Definable1 M P :=
    (Delta0Pred.bex_const ht hw (Delta0Pred.bex_const ht hP
      ((Delta0Pred.pair_mem_const ht hn hfm 1 0).and ((Delta0Pred.mem hn 2 0).and
        (Delta0Pred.ball ht 2 (Delta0Pred.mem hn 0 1).not))))).toDefinable
  refine ⟨ZFSet.sep P S, sep_mem_of_definable hd hS, ZFSet.sep_subset,
    ⟨fun _ hm ↦ hi.1 (ZFSet.mem_sep.mp hm).1, fun k hk ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, hm, hmin⟩ := exists_min (hinf (i + 1))
    have hiP := apply_mem_codomain hff (zfNat_mem_omega (i + 1))
    exact ⟨m, ZFSet.mem_sep.mpr ⟨((mem_powersetIn hS).mp hiP).2 hm, _,
      zfNat_mem_omega (i + 1), _, hiP, graph hff (zfNat_mem_omega _), hm, hmin⟩, hgt i _ hm⟩
  obtain ⟨m, hm, -⟩ := exists_min (hinf (n + 1))
  refine ⟨m, (hinf _).1 hm, fun l hl hml ↦ ?_⟩
  obtain ⟨-, i, hi, q, -, hq, hlq, hmin⟩ := ZFSet.mem_sep.mp hl
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) hq
  rcases le_total (n + 1) i with h | h
  · exact hdec _ _ h hlq
  exact (hmin m hml (hdec _ _ h hm)).elim

/-- A countable sequence of bounded-definable tests can all be met on
tails of one internal infinite subset if each test can be met after
thinning an arbitrary internal infinite subset. -/
theorem diagonal {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : ∀ i j k, Delta0Pred M fun ρ ↦ R (ρ i) (ρ j) (ρ k))
    (hS : S ∈ M) (hi : IsInfiniteSubOmega S)
    (hthin : ∀ p ∈ M, p ⊆ S → IsInfiniteSubOmega p → ∀ n ∈ ZFSet.omega,
      ∃ q ∈ M, q ⊆ p ∧ IsInfiniteSubOmega q ∧ (∀ m ∈ q, n ∈ m) ∧
        ∀ m ∈ q, ∀ l ∈ q, R n m l) :
    ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧
      ∀ n : ℕ, ∃ N : ℕ, ∀ i ≥ N, zfNat i ∈ T → ∀ j ≥ N, zfNat j ∈ T →
        R (zfNat n) (zfNat i) (zfNat j) := by
  let Step (n p q : ZFSet.{u}) := IsInfiniteSubOmega p → q ⊆ p ∧ IsInfiniteSubOmega q ∧
    (∀ m ∈ q, n ∈ m) ∧ ∀ m ∈ q, ∀ l ∈ q, R n m l
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hInf (i : ℕ) : Delta0Pred M (fun ρ ↦ IsInfiniteSubOmega (ρ i)) :=
    (Delta0Pred.ball ht i (Delta0Pred.mem_const hw 0)).and
      (Delta0Pred.ball_const ht hw (Delta0Pred.bex ht (i + 1) (Delta0Pred.mem hn 1 0)))
  have hdef : Definable3 M Step :=
    ((hInf 1).imp ((Delta0Pred.subset ht hn 2 1).and ((hInf 2).and
      ((Delta0Pred.ball ht 2 (Delta0Pred.mem hn 1 0)).and
        (Delta0Pred.ball ht 2 (Delta0Pred.ball ht 3 (hd 2 1 0))))))).toDefinable
  have hsp : S ∈ powersetIn M S := (mem_powersetIn hS).mpr ⟨hS, fun _ h ↦ h⟩
  have hex : ∀ n ∈ ZFSet.omega, ∀ p ∈ powersetIn M S, ∃ q ∈ powersetIn M S, Step n p q := by
    intro n hn p hp
    by_cases h : IsInfiniteSubOmega p
    · obtain ⟨hpm, hps⟩ := (mem_powersetIn hS).mp hp
      obtain ⟨q, hq, hqp, hy⟩ := hthin p hpm hps h n hn
      exact ⟨q, (mem_powersetIn hS).mpr ⟨hq, fun _ hx ↦ hps (hqp hx)⟩, fun _ ↦ ⟨hqp, hy⟩⟩
    exact ⟨p, hp, fun hi ↦ (h hi).elim⟩
  obtain ⟨f, hf, h0, hstep⟩ := exists_omega_chain_of_step (powersetIn_mem hS) hsp hdef hex
  have hinf (i : ℕ) : IsInfiniteSubOmega (apply f (zfNat i)) := by
    induction i with
    | zero => exact h0.symm ▸ hi
    | succ i ih => exact (hstep i ih).2.1
  have hdec (i j : ℕ) (h : i ≤ j) : apply f (zfNat j) ⊆ apply f (zfNat i) := by
    induction j, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih => exact fun _ h ↦ ih ((hstep j (hinf j)).1 h)
  obtain ⟨T, hT, hTS, hTi, htail⟩ :=
    minima hS hi hf hdec hinf fun i ↦ (hstep i (hinf i)).2.2.1
  refine ⟨T, hT, hTS, hTi, fun n ↦ ?_⟩
  obtain ⟨N, hN, he⟩ := htail n
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  exact ⟨N + 1, fun i hi hiT j hj hjT ↦ (hstep n (hinf n)).2.2.2 _
    (he _ hiT (zfNat_mem_iff.mpr hi)) _ (he _ hjT (zfNat_mem_iff.mpr hj))⟩

end TopologyByExample.Forcing.AgreementThin
