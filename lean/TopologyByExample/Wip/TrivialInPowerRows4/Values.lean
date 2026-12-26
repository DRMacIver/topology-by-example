/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.SuppliedRates.Supply
public import TopologyByExample.Wip.TrivialInPowerRows4.Stage
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.Nonmeagre
import TopologyByExample.Forcing.TreePoset.Model
import all TopologyByExample.Forcing.CreatureModel.Covering

/-!
# The covering number and the bounding number from fast functions

Let every element of a model belong to a countable elementary submodel which is good for the system
of some fast function of the ground model. Then each function of the model is eventually different
from some fast function, and it does not dominate all fast functions. If the ground model satisfies
the continuum hypothesis and has the same `ω₁`, then `cov(ℳ) = 𝔟 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarPoint

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit
open Encodable
open RandomGuess (GoodR TestSystem ar_of_bdef exists_choice pair_mem_pairSep)
open SuppliedRates MeasuredModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- A submodel which contains two given sets. -/
private theorem exists_submodel (hs : SuppliedR W (systems V U) farRates) {x y : ZFSet.{u}}
    (hx : x ∈ W) (hy : y ∈ W) : ∃ θ N, ArithModel W θ N ∧ x ∈ N ∧ y ∈ N ∧ ∃ δ ∈ aleph1In V,
      (far V (fn (U δ)) δ).Mem N ∧
        GoodR (far V (fn (U δ)) δ) farRates N := by
  obtain ⟨θ, hθ, hθr, hθ1, N, hN, hxN, _, ⟨δ, hδ, rfl⟩, h1, -, h2⟩ :=
    hs (ZFSet.pair (ZFSet.pair x y) primSet) (pair_mem (pair_mem hx hy) primSet_mem)
  have hm : Model W θ N := ⟨hθ, hθr, hθ1, hN⟩
  have hp {x y} (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular
    hm.elem.2.2 h
  obtain ⟨h3, h4⟩ := hp hxN
  exact ⟨θ, N, ⟨hm, h4⟩, (hp h3).1, (hp h3).2, δ, hδ, h1, h2⟩

/-- **The covering number.** -/
theorem meagreCoveringEqAleph1In (h : IsGround V ι r U) (hVW : V ⊆ W)
    (hs : SuppliedR W (systems V U) farRates) (h1 : aleph1In V = aleph1In W) :
    MeagreCoveringEqAleph1In W := by
  have hB := rndBinSeqs_mem (M := V)
  have hP := powersetIn_mem hB
  have hω := omega_mem (M := V)
  let ℱ := ZFSet.sep (fun T ↦ ∀ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs, s ⊆ t ∧ t ∉ T)
    (powersetIn V rndBinSeqs)
  have hℱ : ℱ ∈ V := sep_mem_of_definable (by zfdef) hP
  have hc : HasInjectionIn V ℱ (aleph1In V) :=
    hasInjectionIn_trans hℱ hP aleph1In_mem (hasInjectionIn_of_subset hℱ ZFSet.sep_subset)
      (hasInjectionIn_trans hP (powersetIn_mem omega_mem) aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs)
        ⟨ι, h.memι, h.inj⟩)
  obtain ⟨i, hi, hii⟩ := hc
  obtain ⟨c, hcV, hc⟩ := hasInjectionIn_omega_prod_omega (M := V)
  refine ⟨ℱ, hVW hℱ, ⟨i, hVW hi, h1 ▸ hii⟩, fun T hT ↦ ?_, fun y hy ↦ ?_⟩
  · obtain ⟨h2, h3⟩ := ZFSet.mem_sep.mp hT
    exact ⟨((mem_powersetIn hB).mp h2).2, h3⟩
  · obtain ⟨hyW, hyf⟩ := mem_cantorRealsIn.mp hy
    obtain ⟨θ, N, hm, hyN, hcN, δ, hδ, hTN, hG⟩ := exists_submodel hs hyW (hVW hcV)
    have hne := hm.nonempty
    have hωN := hm.omega
    have h1N := hm.nat 1
    have h0N : (∅ : ZFSet.{u}) ∈ N := hm.nat 0
    let Y : Set (ℕ × ℕ) := {p | CreatureModel.Hit c y (zfNat p.1) (zfNat p.2)}
    have hY : Ar (reals N) fun p ↦ p ∈ Y := by
      have hv (j a k : ZFSet.{u}) : (∃ v ∈ c, ∃ d ∈ v, ∃ p ∈ d, v = ZFSet.pair p k ∧
          p = ZFSet.pair j a) ↔ ZFSet.pair (ZFSet.pair j a) k ∈ c := by
        constructor
        · rintro ⟨_, hv, d, -, _, -, rfl, rfl⟩
          exact hv
        · exact fun h ↦ ⟨_, h, {ZFSet.pair j a}, by simp [ZFSet.pair], _, by simp, rfl, rfl⟩
      have := ar_of_bdef hm (R := fun j a _ _ _ ↦
        (∀ k ∈ ZFSet.omega.{u}, (∃ v ∈ c, ∃ d ∈ v, ∃ p ∈ d, v = ZFSet.pair p k ∧
          p = ZFSet.pair j a) → ZFSet.pair k (zfNat 1) ∈ y) ∧
        ∀ i ∈ a, ∀ k ∈ ZFSet.omega.{u}, (∃ v ∈ c, ∃ d ∈ v, ∃ p ∈ d, v = ZFSet.pair p k ∧
          p = ZFSet.pair j i) → ZFSet.pair k ∅ ∈ y) (by bdef hne)
      simp only [hv] at this
      exact this.comp hm.arithClosed (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0))
        (by have := hm.arithClosed; arith this)
    have hlt {j a a' : ℕ} (h : (j, a) ∈ Y) (h' : (j, a') ∈ Y) : ¬ a' < a := fun haa ↦ by
      obtain ⟨k, hk, -⟩ := hc.1.2 _
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega a'⟩)
      have hkω := (ZFSet.pair_mem_prod.mp (hc.1.1 hk)).2
      exact empty_ne_zfNat_one.symm ((isFunction_of_isFunc hyf).2 _ _ _ (h'.1 k hkω hk)
        (h.2 _ (zfNat_mem_iff.mpr haa) k hkω hk))
    have hslim : Slim Y := ⟨0, 0, fun j _ ↦ by
      by_cases hn : ∃ a, (j, a) ∈ Y
      · obtain ⟨a, ha⟩ := hn
        refine (few_singleton a (Nat.one_le_two_pow)).mono (fun a' ha' ↦ ?_) le_rfl
        have h2 := hlt ha ha'
        have h3 := hlt ha' ha
        exact Set.mem_singleton_iff.mpr (by omega)
      · exact few_empty.mono (fun a ha ↦ hn ⟨a, ha⟩) le_rfl⟩
    obtain ⟨m, hmis⟩ := avoid_of_good hm hTN hG hY hslim
    have hO := pairs_mem (V := V) (Q := fun j a ↦ fn (U δ) j = a) (h.ar_fn hδ)
    let O := pairs.{u} fun j a ↦ fn (U δ) j = a
    have hOm (a b : ZFSet.{u}) : ZFSet.pair a b ∈ O ↔ ∃ j a' : ℕ, a = zfNat j ∧ b = zfNat a' ∧
        fn (U δ) j = a' := mem_pairs.trans (by simp [ZFSet.pair_inj])
    let x : ZFSet.{u} := ZFSet.prod {∅} O
    have hx : x ∈ V := prod_mem (singleton_mem (empty_mem V)) hO
    have hxm (j : ℕ) (a : ZFSet.{u}) : ZFSet.pair ∅ (ZFSet.pair (zfNat j) a) ∈ x ↔
        a = zfNat (fn (U δ) j) := by
      rw [ZFSet.pair_mem_prod, and_iff_right (ZFSet.mem_singleton.mpr rfl), hOm]
      constructor
      · rintro ⟨j', a, hj, rfl, rfl⟩
        rw [zfNat_injective hj]
      · rintro rfl
        exact ⟨_, _, rfl, rfl, rfl⟩
    have h0V := empty_mem V
    have hmV := trans hω (zfNat_mem_omega.{u} m)
    have h1V := trans hω (zfNat_mem_omega.{u} 1)
    have hT := CreatureModel.isNowhereDense_missTree hc (l := ∅) m fun j ↦ ⟨_, (hxm j _).mpr rfl⟩
    have hTV : CreatureModel.missTree c x ∅ (zfNat m) ∈ V :=
      sep_mem_of_definable (by unfold CreatureModel.Hit; zfdef) hB
    refine ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr ⟨hTV, ZFSet.sep_subset⟩, hT.2⟩,
      fun t ht hty ↦ ZFSet.mem_sep.mpr ⟨ht, fun j hj hmj a ha hxa hit ↦ ?_⟩⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain rfl := (hxm j a).mp hxa
    exact hmis j (zfNat_subset_iff.mp hmj) ⟨fun k hk h ↦ hty (hit.1 k hk h),
      fun i hi k hk h ↦ hty (hit.2 i hi k hk h)⟩

/-- **The bounding number.** -/
theorem boundingNumberEqAleph1In (h : IsGround V ι r U) (hVW : V ⊆ W)
    (hs : SuppliedR W (systems V U) farRates) (h1 : aleph1In V = aleph1In W) :
    BoundingNumberEqAleph1In W := by
  have hω := omega_mem (M := V)
  have hωω := prod_mem hω hω
  have hP := powersetIn_mem hωω
  have hF := omegaFunsIn_mem (M := V)
  obtain ⟨i, hi, hii⟩ : HasInjectionIn V (omegaFunsIn V) (aleph1In V) :=
    hasInjectionIn_trans hF hP aleph1In_mem (hasInjectionIn_of_subset hF fun f hf ↦
        (mem_powersetIn hωω).mpr ⟨(mem_omegaFunsIn.mp hf).1, (mem_omegaFunsIn.mp hf).2.1⟩)
      (hasInjectionIn_trans hP (powersetIn_mem omega_mem) aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hωω omega_mem hasInjectionIn_omega_prod_omega)
        ⟨ι, h.memι, h.inj⟩)
  refine ⟨omegaFunsIn V, hVW hF, ⟨i, hVW hi, h1 ▸ hii⟩, fun f hf ↦ mem_omegaFunsIn.mpr
    ⟨hVW (mem_omegaFunsIn.mp hf).1, (mem_omegaFunsIn.mp hf).2⟩, fun g hg ↦ ?_⟩
  obtain ⟨hgW, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨θ, N, hm, hgN, -, δ, hδ, hTN, hG⟩ := exists_submodel hs hgW (empty_mem W)
  have hA := hm.arithClosed
  have hne := hm.nonempty
  choose b hb using fun n ↦ mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega n))
  have hgn := isFunction_of_isFunc hgf
  have hgm (n c : ℕ) : ZFSet.pair (zfNat n) (zfNat c) ∈ g ↔ b n = c := by
    have hp := pair_apply_mem hgn (a := zfNat n) (by
      rw [dom_eq_of_isFunc hgf]
      exact zfNat_mem_omega n)
    rw [hb] at hp
    exact ⟨fun h ↦ zfNat_injective (hgn.2 _ _ _ hp h), fun h ↦ h ▸ hp⟩
  have h4 := ar_of_bdef hm (R := fun n c _ _ _ ↦ ZFSet.pair n c ∈ g) (by bdef hne)
  simp only [hgm] at h4
  obtain ⟨Q, hQ, hQb⟩ : ∃ Q : ℕ × ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧
    ∀ i c, b i = c ↔ Q (i, c, 0, 0, 0) := ⟨_, h4, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨φ, hφ, hφA⟩ := exists_choice hA (R := fun u v : ℕ ↦ ∀ w : List ℕ, encode w = u →
      ∀ c : ℕ, Q (w.length, c, 0, 0, 0) → c + w.length < v)
    (by arith hA [hQ, Primrec.nat_add]) fun u ↦ by
      by_cases hu : ∃ w : List ℕ, encode w = u
      · obtain ⟨w, rfl⟩ := hu
        refine ⟨b w.length + w.length + 1, fun w' hw c hc ↦ ?_⟩
        rw [encode_injective hw] at hc ⊢
        rw [← (hQb _ _).mpr hc]
        omega
      · exact ⟨0, fun w hw ↦ (hu ⟨w, hw⟩).elim⟩
  have hO := pairs_mem (V := V) (Q := fun j a ↦ fn (U δ) j = a) (h.ar_fn hδ)
  let O := pairs.{u} fun j a ↦ fn (U δ) j = a
  have hOm (a b : ZFSet.{u}) : ZFSet.pair a b ∈ O ↔ ∃ j a' : ℕ, a = zfNat j ∧ b = zfNat a' ∧
      fn (U δ) j = a' := mem_pairs.trans (by simp [ZFSet.pair_inj])
  have hOm' (j a : ℕ) : ZFSet.pair (zfNat j) (zfNat a) ∈ O ↔ fn (U δ) j = a := by
    rw [hOm]
    constructor
    · rintro ⟨j', a', hj, ha, h⟩
      rwa [zfNat_injective hj, zfNat_injective ha]
    · exact fun h ↦ ⟨_, _, rfl, rfl, h⟩
  let f := ZFSet.pairSep (fun a b ↦ ZFSet.pair a b ∈ O) ZFSet.omega ZFSet.omega
  have hfV : f ∈ V := pairSep_mem (by zfdef) hω hω
  have hfm (j a : ℕ) : ZFSet.pair (zfNat j) (zfNat a) ∈ f ↔ fn (U δ) j = a :=
    pair_mem_pairSep.trans ((and_iff_right (zfNat_mem_omega j)).trans
      ((and_iff_right (zfNat_mem_omega a)).trans (hOm' j a)))
  have hOf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    refine ⟨fun z hz ↦ ?_, fun j hj ↦ ?_⟩
    · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      refine ⟨zfNat (fn (U δ) j), (hfm _ _).mpr rfl, fun a ha ↦ ?_⟩
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp (pair_mem_pairSep.mp ha).2.1
      rw [(hfm _ _).mp ha]
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hfV, hOf⟩, ?_⟩
  rintro ⟨n₀, hn₀, hle⟩
  obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hn₀
  obtain ⟨n, hn, H⟩ := catch_of_good hm hTN hG hφA n₀
  have h7 := hφ _ (cut (fn (U δ)) n) rfl (b n) (by rw [length_cut]; exact (hQb _ _).mp rfl)
  rw [length_cut] at h7
  have h5 := H n le_rfl (by omega)
  have h6 := hle _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
  rw [hb, apply_eq_of_mem (isFunction_of_isFunc hOf) ((hfm n _).mpr rfl), zfNat_subset_iff] at h6
  omega

end TopologyByExample.Forcing.FarPoint
