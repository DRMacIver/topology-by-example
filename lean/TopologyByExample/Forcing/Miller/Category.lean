/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Principles.Miller
import TopologyByExample.Forcing.Definability.Choice

/-!
# Covering Cantor space by the monochromatic trees of a reaping family

For each member of an internal reaping family, the binary sequences constant on it form
a closed nowhere dense set. These sets cover Cantor space in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerReapingIn

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private def MonoOn (b s : ZFSet.{u}) : Prop :=
  (∀ n ∈ b, ZFSet.pair n (zfNat 0) ∉ s) ∨ (∀ n ∈ b, ZFSet.pair n (zfNat 1) ∉ s)

private theorem mono_def (i j : ℕ) : Delta0Pred M (fun ρ ↦ MonoOn (ρ i) (ρ j)) := by
  have ht := trans (M := M)
  have bit (k : ℕ) : Delta0Pred M (fun ρ ↦ ∀ n ∈ ρ i, ZFSet.pair n (zfNat k) ∉ ρ j) :=
    Delta0Pred.ball ht i (((Delta0Pred.pair_mem ht nonempty 1 0 (j + 2)).spec
      (ht omega_mem (zfNat_mem_omega k))).not)
  exact (bit 0).or (bit 1)

private theorem fill {b s : ZFSet.{u}} (hb : IsInfiniteSubOmega b)
    (hs : s ∈ rndBinSeqs.{u}) {i : ℕ} (hi : i < 2) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ ∃ n ∈ b, ZFSet.pair n (zfNat i) ∈ t := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, hn, hmn⟩ := hb.2 m hm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hb.1 hn)
  obtain ⟨t, ht, hst, hsub, hfill⟩ :=
    extend_const_mem_rndBinSeqs hs (zfNat_mem_iff.mpr hi) (k + 1)
  refine ⟨t, ht, hst, _, hn, hfill _ (hsub (zfNat_mem_iff.mpr (Nat.lt_succ_self k))) ?_⟩
  rw [dom_eq_of_isFunc hf]
  exact ZFSet.mem_asymm hmn

private theorem tree_spec {b : ZFSet.{u}} (hb : b ∈ M) :
    ZFSet.sep (MonoOn b) rndBinSeqs ∈ powersetIn M rndBinSeqs := by
  apply (mem_powersetIn rndBinSeqs_mem).mpr
  have hd : Definable1 M (MonoOn b) := ((mono_def 0 1).spec hb).toDefinable
  exact ⟨sep_mem_of_definable hd rndBinSeqs_mem,
    fun _ hs ↦ (ZFSet.mem_sep.mp hs).1⟩

/-- A reaping family of size at most ℵ₁ gives a cover by at most ℵ₁ nowhere dense trees. -/
theorem meagreCoveringEqAleph1In (h : MillerReapingIn M) : MeagreCoveringEqAleph1In M := by
  obtain ⟨B, hB, hi, hinf, hr⟩ := h
  have ht := trans (M := M)
  let P (b T : ZFSet.{u}) := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ MonoOn b s
  have hd : Definable2 M P :=
    (Delta0Pred.ball_const ht rndBinSeqs_mem
      ((Delta0Pred.mem nonempty 0 2).iff (mono_def 1 0))).toDefinable
  obtain ⟨F, hF, hf, he⟩ := exists_selector_of_definable hB (powersetIn_mem rndBinSeqs_mem) hd
    (fun b hb ↦ ⟨_, tree_spec (ht hB hb), fun _ hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩)
  have hi' := hasInjectionIn_trans (ran_mem hF) hB aleph1In_mem
    (hasInjectionIn_ran_of_func hB hF hf) hi
  refine ⟨ran F, ran_mem hF, hi', fun T hT ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨b, hp⟩ := mem_ran.mp hT
    obtain ⟨hb, hm⟩ := ZFSet.pair_mem_prod.mp (hf.1 hp)
    refine ⟨((mem_powersetIn rndBinSeqs_mem).mp hm).2, fun s hs ↦ ?_⟩
    obtain ⟨u, hu, hsu, j, hj, hj'⟩ := fill (hinf b hb) hs (i := 0) (by decide)
    obtain ⟨v, hv, huv, k, hk, hk'⟩ := fill (hinf b hb) hu (i := 1) (by decide)
    refine ⟨v, hv, fun _ h ↦ huv (hsu h), fun hvT ↦ ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hp] at hvT
    exact ((he b hb v hv).mp hvT).elim (fun h ↦ h j hj (huv hj')) (fun h ↦ h k hk hk')
  · obtain ⟨hxm, hxf⟩ := mem_cantorRealsIn.mp hx
    let A := ZFSet.sep (fun n ↦ ZFSet.pair n (zfNat 1) ∈ x) ZFSet.omega
    have hm : A ∈ powersetIn M ZFSet.omega := by
      have hd' : Delta0Pred M (fun ρ ↦ ZFSet.pair (ρ 0) (zfNat 1) ∈ x) :=
        (Delta0Pred.pair_mem_const ht nonempty hxm 1 0).spec
          (ht omega_mem (zfNat_mem_omega 1))
      have hs : Definable1 M (fun n ↦ ZFSet.pair n (zfNat 1) ∈ x) := hd'.toDefinable
      exact (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable hs omega_mem,
        fun _ hn ↦ (ZFSet.mem_sep.mp hn).1⟩
    obtain ⟨b, hb, hmono⟩ := hr A hm
    have hp := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hb)
    refine ⟨_, mem_ran.mpr ⟨b, hp⟩, fun s hs hsub ↦ (he b hb s hs).mpr ?_⟩
    rcases hmono with h | h
    · exact Or.inl fun n hn hn' ↦ Nat.zero_ne_one (zfNat_injective
        ((isFunction_of_isFunc hxf).2 n _ _ (hsub hn') (ZFSet.mem_sep.mp (h hn)).2))
    · refine Or.inr fun n hn hn' ↦ ZFSet.notMem_empty n ?_
      rw [← h]
      exact ZFSet.mem_inter.mpr ⟨hn, ZFSet.mem_sep.mpr ⟨(hinf b hb).1 hn, hsub hn'⟩⟩

end TopologyByExample.Forcing.MillerReapingIn
