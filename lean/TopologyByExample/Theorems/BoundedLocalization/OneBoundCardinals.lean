/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.BoundedLocalization.OneBound

/-!
# Localisation below one bound, the continuum hypothesis and the covering number

The continuum hypothesis implies bounded localisation, and so localisation below one bound: each
function is captured by the slalom with its own values. Conversely, the functions which are captured
modulo the bound by a given slalom of small width form a nowhere dense set, so localisation below
one bound implies `cov(ℳ) = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology TopologyByExample.CardinalCharacteristics

namespace TopologyByExample

private theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  simp [OmegaOne]

/-- The continuum hypothesis implies bounded localisation. -/
theorem SetTheory.boundedLocalization_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SetTheory.BoundedLocalization := by
  have he : #OmegaOne = #(ℕ → ℕ) := by
    rw [mk_omegaOne, ← h, ← power_def, mk_nat, aleph0_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  exact ⟨fun _ ↦ 1, fun b ↦ ⟨fun ξ n ↦ {e ξ n}, fun ξ n ↦ by simp, fun f _ ↦
    ⟨e.symm f, fun n ↦ by simp⟩⟩⟩

/-- The continuum hypothesis implies localisation below one bound. -/
theorem SetTheory.oneBoundLocalization_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SetTheory.OneBoundLocalization :=
  (SetTheory.boundedLocalization_of_ch h).oneBoundLocalization

/-- The functions which are captured by a slalom modulo a larger bound are nowhere dense. -/
private theorem isMeagre_captured {w b : ℕ → ℕ} (hwb : ∀ᶠ n in atTop, w n ≤ b n)
    {S : ℕ → Finset ℕ} (hS : ∀ n, (S n).card ≤ w n) :
    IsMeagre {g : ℕ → ℕ | ∀ n, g n % (b n + 1) ∈ S n} := by
  set C := {g : ℕ → ℕ | ∀ n, g n % (b n + 1) ∈ S n} with hC
  have hc : IsClosed C := by
    rw [hC, ofPred_forall]
    refine isClosed_iInter fun n ↦ ?_
    have h := isClosed_discrete {k : ℕ | k % (b n + 1) ∈ S n}
    exact h.preimage (f := fun g : ℕ → ℕ ↦ g n) (continuous_apply n)
  have hv (n : ℕ) : ∃ v, w n ≤ b n → v ≤ b n ∧ v ∉ S n := by
    by_cases h : w n ≤ b n
    · obtain ⟨v, hv, hvS⟩ := Finset.exists_mem_notMem_of_card_lt_card
        (s := S n) (t := Finset.range (b n + 1)) (by
          rw [Finset.card_range]
          exact (hS n).trans_lt (Nat.lt_succ_of_le h))
      exact ⟨v, fun _ ↦ ⟨Nat.lt_succ_iff.mp (Finset.mem_range.mp hv), hvS⟩⟩
    · exact ⟨0, fun h' ↦ absurd h' h⟩
  choose v hv using hv
  have hd : Dense Cᶜ := fun g ↦ by
    refine mem_closure_of_tendsto (f := fun k ↦ Function.update g k (v k)) (b := atTop)
      (tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_) ?_
    · filter_upwards [eventually_gt_atTop n] with k hk
      rw [Function.update_of_ne hk.ne]
    · filter_upwards [hwb] with k hk hkC
      have h := hkC k
      rw [Function.update_self, Nat.mod_eq_of_lt (Nat.lt_succ_of_le (hv k hk).1)] at h
      exact (hv k hk).2 h
  exact residual_of_dense_open hc.isOpen_compl hd

/-- Localisation below one bound implies `cov(ℳ) = ℵ₁`. -/
theorem SetTheory.OneBoundLocalization.meagreCoveringNumber_eq
    (h : SetTheory.OneBoundLocalization) : meagreCoveringNumber = ℵ₁ := by
  obtain ⟨w, b, hb, S, hS, hcatch⟩ := h
  refine le_antisymm (not_lt.mp fun hlt ↦ ?_) aleph_one_le_meagreCoveringNumber
  have hwb : ∀ᶠ n in atTop, w n ≤ b n := (hb 1).mono fun n hn ↦ by
    rw [one_mul] at hn
    exact (Nat.lt_two_pow_self.le.trans Nat.lt_two_pow_self.le).trans hn
  refine sUnion_ne_univ_of_mk_lt_meagreCoveringNumber
    (ℱ := range fun ξ ↦ {g : ℕ → ℕ | ∀ n, g n % (b n + 1) ∈ S ξ n}) ?_ ?_ ?_
  · rintro _ ⟨ξ, rfl⟩
    exact isMeagre_captured hwb (hS ξ)
  · refine mk_range_le.trans_lt ?_
    rwa [mk_omegaOne]
  · refine eq_univ_of_forall fun g ↦ ?_
    obtain ⟨ξ, hξ⟩ := hcatch (fun n ↦ g n % (b n + 1)) fun n ↦
      Nat.lt_succ_iff.mp (Nat.mod_lt _ (Nat.succ_pos _))
    exact mem_sUnion.mpr ⟨_, ⟨ξ, rfl⟩, hξ⟩

end TopologyByExample
