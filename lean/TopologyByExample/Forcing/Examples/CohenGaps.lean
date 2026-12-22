/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AxiomConsistency
import Mathlib.Tactic.TypeStar

/-!
# Gaps in a Cohen real

A pairing injection splits the bits into columns. Their first ones give
a function on the natural numbers with arbitrarily large possible values
in any untouched column.

This file was written by Gemini (Google's AI model) and reorganised by
Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: extending a Cohen condition `r` on `m + 2` fresh pairs at coordinate `ξ₀` with `0`s
at `0..m` and `1` at `m + 1`. -/
theorem rnd_cohen_extend_gap {κ ξ₀ r : ZFSet.{u}} {π : ZFSet.{u}}
    (hκM : κ ∈ M) (hξ₀ : ξ₀ ∈ κ)
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    (hrP : r ∈ (cohenPoset M κ hκM).P) {n : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u})
    (hFresh : ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair ξ₀ (apply π (ZFSet.pair n k)) ∉ dom r)
    (m : ℕ) :
    ∃ q ∈ (cohenPoset M κ hκM).P, (cohenPoset M κ hκM).Le q r ∧
      (∀ k : ℕ, k ≤ m →
        ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} k)))) (zfNat.{u} 0) ∈ q) ∧
      ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} (m + 1)))))
        (zfNat.{u} 1) ∈ q := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hξ₀M := hTrans hκM hξ₀
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have hStep : ∀ (p : ZFSet.{u}) (hpP : p ∈ (cohenPoset M κ hκM).P) (u b : ZFSet.{u}),
      u ∈ ZFSet.prod κ ZFSet.omega.{u} → b ∈ zfNat.{u} 2 → u ∉ dom p →
      insert (ZFSet.pair u b) p ∈ (cohenPoset M κ hκM).P ∧
      (cohenPoset M κ hκM).Le (insert (ZFSet.pair u b) p) p := by
    intro p hpP u b hu hb huNot
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
    have huM := hTrans (TransitiveModel.prod_mem hκM hW) hu
    have hbM := hTrans (hTrans hW (zfNat_mem_omega 2)) hb
    have hInsM := TransitiveModel.insert_mem (TransitiveModel.pair_mem huM hbM) hpM
    have hDomEq : dom (insert (ZFSet.pair u b) p) = insert u (dom p) := by
      ext x; simp only [mem_dom, ZFSet.mem_insert_iff]; constructor
      · rintro ⟨y, hxy | hxy⟩
        · exact Or.inl (ZFSet.pair_inj.mp hxy).1
        · exact Or.inr ⟨y, hxy⟩
      · rintro (rfl | ⟨y, hxy⟩)
        · exact ⟨b, Or.inl rfl⟩
        · exact ⟨y, Or.inr hxy⟩
    have hInsP : insert (ZFSet.pair u b) p ∈ (cohenPoset M κ hκM).P :=
      (mem_cohenPoset_P hκM).mpr ⟨hInsM,
        fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
          (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨hu, hb⟩) (fun h => hpSub h),
        ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨u, b, h⟩) (hpFn.1 z),
         fun x y₁ y₂ h1 h2 => by
          rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm
          · exact (huNot (mem_dom.mpr ⟨y₂, (ZFSet.pair_inj.mp h1).1 ▸ h2⟩)).elim
          · exact (huNot (mem_dom.mpr ⟨y₁, (ZFSet.pair_inj.mp h2).1 ▸ h1⟩)).elim
          · exact hpFn.2 x y₁ y₂ h1 h2⟩,
        hDomEq ▸ isFiniteIn_insert huM (dom_mem hpM) hpFin⟩
    exact ⟨hInsP, (cohenPoset_le_iff hκM).mpr ⟨hInsP, hpP, fun _ h => ZFSet.mem_insert_of_mem _ h⟩⟩
  -- Inductively add `0`s for `k = 0, ..., m`.
  have hZeros : ∀ j : ℕ, ∃ p ∈ (cohenPoset M κ hκM).P, (cohenPoset M κ hκM).Le p r ∧
      (∀ k : ℕ, k < j →
        ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} k)))) (zfNat.{u} 0) ∈ p) ∧
      ∀ k : ℕ, j ≤ k → ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} k))) ∉ dom p := by
    intro j; induction j with
    | zero =>
      exact ⟨r, hrP, (cohenPoset M κ hκM).le_refl r hrP, fun _ h => by omega,
        fun k _ => hFresh (zfNat k) (zfNat_mem_omega k)⟩
    | succ j ih =>
      obtain ⟨p, hpP, hpr, hpZ, hpF⟩ := ih
      let u := ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} j)))
      have hu : u ∈ ZFSet.prod κ ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨hξ₀, apply_mem_codomain hπInj.1
          (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega j⟩)⟩
      obtain ⟨hp'P, hp'p⟩ := hStep p hpP u (zfNat 0) hu h02 (hpF j le_rfl)
      refine ⟨insert (ZFSet.pair u (zfNat.{u} 0)) p, hp'P,
        (cohenPoset M κ hκM).le_trans hp'p hpr, fun k hk => ?_, fun k hk hDom => ?_⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
        · exact ZFSet.mem_insert_of_mem _ (hpZ k hlt)
        · exact ZFSet.mem_insert _ _
      · obtain ⟨b, hkb⟩ := mem_dom.mp hDom
        rcases ZFSet.mem_insert_iff.mp hkb with hpq | hInP
        · have hπEq := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hpq).1).2
          have hPairEq := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega k⟩)
            (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega j⟩) hπEq
          have := zfNat_injective (ZFSet.pair_inj.mp hPairEq).2; omega
        · exact hpF k (by omega) (mem_dom.mpr ⟨b, hInP⟩)
  obtain ⟨p, hpP, hpr, hpZ, hpF⟩ := hZeros (m + 1)
  let u₁ := ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} (m + 1))))
  have hu₁ : u₁ ∈ ZFSet.prod κ ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨hξ₀, apply_mem_codomain hπInj.1
      (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega (m + 1)⟩)⟩
  obtain ⟨hqP, hqp⟩ := hStep p hpP u₁ (zfNat 1) hu₁ h12 (hpF (m + 1) le_rfl)
  exact ⟨insert (ZFSet.pair u₁ (zfNat.{u} 1)) p, hqP, (cohenPoset M κ hκM).le_trans hqp hpr,
    fun k hk => ZFSet.mem_insert_of_mem _ (hpZ k (by omega)), ZFSet.mem_insert _ _⟩

/-- Helper: `PureDelta0` witness for `ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ d`. -/
theorem rnd_pureDelta0_pairPairMem (a b c d : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ d) :=
  (PureDelta0.bex_pair_mem d ((PureDelta0.isPair (a + 2) (b + 2) 1).and
    (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
      ⟨fun ⟨u, w, huw, hu, hw⟩ => by
        simp only [envCons_zero, envCons_succ] at hu hw; rw [hu, hw] at huw; exact huw,
       fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩

/-- Helper: builds the generic gap-length function `g ∈ omegaFunsIn MG` from the `ξ₀`-th Cohen
real via a pairing injection `π : ω × ω ↪ ω`. -/
theorem rnd_cohen_generic_gap_fun (M : CTM.{u}) {κ ξ₀ π : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hξ₀κ : ξ₀ ∈ κ) (hπM : π ∈ M.carrier)
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    let poset := cohenPoset M.carrier κ hκM
    let MG := (M.extend poset hG).carrier
    let F := ZFSet.sUnion (genericSet poset G)
    IsFunction F ∧
    ∃ g ∈ omegaFunsIn MG, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k))) (zfNat.{u} 1) ∈ F →
      (∀ k' ∈ k, ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k'))) (zfNat.{u} 1) ∉ F) →
      apply g n = k := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact ((mem_cohenPoset_P (M := M.carrier) hκM).mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := ((cohenPoset_le_iff (M := M.carrier) hκM).mp hr1).2.2
      have hrsub2 := ((cohenPoset_le_iff (M := M.carrier) hκM).mp hr2).2.2
      have hrFn := ((mem_cohenPoset_P (M := M.carrier) hκM).mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  have hHitOne : ∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k))) (zfNat.{u} 1) ∈ F := by
    intro n hnW
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
    have hξ₀M := TransitiveModel.trans hκM hξ₀κ
    have hnM := TransitiveModel.trans hW hnW
    let Dn := ZFSet.sep (fun q => ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair n k) j ∈ π ∧ ZFSet.pair (ZFSet.pair ξ₀ j) (zfNat.{u} 1) ∈ q) poset.P
    have hDnM : Dn ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ k ∈ ρ 1, ∃ j ∈ ρ 1,
            ZFSet.pair (ZFSet.pair (ρ 2) k) j ∈ ρ 3 ∧
            ZFSet.pair (ZFSet.pair (ρ 4) j) (ρ 5) ∈ ρ 0) :=
        PureDelta0.bex 1 (PureDelta0.bex 2
          ((rnd_pureDelta0_pairPairMem 4 1 0 5).and (rnd_pureDelta0_pairPairMem 6 0 7 2)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega, n, π, ξ₀, zfNat.{u} 1]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    have hDnDense : poset.IsDense Dn := by
      intro p hpP
      have hExK : ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair ξ₀ (apply π (ZFSet.pair n k)) ∉ dom p := by
        obtain ⟨_, _, _, m, eD, _, heI, heS⟩ := (mem_cohenPoset_P (M := M.carrier) hκM).mp hpP
        by_contra hAll; push Not at hAll
        have hMap : ∀ i : Fin (m + 1), ∃ j : Fin m,
            ZFSet.pair (zfNat.{u} j.val)
              (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (zfNat.{u} i.val)))) ∈ eD := by
          intro i
          obtain ⟨jW, hjW, hje⟩ := heS.2 _ (hAll (zfNat i.val) (zfNat_mem_omega i.val))
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hjW)
          exact ⟨⟨j, zfNat_mem_iff.mp hjW⟩, hje⟩
        let φ : Fin (m + 1) → Fin m := fun i => Classical.choose (hMap i)
        have hφInj : Function.Injective φ := fun i₁ i₂ heq => by
          have h1 := Classical.choose_spec (hMap i₁)
          have h2 := Classical.choose_spec (hMap i₂)
          change ZFSet.pair (zfNat (φ i₁).val) _ ∈ eD at h1
          change ZFSet.pair (zfNat (φ i₂).val) _ ∈ eD at h2
          rw [heq] at h1
          have hPairEq := (isFunction_of_isFunc heI.1).2 _ _ _ h1 h2
          have hπEq := (ZFSet.pair_inj.mp hPairEq).2
          have hNEq := hπInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega i₁.val⟩)
            (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega i₂.val⟩) hπEq
          exact Fin.ext (zfNat_injective (ZFSet.pair_inj.mp hNEq).2)
        have := Fintype.card_le_of_injective φ hφInj
        simp only [Fintype.card_fin] at this; omega
      obtain ⟨k, hkW, hkFresh⟩ := hExK
      let j := apply π (ZFSet.pair n k)
      have hjW : j ∈ ZFSet.omega :=
        apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
      have hPairπ := pair_apply_mem (isFunction_of_isFunc hπInj.1)
        ((dom_eq_of_isFunc hπInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
      let u := ZFSet.pair ξ₀ j
      have hu : u ∈ ZFSet.prod κ ZFSet.omega.{u} := ZFSet.pair_mem_prod.mpr ⟨hξ₀κ, hjW⟩
      obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P (M := M.carrier) hκM).mp hpP
      have huM := TransitiveModel.pair_mem hξ₀M (TransitiveModel.trans hW hjW)
      have hInsM := TransitiveModel.insert_mem (TransitiveModel.pair_mem huM h1M) hpM
      have hDomEq : dom (insert (ZFSet.pair u (zfNat.{u} 1)) p) = insert u (dom p) := by
        ext x; simp only [mem_dom, ZFSet.mem_insert_iff]; constructor
        · rintro ⟨y, hxy | hxy⟩
          · exact Or.inl (ZFSet.pair_inj.mp hxy).1
          · exact Or.inr ⟨y, hxy⟩
        · rintro (rfl | ⟨y, hxy⟩)
          · exact ⟨zfNat 1, Or.inl rfl⟩
          · exact ⟨y, Or.inr hxy⟩
      have hInsP : insert (ZFSet.pair u (zfNat.{u} 1)) p ∈ poset.P :=
        (mem_cohenPoset_P hκM).mpr ⟨hInsM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨hu, zfNat_mem_iff.mpr (by omega)⟩)
            (fun h => hpSub h),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨u, zfNat 1, h⟩) (hpFn.1 z),
           fun x y₁ y₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
            · exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm
            · have hxEq : x = u := (ZFSet.pair_inj.mp h1).1
              subst hxEq; exact (hkFresh (mem_dom.mpr ⟨y₂, h2⟩)).elim
            · have hxEq : x = u := (ZFSet.pair_inj.mp h2).1
              subst hxEq; exact (hkFresh (mem_dom.mpr ⟨y₁, h1⟩)).elim
            · exact hpFn.2 x y₁ y₂ h1 h2⟩,
          hDomEq ▸ isFiniteIn_insert huM (dom_mem hpM) hpFin⟩
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hInsP, k, hkW, j, hjW, hPairπ, ZFSet.mem_insert _ _⟩,
        (cohenPoset_le_iff hκM).mpr ⟨hInsP, hpP, fun _ h => ZFSet.mem_insert_of_mem _ h⟩⟩
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense Dn hDnM hDnDense
    obtain ⟨_, k, hkW, j, _, hπj, h1q⟩ := ZFSet.mem_sep.mp hqD
    have hjEq : apply π (ZFSet.pair n k) = j := apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπj
    exact ⟨k, hkW, hjEq ▸ ZFSet.mem_sUnion.mpr ⟨q, (mem_genericSet hG.subset).mpr hqG, h1q⟩⟩
  refine ⟨hFFn, ?_⟩
  have : TransitiveModel MG := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h1MG : zfNat.{u} 1 ∈ MG := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hξ₀MG : ξ₀ ∈ MG :=
    TransitiveModel.trans (subset_genericExtension poset hG.one_mem hκM) hξ₀κ
  have hπMG : π ∈ MG := subset_genericExtension poset hG.one_mem hπM
  let g := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      pr = ZFSet.pair n k ∧
      (∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k) j ∈ π ∧
        ZFSet.pair (ZFSet.pair ξ₀ j) (zfNat.{u} 1) ∈ F) ∧
      ∀ k' ∈ k, ∀ j' ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k') j' ∈ π →
        ZFSet.pair (ZFSet.pair ξ₀ j') (zfNat.{u} 1) ∉ F)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hgMG : g ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ k ∈ ρ 1, ρ 0 = ZFSet.pair n k ∧
          (∃ j ∈ ρ 1, ZFSet.pair (ZFSet.pair n k) j ∈ ρ 2 ∧
            ZFSet.pair (ZFSet.pair (ρ 3) j) (ρ 4) ∈ ρ 5) ∧
          ∀ k' ∈ k, ∀ j' ∈ ρ 1, ZFSet.pair (ZFSet.pair n k') j' ∈ ρ 2 →
            ZFSet.pair (ZFSet.pair (ρ 3) j') (ρ 4) ∉ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 3
          ((rnd_pureDelta0_pairPairMem 2 1 0 5).and (rnd_pureDelta0_pairPairMem 6 0 7 8))).and
         (PureDelta0.ball 0 (PureDelta0.ball 4
          ((rnd_pureDelta0_pairPairMem 3 1 0 6).imp (rnd_pureDelta0_pairPairMem 7 0 8 9).not))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega, π, ξ₀, zfNat.{u} 1, F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hW)
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    obtain ⟨k₀, hk₀W, hk₀F⟩ := hHitOne n hnW
    let Q : Set Ordinal.{u} := { rk | ∃ k ∈ ZFSet.omega.{u}, rk = k.rank ∧
      ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k))) (zfNat.{u} 1) ∈ F }
    obtain ⟨k, hkW, hkrk, hkF⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q ⟨k₀.rank, k₀, hk₀W, rfl, hk₀F⟩
    have hMin : ∀ k' ∈ k, ∀ j' ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k') j' ∈ π →
        ZFSet.pair (ZFSet.pair ξ₀ j') (zfNat.{u} 1) ∉ F := fun k' hk' j' _ hπj' hj'F => by
      have hEq : apply π (ZFSet.pair n k') = j' :=
        apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπj'
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
        ⟨k', isOrdinal_omega.isTransitive _ hkW hk', rfl, hEq.symm ▸ hj'F⟩
        (hkrk ▸ ZFSet.rank_lt_of_mem hk')
    have hjW : apply π (ZFSet.pair n k) ∈ ZFSet.omega :=
      apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
    have hπk := pair_apply_mem (isFunction_of_isFunc hπInj.1)
      ((dom_eq_of_isFunc hπInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
    refine ⟨k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩, n, hnW, k, hkW, rfl,
      ⟨apply π (ZFSet.pair n k), hjW, hπk, hkF⟩, hMin⟩, fun k' hk' => ?_⟩
    obtain ⟨_, _, _, _, hk'W, hp, ⟨j', hj'W, hπj', hj'F⟩, hMin'⟩ := ZFSet.mem_sep.mp hk'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk'W)
        (isOrdinal_omega.mem hkW) with hlt | heq | hgt
    · exact (hMin k' hlt j' hj'W hπj' hj'F).elim
    · exact heq
    · exact (hMin' k hgt (apply π (ZFSet.pair n k)) hjW hπk hkF).elim
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hgMG, hgFunc⟩, fun n hnW k hkW hkF hMin => ?_⟩
  have hjW : apply π (ZFSet.pair n k) ∈ ZFSet.omega :=
    apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
  have hπk := pair_apply_mem (isFunction_of_isFunc hπInj.1)
    ((dom_eq_of_isFunc hπInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
  exact apply_eq_of_mem (isFunction_of_isFunc hgFunc) (ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩, n, hnW, k, hkW, rfl,
      ⟨apply π (ZFSet.pair n k), hjW, hπk, hkF⟩, fun k' hk' j' _ hπj' hj'F =>
        hMin k' hk' ((apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπj').symm ▸ hj'F)⟩)

end TopologyByExample.Forcing
