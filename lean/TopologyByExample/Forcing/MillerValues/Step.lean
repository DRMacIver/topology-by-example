/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.MillerStep
public import TopologyByExample.Forcing.StemForcing.Admissible
import TopologyByExample.Forcing.RandomGuess.Fatou
import TopologyByExample.Forcing.MillerValues.Values

/-!
# Miller forcing preserves tests with values

Decode the interpretations in a fan as an arithmetic family of small tests. The rate
table gives a common bound for each row. Fatou's lemma with values supplies infinitely
many successors at which the interpretations avoid all required tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel RandomGuess RandomKept PartitionTight Encodable

variable {W : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ N δ O J z : ZFSet.{u}} {y : ℕ → Bool} {S : ℕ → Set ℕ}

/-- Good submodels satisfy the Fatou property for tests with values. -/
theorem fatouAtR_values (hm : ArithModel V θ N) (hT : (valueTests V y S δ).Mem N)
    (hg : GoodR (valueTests V y S δ) rates N) : FatouAtR (valueTests V y S δ) rates N := by
  intro B hB h hh c hf hD
  choose ρ hρ hr using fun e : ℕ ↦ hB _ (zfNat_mem_omega e)
  choose r hr' using fun e ↦ mem_rates.mp (hρ e)
  have hp (e m : ℕ) : ZFSet.pair (zfNat.{u} e) (zfNat m) ∈ natPairs :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩
  choose t ht using fun i l e m ↦ mem_valueTests_A.mp
    (apply_mem_codomain (hD i l).func (hp e m))
  have hs (i l e m) : Small (r e) m (t i l e m) := by
    apply mem_rate.mp
    rw [← ht i l e m, ← hr' e]
    exact hr e _ _ ((hD i l).small _ (pair_apply_mem (isFunction_of_isFunc (hD i l).func)
      ((dom_eq_of_isFunc (hD i l).func).symm ▸ hp e m)))
  have ha := hm.arithClosed
  have ha' := ar_quad hm hh hf (fun i l ↦ (hD i l).func)
    (a := fun i l e m ↦ encode (t i l e m)) ht
  have ht' : Ar (reals N) fun p : (ℕ × ℕ × ℕ × ℕ) × Test ↦
      t p.1.1 p.1.2.1 p.1.2.2.1 p.1.2.2.2 = p.2 := by
    refine (ha'.comp ha (f := fun p : (ℕ × ℕ × ℕ × ℕ) × Test ↦
      (p.1.1,p.1.2.1,p.1.2.2.1,p.1.2.2.2,encode p.2)) (by arith ha)).of_iff ?_
    exact fun _ ↦ encode_injective.eq_iff
  obtain ⟨k, hk⟩ := exists_fatou_values ha (randomOver_of_good hm hT hg)
    (catches_of_good hm hT hg) c ht' hs
  refine ⟨k, fun i hi b ↦ ?_⟩
  obtain ⟨l, hl, hgood⟩ := hk i hi b
  refine ⟨l, hl, fun e he m hm hb ↦ ?_⟩
  rw [ht] at hb
  exact hgood e he m hm (mem_valueTests_bad.mp hb)

/-- **One-step preservation of the value tests by Miller forcing.** -/
theorem oneStepR_miller_values (he : aleph1In V = aleph1In W.carrier)
    (hi : (valueTests V y S δ).IsIn W.carrier)
    (hJ : MergesR (valueTests V y S δ) rates O J)
    (hz : ∀ θ N, PPointLimit.Model W.carrier θ N → z ∈ N → primSet ∈ N ∧ O ∈ N ∧ J ∈ N ∧
      powersetIn W.carrier (ZFSet.prod natPairs (valueTests V y S δ).A) ∈ N) :
    OneStepR W (valueTests V y S δ) rates (millerPoset W.carrier) z := by
  refine oneStepR_miller hi hJ fun hm hzN hT hg ↦ ?_
  obtain ⟨hprim, hO, hJ, hp⟩ := hz _ _ hm hzN
  refine ⟨hO, hJ, hp, ?_⟩
  have he' : valueTests V y S δ = valueTests W.carrier y S δ := by unfold valueTests; rw [he]
  rw [he'] at hg hT ⊢
  exact fatouAtR_values ⟨hm, hprim⟩ hT hg

end TopologyByExample.Forcing.MeasuredQSet
