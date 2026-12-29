/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Fusion
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Countable chains meeting dense requirements

We need the argument both for actual conditions and for names ordered
by comparison in a fixed generic extension. In either case we retain
the whole chain so that a lower bound can be chosen afterwards.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals.Closed

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A p K d θ D : ZFSet.{u}}
variable {L R : ZFSet.{u} → ZFSet.{u} → Prop} {Q : ForcingPoset V}

theorem run (hA : A ∈ V) (hp : p ∈ A) (hK : K ∈ V) (hc : IsCountableIn V K) (hd : d ∈ K)
    (hL : Definable2 V L) (hR : Definable2 V R) (hr : ∀ q ∈ A, L q q)
    (ht : ∀ {q r s}, L q r → L r s → L q s)
    (step : ∀ D ∈ K, ∀ q ∈ A, ∃ r ∈ A, L r q ∧ R D r) :
    ∃ W ∈ V, IsCountableIn V W ∧ W ⊆ A ∧ p ∈ W ∧ (∀ q ∈ W, L q p) ∧
      (∀ q ∈ W, ∀ r ∈ W, L q r ∨ L r q) ∧ ∀ D ∈ K, ∃ q ∈ W, R D q := by
  have he : Definable3 V fun D q r ↦ L r q ∧ R D r :=
    (hL.app (.var 2) (.var 1)).and (hR.app (.var 0) (.var 2))
  obtain ⟨f, hf, hff, r, v, hm, hs, h0, hh, hv⟩ :=
    TreePoset.exists_run hA hp hK hc hd he step
  have hl (n m : ℕ) (hn : n ≤ m) : L (r m) (r n) := by
    induction m, hn using Nat.le_induction with
    | base => exact hr _ (hs _)
    | succ m _ ih => exact ht (hh m).1 ih
  have hcnt := countable_ran_of_isFunction hf (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ isCountableIn_omega)
  refine ⟨ran f, ran_mem hf, hcnt, ?_, (hm _).mpr ⟨0, h0.symm⟩, ?_, ?_, ?_⟩
  · intro q hq
    obtain ⟨n, rfl⟩ := (hm _).mp hq
    exact hs n
  · intro q hq
    obtain ⟨n, rfl⟩ := (hm _).mp hq
    exact h0 ▸ hl 0 n (Nat.zero_le _)
  · intro q hq s h
    obtain ⟨n, rfl⟩ := (hm _).mp hq
    obtain ⟨m, rfl⟩ := (hm _).mp h
    exact (le_total m n).imp (hl m n) (hl n m)
  · intro D hD
    obtain ⟨n, -, rfl⟩ := hv D hD 0
    exact ⟨_, (hm _).mpr ⟨n + 1, rfl⟩, (hh n).2⟩

theorem step_model (hK : Model V θ K) (hL : Q.le ∈ K) (hA : A ∈ K) (hp : p ∈ K)
    (h : ∃ q ∈ A, Q.Le q p) : ∃ q ∈ K, q ∈ A ∧ Q.Le q p :=
  hK.witness hA (P := fun q ↦ Q.Le q p) (PureDelta0.pair_mem 0 1 2) [p, Q.le]
    (by simp [hp, hL]) (fun _ _ ↦ Iff.rfl) h

/-- Some element of the dense set in the model extends the condition. -/
theorem dense_model (hK : Model V θ K) (hL : Q.le ∈ K) (hD : D ∈ K) (hd : Q.IsDense D)
    (hp : p ∈ Q.P) (hpK : p ∈ K) : ∃ q ∈ K, q ∈ D ∧ Q.Le q p :=
  step_model hK hL hD hpK (hd p hp)

end TopologyByExample.Forcing.NoNewReals.Closed
