/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer018
public import TopologyByExample.Forcing.SubOstaszewski.Internal
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Preservation of dense systems of neighbourhoods

Let a dense system of neighbourhoods on `ω₁` fail to be dense after forcing with a ccc poset. Then
the ground model has a sequence of `ω₁` conditions `ρ c` and points `υ c` such that no uncountable
set of the conditions consists of pairwise compatible conditions, in any transitive model which has
the same `ω₁` and in which the system is dense. Hence posets with property K preserve dense systems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem

section Transfer

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {T : ZFSet.{u}}

/-- In a larger model with the same `ω₁`, a dense system remains one if it remains dense. -/
theorem IsDenseSystemIn.mono (h : IsDenseSystemIn M T) (hMN : M ⊆ N)
    (h1 : aleph1In N = aleph1In M) (hd : IsDenseIn N T) : IsDenseSystemIn N T := by
  obtain ⟨hf, hself, hs, -⟩ := h
  refine ⟨⟨fun p hp ↦ ?_, ?_⟩, ?_, hs, hd⟩
  · obtain ⟨a, ha, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    obtain ⟨hrM, hrs⟩ := (mem_powersetIn (prod_mem omega_mem aleph1In_mem)).mp hr
    exact ZFSet.pair_mem_prod.mpr ⟨h1 ▸ ha, (mem_powersetIn (prod_mem omega_mem aleph1In_mem)).mpr
      ⟨hMN hrM, h1 ▸ hrs⟩⟩
  · rw [h1]
    exact hf.2
  · rw [h1]
    exact hself

end Transfer

/-- Every sequence of `ω₁` conditions in the model has an uncountable subsequence of pairwise
compatible conditions. -/
@[expose] def HasPropertyKIn (M : Set ZFSet.{u}) [TransitiveModel M] (P : ForcingPoset M) : Prop :=
  ∀ ρ ∈ M, ZFSet.IsFunc (aleph1In M) P.P ρ → ∃ A ∈ M, A ⊆ aleph1In M ∧ ¬ IsCountableIn M A ∧
    ∀ c ∈ A, ∀ c' ∈ A, P.Compat (apply ρ c) (apply ρ c')

/-- The sequence `υ` of points and the relation `C` on their indices contradict density if `C`
holds on an uncountable set. -/
@[expose] def IsBad (O T υ : ZFSet.{u}) (C : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ZFSet.IsFunc O O υ ∧ ∀ c ∈ O, c ∈ apply υ c ∧ ∃ x ∈ O, c ∈ x ∧ ∃ n ∈ ZFSet.omega.{u},
    ∀ c' ∈ O, C c c' → ¬ Nb T x n (apply υ c')

/-- A bad sequence has no uncountable homogeneous set in a model in which the system is dense. -/
theorem IsBad.false {N : Set ZFSet.{u}} [TransitiveModel N] {T υ A : ZFSet.{u}}
    {C : ZFSet.{u} → ZFSet.{u} → Prop} (h : IsBad (aleph1In N) T υ C) (hT : IsDenseIn N T)
    (hυ : υ ∈ N) (hA : A ∈ N) (hAs : A ⊆ aleph1In N) (hAc : ¬ IsCountableIn N A)
    (hC : ∀ c ∈ A, ∀ c' ∈ A, C c c') : False := by
  obtain ⟨hf, h⟩ := h
  have h1 := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  let Y := ZFSet.sep (fun y ↦ ∃ c ∈ A, ZFSet.pair c y ∈ υ) (aleph1In N)
  have hY : Y ∈ N := sep_mem_of_definable (((PureDelta0.bex.{u} 1
    (PureDelta0.pair_mem 0 1 3)).toDefinable1 (M := N) [A, υ] (by simp [hA, hυ])).of_iff
      fun _ _ ↦ Iff.rfl) h1
  have hYm {c : ZFSet.{u}} (hc : c ∈ A) : apply υ c ∈ Y :=
    ZFSet.mem_sep.mpr ⟨apply_mem_codomain hf (hAs hc), c, hc,
      pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hAs hc)⟩
  have hYc : ¬ IsCountableIn N Y := fun hYc ↦ by
    obtain ⟨b, hb, hYb⟩ := exists_bound_of_isCountableIn_aleph1 hY ZFSet.sep_subset hYc
    obtain ⟨c, hc, hbc⟩ := unbounded_of_uncountable_aleph1 hA hAs hAc b hb
    exact ZFSet.mem_asymm ((ho.mem (hAs hc)).isTransitive.mem_trans (hYb _ (hYm hc)) hbc)
      (h c (hAs hc)).1
  obtain ⟨b, hb, hd⟩ := hT Y hY ZFSet.sep_subset hYc
  obtain ⟨c, hc, hbc⟩ := unbounded_of_uncountable_aleph1 hA hAs hAc b hb
  obtain ⟨-, x, hx, hcx, n, hn, hno⟩ := h c (hAs hc)
  obtain ⟨y, hy, hxy⟩ := hd x hx ((ho.mem hx).isTransitive.mem_trans hbc hcx) n hn
  obtain ⟨-, c', hc', hy'⟩ := ZFSet.mem_sep.mp hy
  refine hno c' (hAs hc') (hC c hc c' hc') ?_
  rwa [apply_eq_of_mem (isFunction_of_isFunc hf) hy']

section Name

variable (M : CTM.{u}) (P : ForcingPoset M.carrier)

/-- A set of countable ordinals in the extension by a ccc poset is given by a relation in the ground
model between ordinals and conditions. -/
private theorem exists_relation {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend P hG).carrier) :
    ∃ D ∈ M.carrier, ∀ z ∈ aleph1In M.carrier, z ∈ Y ↔ ∃ q ∈ G, ZFSet.pair z q ∈ D := by
  obtain ⟨σ, hσ, hσN, rfl⟩ := hY
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨F, hF, -, hFG⟩ := ccc_nice_antichain_map M P h1 hσ hσN
  obtain ⟨hFM, hFf⟩ := (mem_funsIn h1 (antichainsIn_mem P)).mp hF
  obtain ⟨D, hD, hDm⟩ := Hechler.exists_graph h1 P.P_mem hFM hFf
  refine ⟨D, hD, fun z hz ↦ (hFG z hz G hG).trans ⟨?_, ?_⟩⟩
  · rintro ⟨q, hq, hqG⟩
    exact ⟨q, hqG, (hDm z q).mpr ⟨hz, hG.subset hqG, hq⟩⟩
  · rintro ⟨q, hqG, hq⟩
    exact ⟨q, ((hDm z q).mp hq).2.2, hqG⟩

/-- If a system of the ground model is not dense in the extension by a ccc poset, then the ground
model has a bad sequence indexed by conditions. -/
theorem exists_isBad (hP : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {T : ZFSet.{u}} (hT : T ∈ M.carrier) (hd : ¬ IsDenseIn (M.extend P hG).carrier T) :
    ∃ ρ ∈ M.carrier, ∃ υ ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) P.P ρ ∧
      IsBad (aleph1In M.carrier) T υ fun c c' ↦ P.Compat (apply ρ c) (apply ρ c') := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hO := isOrdinal_aleph1In (M := M.carrier)
  have hκ := ccc_aleph1In_eq M P hP hG
  unfold IsDenseIn at hd
  rw [hκ] at hd
  push Not at hd
  obtain ⟨Y, hY, hYs, hYc, hno⟩ := hd
  have hYu := unbounded_of_uncountable_aleph1 hY (hκ.symm ▸ hYs) hYc
  rw [hκ] at hYu
  obtain ⟨D, hD, hDY⟩ := exists_relation M P hG hY
  -- a condition, a point which it puts into the set, and a neighbourhood which it keeps empty
  let R (c t : ZFSet.{u}) : Prop := ∃ r ∈ P.P, ∃ y ∈ aleph1In M.carrier,
    t = ZFSet.pair r y ∧ c ∈ y ∧ (∃ q ∈ P.P, ZFSet.pair y q ∈ D ∧ ZFSet.pair r q ∈ P.le) ∧
    ∃ x ∈ aleph1In M.carrier, c ∈ x ∧ ∃ n ∈ ZFSet.omega.{u}, ∀ b ∈ aleph1In M.carrier, Nb T x n b →
      ∀ q ∈ P.P, ZFSet.pair b q ∈ D → ¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s q ∈ P.le
  have hR : Definable2 M.carrier R := by
    have hraw := PureDelta0.bex.{u} 2 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 3).and
      ((PureDelta0.mem 2 0).and ((PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 7).and
        (PureDelta0.pair_mem 2 0 8))).and (PureDelta0.bex 5 ((PureDelta0.mem 3 0).and
          (PureDelta0.bex 9 (PureDelta0.ball 7 ((delta0_nb 12 2 1 0).imp (PureDelta0.ball 7
            ((PureDelta0.pair_mem 1 0 10).imp (PureDelta0.bex 8
              ((PureDelta0.pair_mem 0 6 12).and (PureDelta0.pair_mem 0 1 12))).not)))))))))))
    exact (hraw.toDefinable2 (M := M.carrier) [P.P, aleph1In M.carrier, D, P.le, ZFSet.omega, T] (by
      simp [P.P_mem, h1, hD, P.le_mem, hw, hT])).of_iff fun _ _ ↦ Iff.rfl
  have hex (c : ZFSet.{u}) (hc : c ∈ aleph1In M.carrier) :
      ∃ t ∈ ZFSet.prod P.P (aleph1In M.carrier), R c t := by
    obtain ⟨x, hx, hcx, n, hn, hxn⟩ := hno c hc
    obtain ⟨y, hy, hcy⟩ := hYu c hc
    obtain ⟨q, hq, hyq⟩ := (hDY y (hYs hy)).mp hy
    let E := ZFSet.sep (fun s ↦ ∃ b ∈ aleph1In M.carrier, Nb T x n b ∧ ∃ q ∈ P.P,
      ZFSet.pair b q ∈ D ∧ ZFSet.pair s q ∈ P.le) P.P
    have hE : E ∈ M.carrier := by
      have hraw := PureDelta0.bex.{u} 1 ((delta0_nb 8 6 7 0).and (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 6))))
      exact sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier)
        [aleph1In M.carrier, P.P, D, P.le, x, n, T] (by
          simp [P.P_mem, h1, hD, P.le_mem, hT, trans h1 hx, trans hw hn])).of_iff
            fun _ _ ↦ Iff.rfl) P.P_mem
    obtain ⟨r, hr, hrq, hav⟩ := b3_exists_cond_avoiding_of_generic P hG hq hE fun s hs hsG ↦ by
      obtain ⟨hsP, b, hb, hbx, q', hq', hbq, hle⟩ := ZFSet.mem_sep.mp hs
      exact hxn b ((hDY b hb).mpr ⟨q', hG.upward hsG hq' hle, hbq⟩) hbx
    have hrP := hG.subset hr
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hrP, hYs hy⟩, r, hrP, y, hYs hy, rfl, hcy,
      ⟨q, hG.subset hq, hyq, hrq⟩, x, hx, hcx, n, hn, fun b hb hbx q' hq' hbq ↦ ?_⟩
    rintro ⟨s, hs, hsr, hsq⟩
    exact hav s hs hsr (ZFSet.mem_sep.mpr ⟨hs, b, hb, hbx, q', hq', hbq, hsq⟩)
  obtain ⟨S, hS, hSf, hSR⟩ := exists_selector_of_definable h1 (prod_mem P.P_mem h1) hR hex
  -- the two coordinates
  have hSp {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : ZFSet.pair c (apply S c) ∈ S :=
    pair_apply_mem (isFunction_of_isFunc hSf) ((dom_eq_of_isFunc hSf).symm ▸ hc)
  obtain ⟨ρ, hρ, hρf, hρS⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun c r ↦ ∃ y ∈ aleph1In M.carrier, ∃ t ∈ ran S, t = ZFSet.pair r y ∧ ZFSet.pair c t ∈ S)
    h1 P.P_mem (((PureDelta0.bex.{u} 2 (PureDelta0.bex_ran 4 ((PureDelta0.isPair 3 1 0).and
      (PureDelta0.pair_mem 2 0 5)))).toDefinable2 (M := M.carrier) [aleph1In M.carrier, S] (by
        simp [h1, hS])).of_iff fun _ _ ↦ Iff.rfl) fun c hc ↦ by
      obtain ⟨r, hr, y, hy, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hSf hc)
      exact ⟨r, hr, y, hy, _, mem_ran.mpr ⟨_, hSp hc⟩, he, hSp hc⟩
  obtain ⟨υ, hυ, hυf, hυS⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun c y ↦ ∃ r ∈ P.P, ∃ t ∈ ran S, t = ZFSet.pair r y ∧ ZFSet.pair c t ∈ S)
    h1 h1 (((PureDelta0.bex.{u} 2 (PureDelta0.bex_ran 4 ((PureDelta0.isPair 1 3 0).and
      (PureDelta0.pair_mem 2 0 5)))).toDefinable2 (M := M.carrier) [P.P, S] (by
        simp [P.P_mem, hS])).of_iff fun _ _ ↦ Iff.rfl) fun c hc ↦ by
      obtain ⟨r, hr, y, hy, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hSf hc)
      exact ⟨y, hy, r, hr, _, mem_ran.mpr ⟨_, hSp hc⟩, he, hSp hc⟩
  have hval {c r y : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) (h : apply S c = ZFSet.pair r y) :
      apply ρ c = r ∧ apply υ c = y := by
    obtain ⟨y', -, t, -, rfl, h₁⟩ := hρS c hc
    obtain ⟨r', -, t', -, rfl, h₂⟩ := hυS c hc
    rw [apply_eq_of_mem (isFunction_of_isFunc hSf) h₁] at h
    have h' := (apply_eq_of_mem (isFunction_of_isFunc hSf) h₂).symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hSf) h₁)
    exact ⟨(ZFSet.pair_inj.mp h).1, ((ZFSet.pair_inj.mp h').2).trans (ZFSet.pair_inj.mp h).2⟩
  refine ⟨ρ, hρ, υ, hυ, hρf, hυf, fun c hc ↦ ?_⟩
  obtain ⟨r, -, y, -, he, hcy, -, x, hx, hcx, n, hn, hav⟩ := hSR c hc
  obtain ⟨h₁, h₂⟩ := hval hc he
  refine ⟨h₂ ▸ hcy, x, hx, hcx, n, hn, fun c' hc' hcomp hnb ↦ ?_⟩
  obtain ⟨r', -, y', hy', he', -, ⟨q, hq, hyq, hrq⟩, -⟩ := hSR c' hc'
  obtain ⟨h₁', h₂'⟩ := hval hc' he'
  rw [h₂'] at hnb
  change P.Compat (apply ρ c) (apply ρ c') at hcomp
  rw [h₁, h₁'] at hcomp
  obtain ⟨s, hs, hsr, hsr'⟩ := hcomp
  exact hav y' hy' hnb q hq hyq ⟨s, hs, hsr, P.le_trans hsr' hrq⟩

/-- **Posets with property K preserve dense systems of neighbourhoods.** -/
theorem IsDenseSystemIn.extend_of_propertyK {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hP : HasCCC M.carrier P) (hK : HasPropertyKIn M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : IsDenseSystemIn (M.extend P hG).carrier T := by
  refine h.mono (subset_genericExtension _ hG.one_mem) (ccc_aleph1In_eq M P hP hG) ?_
  by_contra hd
  obtain ⟨ρ, hρ, υ, hυ, hρf, hb⟩ := exists_isBad M P hP hG hT hd
  obtain ⟨A, hA, hAs, hAc, hAC⟩ := hK ρ hρ hρf
  exact hb.false h.2.2.2 hυ hA hAs hAc hAC

/-- Posets with property K preserve the existence of a dense system. -/
theorem ExistsDenseSystemIn.extend_of_propertyK (h : ExistsDenseSystemIn M.carrier)
    (hP : HasCCC M.carrier P) (hK : HasPropertyKIn M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : ExistsDenseSystemIn (M.extend P hG).carrier :=
  have ⟨T, hT, h⟩ := h
  ⟨T, subset_genericExtension _ hG.one_mem hT, h.extend_of_propertyK M P hT hP hK hG⟩

end Name

end TopologyByExample.Forcing.SubOstaszewski
