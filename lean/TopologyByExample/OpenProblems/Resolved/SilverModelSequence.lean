/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelSchedule
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector

/-!
# Choosing the Silver fusion sequence in the ground model

Express the bound on a predense family by an injection into the power set
of a natural number. The relation specifying one step then permits dependent
choice in the ground model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.PPointLimit Forcing.TransitiveModel Forcing.PartitionForcing
open ZFSet (pair prod)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ D p N θ e : ZFSet.{u}}

/-- A family of at most `2^n` witnesses to requirement `n`, predense below `q`. -/
def Meets (Q : ForcingPoset M) (D n q A : ZFSet.{u}) : Prop :=
  HasInjectionIn M A (powersetIn M n) ∧ (∀ a ∈ A, pair n a ∈ D) ∧
    ∀ r ∈ Q.P, Q.Le r q → ∃ a ∈ A, Q.Compat r a

/-- Definability permits internal choices of small predense families. -/
theorem meets_def (Q : ForcingPoset M) (hD : D ∈ M) : Definable3 M (Meets Q D) := by
  have hc : Definable2 M Q.Compat := by
    have := Q.P_mem
    unfold ForcingPoset.Compat
    zfdef [definable_le Q]
  have hi : Definable2 M fun n A ↦ HasInjectionIn M A (powersetIn M n) :=
    Definable2.app definable_hasInjectionIn (.var 1) (.powersetIn (.var 0))
  have := Q.P_mem
  unfold Meets
  zfdef [hi, hc, definable_le Q]

/-- The family supplied by finite decision can be coded inside the model. -/
theorem step {hk : κ ∈ M} (hm : Model M θ N)
    (he : IsInjection (prod N ZFSet.omega) ZFSet.omega e)
    (hDN : ∀ n a, pair n a ∈ D → a ∈ N ∧ a ∈ (product hk).P)
    (hd : ∀ n ∈ ZFSet.omega, ∀ r ∈ N, r ∈ (product hk).P →
      ∃ a, pair n a ∈ D ∧ (product hk).Le a r)
    (n : ℕ) (hp : p ∈ (product hk).P) (hpN : p ∈ N) :
    ∃ q ∈ N, (product hk).Le q p ∧ Keep N κ e (zfNat n) p q ∧
      ∃ A ∈ powersetIn M (product hk).P, Meets (product hk) D (zfNat n) q A := by
  obtain ⟨K, hc, hK, hf, hkeep⟩ := positions he κ p n
  have h := fun r hrN hr ↦ hd _ (zfNat_mem_omega n) r hrN hr
  obtain ⟨q, hq, hqp, hfree, A, hcard, ha, hpred⟩ :=
    finite_step hm (fun a ↦ pair (zfNat n) a ∈ D) (fun r hrN hr ↦ by
      obtain ⟨a, ha, hle⟩ := h r hrN hr
      exact ⟨a, (hDN _ _ ha).1, ha, hle⟩) K hK hp hpN hf
  obtain ⟨B, hb, hB⟩ := finite_mem (V := M) A.finite_toSet
    (fun a h ↦ trans hm.elem.1 (hDN _ a (ha a h)).1)
  have hsub : B ⊆ (product hk).P := fun a h ↦ (hDN _ _ (ha a ((hB a).mp h))).2
  refine ⟨q, hq, hqp, hkeep _ hfree, B, (mem_powersetIn (product hk).P_mem).mpr ⟨hb, hsub⟩,
    ?_, fun a h ↦ ha a ((hB a).mp h), fun r _ hr ↦ ?_⟩
  · apply (hasInjectionIn_iff_size hb (powersetIn_mem (trans omega_mem (zfNat_mem_omega n)))
      (by rw [size_powersetIn]; simp)).mpr
    have heq : {x | x ∈ B} = (A : Set ZFSet.{u}) := Set.ext hB
    rw [size_powersetIn, size, heq, Set.encard_coe_eq_coe_finsetCard]
    exact_mod_cast hcard.trans (Nat.pow_le_pow_right (by decide) hc)
  · obtain ⟨a, ha, hc⟩ := hpred r hr
    exact ⟨a, (hB a).mpr ha, hc⟩

/-- A fusion sequence with a definable choice of the next condition. -/
theorem sequence {hk : κ ∈ M} (hm : Model M θ N)
    (heM : e ∈ M) (he : IsInjection (prod N ZFSet.omega) ZFSet.omega e)
    (hD : D ∈ M) (hDN : ∀ n a, pair n a ∈ D → a ∈ N ∧ a ∈ (product hk).P)
    (hd : ∀ n ∈ ZFSet.omega, ∀ r ∈ N, r ∈ (product hk).P →
      ∃ a, pair n a ∈ D ∧ (product hk).Le a r)
    (hp : p ∈ (product hk).P) (hpN : p ∈ N) :
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega (N ∩ (product hk).P) f ∧ apply f ∅ = p ∧
      ∀ n ∈ ZFSet.omega, let q := apply f (insert n n)
      (product hk).Le q (apply f n) ∧ Keep N κ e n (apply f n) q ∧
        ∃ A ∈ powersetIn M (product hk).P, Meets (product hk) D n q A := by
  let Q := product hk
  let R n s q := Q.Le q s ∧ Keep N κ e n s q ∧ ∃ A ∈ powersetIn M Q.P, Meets Q D n q A
  have hR : Definable3 M R := by
    have := powersetIn_mem Q.P_mem
    unfold R
    zfdef [definable_le Q, meets_def Q hD]
    exact keep_def hm.elem.1 hk heM
  refine exists_sequence_of_definable (inter_mem hm.elem.1 Q.P_mem) (ZFSet.mem_inter.mpr
    ⟨hpN, hp⟩) hR fun n hn s hs ↦ ?_
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hsN, hsP⟩ := ZFSet.mem_inter.mp hs
  obtain ⟨q, hqN, hle, h⟩ := step hm he hDN hd k hsP hsN
  exact ⟨q, ZFSet.mem_inter.mpr ⟨hqN, hle.mem_left⟩, hle, h⟩

/-- Choose the predense families simultaneously after forming the lower bound. -/
theorem collect {Q : ForcingPoset M} (hD : D ∈ M) (hp : p ∈ Q.P)
    (h : ∀ n ∈ ZFSet.omega, ∃ A ∈ powersetIn M Q.P, Meets Q D n p A) :
    ∃ A ∈ M, A ⊆ D ∧ ∀ n : ℕ, Set.encard {a | pair (zfNat n) a ∈ A} ≤ 2 ^ n ∧
      ∀ r, Q.Le r p → ∃ a, pair (zfNat n) a ∈ A ∧ Q.Compat r a := by
  have hpM := trans Q.P_mem hp
  obtain ⟨F, hF, hf, hmeets⟩ := exists_selector_of_definable omega_mem (powersetIn_mem Q.P_mem)
    (P := fun n A ↦ Meets Q D n p A) (by zfdef [meets_def Q hD]) h
  let R (n a : ZFSet.{u}) := ∃ B ∈ powersetIn M Q.P, pair n B ∈ F ∧ a ∈ B
  let A := ZFSet.pairSep R ZFSet.omega Q.P
  have hA : A ∈ M := pairSep_mem (by have := powersetIn_mem Q.P_mem; unfold R; zfdef)
    omega_mem Q.P_mem
  have he {n a} (hn : n ∈ ZFSet.omega) : pair n a ∈ A ↔ a ∈ apply F n := by
    constructor
    · intro ha
      obtain ⟨_, _, _, _, e, B, _, hB, h⟩ := ZFSet.mem_pairSep.mp ha
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      rwa [apply_eq_of_mem (isFunction_of_isFunc hf) hB]
    · intro ha
      have hB := apply_mem_codomain hf hn
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, ((mem_powersetIn Q.P_mem).mp hB).2 ha, rfl,
        _, hB, pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn), ha⟩
  refine ⟨A, hA, fun z hz ↦ ?_, fun n ↦ ⟨?_, fun r hr ↦ ?_⟩⟩
  · obtain ⟨n, hn, a, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact (hmeets n hn).2.1 a ((he hn).mp hz)
  · rw [← size_powersetIn (V := M) n]
    exact (Set.encard_le_encard (fun _ ha ↦ (he (zfNat_mem_omega n)).mp ha)).trans
      (size_le_of_injection (hmeets _ (zfNat_mem_omega n)).1)
  · obtain ⟨a, ha, hcomp⟩ := (hmeets _ (zfNat_mem_omega n)).2.2 r hr.mem_left hr
    exact ⟨a, (he (zfNat_mem_omega n)).mpr ha, hcomp⟩

end TopologyByExample.OpenProblems.Resolved.Silver
