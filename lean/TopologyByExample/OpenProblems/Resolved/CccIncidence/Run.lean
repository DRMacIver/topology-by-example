/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Forcing.TreePoset.Fusion
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Caps

/-!
# An internal fusion sequence for two submodels

A run visits every member of the two submodels infinitely often.
Each visit protects the corresponding test and meets a dense set when
applicable. We use internal dependent choice through TreePoset.exists_run
so that the set of combined entries belongs to the ground model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S : System V} {θ K L h U p q a b t w : ZFSet.{u}}

/-- The requirement associated to a dense set is vacuous for all other objects. -/
def Meet (S : System V) (K w q : ZFSet.{u}) : Prop :=
  w ∈ K → w ⊆ S.poset.P → S.poset.IsDense w → q ∈ w

/-- At each step the condition grows and the bound on future entries shrinks. -/
def Step (S : System V) (K L h U w s s' : ZFSet.{u}) : Prop :=
  ∃ p ∈ side S K, ∃ a ∈ U, ∃ q ∈ side S K, ∃ b ∈ U,
    s = ZFSet.pair p a ∧ s' = ZFSet.pair q b ∧ p ⊆ q ∧ b ⊆ a ∧
    (Entry L h w p → S.test w b) ∧ Meet S K w q

namespace Bounds

variable (B : Bounds S θ K L h U)

include B

/-- The relation deciding the next state is definable in the ground model. -/
theorem def_step : Definable3 V (Step S K L h U) := by
  have hk := B.iso.left.1
  have hc := S.poset.P_mem
  have hd : Definable1 V S.poset.IsDense := by
    unfold ForcingPoset.IsDense
    zfdef [definable_le S.poset]
  have hm : Definable2 V (Meet S K) := by
    unfold Meet
    zfdef [hd]
  have hs := B.side_mem
  have hu := B.mem
  unfold Step
  zfdef [hm, S.formula, B.def_entry]

/-- Meeting the next requirement after shrinking the bound. -/
theorem advance (hp : p ∈ side S K) (ha : a ∈ U) (hs : both h p ⊆ a) (w : ZFSet.{u}) :
    ∃ q ∈ side S K, p ⊆ q ∧ both h q ⊆ a ∧ Meet S K w q := by
  by_cases hd : w ∈ K ∧ w ⊆ S.poset.P ∧ S.poset.IsDense w
  · obtain ⟨q, hq, he, ht, hw⟩ := B.extend p hp a ha hs w hd.1 hd.2.1 hd.2.2
    exact ⟨q, hq, he, ht, fun _ _ _ ↦ hw⟩
  exact ⟨p, hp, fun _ h ↦ h, hs, fun hw h₁ h₂ ↦ (hd ⟨hw, h₁, h₂⟩).elim⟩

/-- The next state exists, even outside the set of states actually reached in the run. -/
theorem total (w s : ZFSet.{u}) (hs : s ∈ states S K L h U) :
    ∃ s' ∈ states S K L h U, Step S K L h U w s s' := by
  obtain ⟨p, hp, a, ha, rfl, hpa⟩ := B.unpack hs
  obtain ⟨b, hb, hba, hs', hw⟩ : ∃ b ∈ U, b ⊆ a ∧ both h p ⊆ b ∧
      (Entry L h w p → S.test w b) := by
    by_cases hw : Entry L h w p
    · obtain ⟨b, hb, hba, hs', ht⟩ := B.shrink p hp a ha hpa w ((B.entry_iff hp).mp hw)
      exact ⟨b, hb, hba, hs', fun _ ↦ ht⟩
    exact ⟨a, ha, fun _ h ↦ h, hpa, fun h ↦ (hw h).elim⟩
  obtain ⟨q, hq, he, hu, hd⟩ := B.advance hp hb hs' w
  exact ⟨_, B.pack hq hb hu, p, hp, a, ha, q, hq, b, hb, rfl, rfl, he, hba, hw, hd⟩

/-- The internal union can be recovered by separation from the two submodels. -/
theorem combined (r : ℕ → ZFSet.{u}) {f : ZFSet.{u}} (hf : f ∈ V)
    (hr : ∀ s, s ∈ ran f ↔ ∃ n, s = r n)
    (P A : ℕ → ZFSet.{u}) (hp : ∀ n, P n ∈ side S K) (ha : ∀ n, A n ∈ U)
    (he : ∀ n, r n = ZFSet.pair (P n) (A n)) :
    ∃ q ∈ V, q ⊆ K ∪ L ∧ ∀ t, t ∈ q ↔ ∃ n, t ∈ both h (P n) := by
  let R (t : ZFSet.{u}) := ∃ p ∈ side S K, ∃ a ∈ U,
    ZFSet.pair p a ∈ ran f ∧ Entry L h t p
  have hs := B.side_mem
  have hu := B.mem
  have hfr := ran_mem hf
  have hd : Definable1 V R := by
    unfold R
    zfdef [B.def_entry]
  refine ⟨_, sep_mem_of_definable hd (union_mem B.iso.left.1 B.iso.right.1),
    fun _ h ↦ (ZFSet.mem_sep.mp h).1, fun t ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, p, hpk, a, -, hr', ht⟩
    obtain ⟨n, hn⟩ := (hr _).mp hr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hn.trans (he n))
    exact ⟨n, (B.entry_iff hpk).mp ht⟩
  · rintro ⟨n, ht⟩
    exact ⟨B.within (hp n) ht, _, hp n, _, ha n, (hr _).mpr ⟨n, (he n).symm⟩,
      (B.entry_iff (hp n)).mpr ht⟩

/-- The run and its internal union of entries. -/
theorem run (hp : p ∈ side S K) :
    ∃ (P A W : ℕ → ZFSet.{u}) (q : ZFSet.{u}), q ∈ V ∧ q ⊆ K ∪ L ∧
      (∀ t, t ∈ q ↔ ∃ n, t ∈ both h (P n)) ∧ P 0 = p ∧
      (∀ n, P n ∈ side S K) ∧ (∀ n, A n ∈ U) ∧ (∀ n, both h (P n) ⊆ A n) ∧
      (∀ n, P n ⊆ P (n + 1) ∧ A (n + 1) ⊆ A n ∧
        (W n ∈ both h (P n) → S.test (W n) (A (n + 1))) ∧ Meet S K (W n) (P (n + 1))) ∧
      ∀ t ∈ K ∪ L, ∀ m, ∃ n > m, W n = t := by
  have hK := B.iso.left
  have hL := B.iso.right
  have hc := isCountableIn_union hK.1 hL.1 hK.2.1 hL.2.1
  obtain ⟨f, hf, -, r, W, hr, hx, hz, hstep, hfreq⟩ := TreePoset.exists_run B.states_mem
    (B.pack hp B.top (B.within hp)) (union_mem hK.1 hL.1) hc
    (ZFSet.mem_union.mpr (.inl B.left)) B.def_step (fun w _ ↦ B.total w)
  choose P hp' A ha he hs using fun n ↦ B.unpack (hx n)
  obtain ⟨q, hq, hqk, hqt⟩ := B.combined r hf hr P A hp' ha he
  refine ⟨P, A, W, q, hq, hqk, hqt, (ZFSet.pair_inj.mp ((he 0).symm.trans hz)).1,
    hp', ha, hs, fun n ↦ ?_, hfreq⟩
  obtain ⟨p, -, a, -, u, -, b, -, h₀, h₁, h₂, h₃, h₄, h₅⟩ := hstep n
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h₀.symm.trans (he n))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h₁.symm.trans (he (n + 1)))
  exact ⟨h₂, h₃, fun hw ↦ h₄ ((B.entry_iff (hp' n)).mpr hw), h₅⟩

end Bounds

end TopologyByExample.Forcing.ENS
