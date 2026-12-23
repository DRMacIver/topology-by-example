/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomExtension.Splitting
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.RandomExtension.Splitting
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PPoint.Chain

/-!
# A nonmeagre set gives a splitting family

For an infinite subset `A` of `ω`, the binary sequences which are eventually constant on `A`
belong to countably many closed nowhere dense sets. So a nonmeagre set contains a sequence
splitting `A`. This proves `𝔰 ≤ non(ℳ)` at `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An injective definable correspondence gives an injection. -/
private theorem injects_of_rel {R : ZFSet.{u} → ZFSet.{u} → Prop} {C X : ZFSet.{u}} (hC : C ∈ M)
    (hX : X ∈ M) (hR : Definable2 M R) (h : ∀ A ∈ C, ∃ x ∈ X, R A x)
    (hinj : ∀ A ∈ C, ∀ B ∈ C, ∀ x, R A x → R B x → A = B) : HasInjectionIn M C X := by
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hC hX hR h
  refine ⟨F, hF, hFf, fun A hA B hB x _ hAx hBx ↦ ?_⟩
  have hAe := hFs A hA
  have hBe := hFs B hB
  rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hAx] at hAe
  rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hBx] at hBe
  exact hinj A hA B hB x hAe hBe

/-- `T` is the set of finite sequences with the constant value `b` on `A` from `N` onwards. -/
private def ConstTree (A b T N : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ ∀ n ∈ A, n ∉ N → ∀ v ∈ zfNat.{u} 2, ZFSet.pair n v ∈ s → v = b

private theorem constTree_def {A b : ZFSet.{u}} (hA : A ∈ M) (hb : b ∈ M) :
    Definable2 M (ConstTree A b) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ s ∈ ρ 2, s ∈ ρ 0 ↔
      ∀ n ∈ ρ 3, n ∉ ρ 1 → ∀ v ∈ ρ 4, ZFSet.pair n v ∈ s → v = ρ 5) :=
    PureDelta0.ball 2 ((PureDelta0.mem 0 1).iff (PureDelta0.ball 4 ((PureDelta0.mem 0 3).not.imp
      (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 2).imp (PureDelta0.eq 0 8))))))
  exact (h.toDefinable2 (M := M) [rndBinSeqs, A, zfNat 2, b]
    (by simp [rndBinSeqs_mem (M := M), hA, hb, trans omega_mem (zfNat_mem_omega 2)])).of_iff
      fun _ _ ↦ Iff.rfl

/-- The family of trees of sequences which are eventually `b` on `A`. -/
private theorem exists_const_family {A b : ZFSet.{u}} (hA : A ∈ M) (hi : IsInfiniteSubOmega A)
    (hb : b ∈ zfNat.{u} 2) {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) (hbc : c ≠ b) :
    ∃ ℱ ∈ M, IsCountableIn M ℱ ∧ (∀ T ∈ ℱ, IsNowhereDenseTree T) ∧
      ∀ N ∈ ZFSet.omega, ∃ T ∈ ℱ, ConstTree A b T N := by
  have hbM : b ∈ M := trans (trans omega_mem (zfNat_mem_omega 2)) hb
  have hR := constTree_def hA hbM
  have hP := powersetIn_mem (rndBinSeqs_mem (M := M))
  let ℱ := ZFSet.sep (fun T ↦ ∃ N ∈ ZFSet.omega, ConstTree A b T N) (powersetIn M rndBinSeqs.{u})
  have hℱ : ℱ ∈ M := sep_mem_of_definable
    ((DefinablePred.bex_const trans omega_mem
      (hR.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) hP
  refine ⟨ℱ, hℱ, injects_of_rel hℱ omega_mem hR (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
    fun S hS T hT N h h' ↦ ?_, fun T hT ↦ ?_, fun N hN ↦ ?_⟩
  · have hS := ((mem_powersetIn rndBinSeqs_mem).mp (ZFSet.mem_sep.mp hS).1).2
    have hT := ((mem_powersetIn rndBinSeqs_mem).mp (ZFSet.mem_sep.mp hT).1).2
    exact ZFSet.ext fun s ↦ ⟨fun hs ↦ (h' s (hS hs)).mpr ((h s (hS hs)).mp hs),
      fun hs ↦ (h s (hT hs)).mpr ((h' s (hT hs)).mp hs)⟩
  · obtain ⟨hT, N, hN, h⟩ := ZFSet.mem_sep.mp hT
    refine ⟨((mem_powersetIn rndBinSeqs_mem).mp hT).2, fun s hs ↦ ?_⟩
    obtain ⟨m, hm, hsF⟩ := mem_finSeqs.mp hs
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨n, hn, hNn⟩ := hi.2 (zfNat (max j k)) (zfNat_mem_omega _)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hi.1 hn)
    have hlt := zfNat_mem_iff.mp hNn
    obtain ⟨t, ht, hst, hL, hfill⟩ := extend_const_mem_rndBinSeqs hs hc (i + 1)
    refine ⟨t, ht, hst, fun htT ↦ hbc ((h t ht).mp htT _ hn (fun h' ↦ ?_) c hc
      (hfill _ (hL (zfNat_mem_iff.mpr (by omega))) fun h' ↦ ?_))⟩
    · have := zfNat_mem_iff.mp h'
      omega
    · rw [dom_eq_of_isFunc hsF] at h'
      have := zfNat_mem_iff.mp h'
      omega
  · have hNM : N ∈ M := trans omega_mem hN
    have hs : Definable1 M (fun s ↦ ∀ n ∈ A, n ∉ N → ∀ v ∈ zfNat.{u} 2,
        ZFSet.pair n v ∈ s → v = b) := ((PureDelta0.ball 2
      ((PureDelta0.mem 0 2).not.imp (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp
        (PureDelta0.eq 0 6))))).toDefinable1 (M := M) [N, A, zfNat 2, b]
      (by simp [hNM, hA, hbM, trans omega_mem (zfNat_mem_omega 2)])).of_iff  fun _ _ ↦ Iff.rfl
    have hT : ConstTree A b (ZFSet.sep (fun s ↦ ∀ n ∈ A, n ∉ N → ∀ v ∈ zfNat.{u} 2,
        ZFSet.pair n v ∈ s → v = b) rndBinSeqs.{u}) N := fun s hs ↦ by simp [ZFSet.mem_sep, hs]
    exact ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn rndBinSeqs_mem).mpr
      ⟨sep_mem_of_definable hs rndBinSeqs_mem, ZFSet.sep_subset⟩, N, hN, hT⟩, hT⟩

/-- A real outside every tree of the family takes a value other than `b` infinitely often on
`A`. -/
private theorem exists_other_value {A b x ℱ N : ZFSet.{u}}
    (h : ∀ N ∈ ZFSet.omega, ∃ T ∈ ℱ, ConstTree A b T N) (hxℱ : ∀ T ∈ ℱ, ¬ InTreeBody x T)
    (hN : N ∈ ZFSet.omega) (hA : A ⊆ ZFSet.omega) :
    ∃ n ∈ A, N ∈ n ∧ ∃ v ∈ zfNat.{u} 2, ZFSet.pair n v ∈ x ∧ v ≠ b := by
  obtain ⟨T, hT, hTN⟩ := h _ (ZFSet.omega_succ hN)
  have := hxℱ T hT
  simp only [InTreeBody, not_forall] at this
  obtain ⟨s, hs, hsx, hsT⟩ := this
  rw [hTN s hs] at hsT
  push Not at hsT
  obtain ⟨n, hn, hNn, v, hv, hvs, hvb⟩ := hsT
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hA hn)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hN
  refine ⟨_, hn, zfNat_mem_iff.mpr ?_, v, hv, hsx hvs, hvb⟩
  have h : ¬ i < j + 1 := fun h ↦ hNn (zfNat_mem_iff.mpr h)
  omega

/-- If `non(ℳ) = ℵ₁` then `𝔰 = ℵ₁`. -/
theorem meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In
    (h : MeagreUniformityEqAleph1In M) : SplittingNumberEqAleph1In M := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨X, hX, hX1, hXC, hXn⟩ := h
  let R := fun B x : ZFSet.{u} ↦ ∀ n ∈ ZFSet.omega, n ∈ B ↔ ZFSet.pair n (zfNat.{u} 1) ∈ x
  let C := ZFSet.sep (fun B ↦ IsInfiniteSubOmega B ∧ ∃ x ∈ X, R B x) (powersetIn M ZFSet.omega)
  have hC : C ∈ M := sep_mem_of_definable
    ((definable1_infiniteSubOmega.and (DefinablePred.bex_const trans hX
      (definable2_eq_ones.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ Iff.rfl)
        (powersetIn_mem hW)
  have hCX : HasInjectionIn M C X := by
    refine injects_of_rel hC hX definable2_eq_ones (fun _ h ↦ (ZFSet.mem_sep.mp h).2.2)
      fun A hA B hB x hAx hBx ↦ ?_
    have hAs := (ZFSet.mem_sep.mp hA).2.1.1
    have hBs := (ZFSet.mem_sep.mp hB).2.1.1
    exact ZFSet.ext fun n ↦ ⟨fun h ↦ (hBx n (hAs h)).mpr ((hAx n (hAs h)).mp h),
      fun h ↦ (hAx n (hBs h)).mpr ((hBx n (hBs h)).mp h)⟩
  refine ⟨C, hC, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1, hasInjectionIn_trans hC hX aleph1In_mem hCX
    hX1, fun A hA hi ↦ ?_⟩
  have hAM := ((mem_powersetIn hW).mp hA).1
  have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h0 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by simpa using zfNat_injective h
  obtain ⟨𝒰, h𝒰, h𝒰c, h𝒰n, h𝒰N⟩ := exists_const_family hAM hi h0 h1 h01.symm
  obtain ⟨𝒱, h𝒱, h𝒱c, h𝒱n, h𝒱N⟩ := exists_const_family hAM hi h1 h0 h01
  obtain ⟨x, hxX, hx⟩ := hXn (𝒰 ∪ 𝒱) (union_mem h𝒰 h𝒱) (isCountableIn_union h𝒰 h𝒱 h𝒰c h𝒱c)
    fun T hT ↦ (ZFSet.mem_union.mp hT).elim (h𝒰n T) (h𝒱n T)
  have hxC := hXC hxX
  have hxF := (mem_cantorRealsIn.mp hxC).2
  have hin : IsInfiniteSubOmega (A ∩ ones x) := by
    refine ⟨fun _ h ↦ hi.1 (ZFSet.mem_inter.mp h).1, fun N hN ↦ ?_⟩
    obtain ⟨n, hn, hNn, v, hv, hvx, hvb⟩ := exists_other_value h𝒰N
      (fun T hT ↦ hx T (ZFSet.mem_union.mpr (.inl hT))) hN hi.1
    rcases eq_zero_or_one_of_mem_two hv with rfl | rfl
    · exact (hvb rfl).elim
    · exact ⟨n, ZFSet.mem_inter.mpr ⟨hn, mem_ones.mpr ⟨hi.1 hn, hvx⟩⟩, hNn⟩
  have hout : IsInfiniteSubOmega (A \ ones x) := by
    refine ⟨fun _ h ↦ hi.1 (ZFSet.mem_sdiff.mp h).1, fun N hN ↦ ?_⟩
    obtain ⟨n, hn, hNn, v, hv, hvx, hvb⟩ := exists_other_value h𝒱N
      (fun T hT ↦ hx T (ZFSet.mem_union.mpr (.inr hT))) hN hi.1
    exact ⟨n, ZFSet.mem_sdiff.mpr ⟨hn, fun ho ↦ hvb
      ((hxF.2 n (hi.1 hn)).unique hvx (mem_ones.mp ho).2)⟩, hNn⟩
  refine ⟨ones x, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hW).mpr
    ⟨ones_mem (trans hX hxX), ZFSet.sep_subset⟩, ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩, x, hxX,
      fun n hn ↦ by simp only [mem_ones, hn, true_and]⟩, hin, hout⟩
  obtain ⟨n, hn, hNn⟩ := hin.2 N hN
  exact ⟨n, (ZFSet.mem_inter.mp hn).2, hNn⟩

end TopologyByExample.Forcing
