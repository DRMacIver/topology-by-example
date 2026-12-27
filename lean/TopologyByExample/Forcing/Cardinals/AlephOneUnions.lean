/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Unions of sets of size `ℵ₁`

A union of at most `ℵ₁` sets of size at most `ℵ₁` has size at most `ℵ₁`, and subsets of `ω₂` of size
at most `ℵ₁` are bounded.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Union of two sets of size `≤ ℵ₁^M` has size `≤ ℵ₁^M`. -/
theorem hasInjectionIn_union_aleph1 {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (h1 : HasInjectionIn M a (aleph1In M)) (h2 : HasInjectionIn M b (aleph1In M)) :
    HasInjectionIn M (a ∪ b) (aleph1In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨f₁, hf₁M, hf₁Inj⟩ := h1
  obtain ⟨f₂, hf₂M, hf₂Inj⟩ := h2
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have h11 : ({∅} : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 1)
  let g := ZFSet.sep (fun pr => ∃ x ∈ a ∪ b,
      ∃ q ∈ ZFSet.prod (aleph1In M) (aleph1In M), pr = ZFSet.pair x q ∧
      ((x ∈ a ∧ ∃ ξ ∈ aleph1In M, ZFSet.pair x ξ ∈ f₁ ∧ q = ZFSet.pair ∅ ξ) ∨
       (x ∉ a ∧ ∃ ξ ∈ aleph1In M, ZFSet.pair x ξ ∈ f₂ ∧ q = ZFSet.pair {∅} ξ)))
    (ZFSet.prod (a ∪ b) (ZFSet.prod (aleph1In M) (aleph1In M)))
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair x q ∧
          ((x ∈ ρ 3 ∧ ∃ ξ ∈ ρ 4, ZFSet.pair x ξ ∈ ρ 5 ∧ q = ZFSet.pair (ρ 7) ξ) ∨
           (x ∉ ρ 3 ∧ ∃ ξ ∈ ρ 4, ZFSet.pair x ξ ∈ ρ 6 ∧ q = ZFSet.pair (ρ 8) ξ))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.mem 1 5).and (PureDelta0.bex 6
          ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 10 0 1)))).or
         ((PureDelta0.mem 1 5).not.and (PureDelta0.bex 6
          ((PureDelta0.pair_mem 2 0 9).and (PureDelta0.isPair 11 0 1)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [a ∪ b, ZFSet.prod (aleph1In M) (aleph1In M), a, aleph1In M, f₁, f₂, ∅, {∅}]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.union_mem ha hb
        · exact TransitiveModel.prod_mem hω1M hω1M
        · exact ha
        · exact hω1M
        · exact hf₁M
        · exact hf₂M
        · exact TransitiveModel.empty_mem M
        · exact TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.union_mem ha hb)
        (TransitiveModel.prod_mem hω1M hω1M))
  refine hasInjectionIn_trans (TransitiveModel.union_mem ha hb)
    (TransitiveModel.prod_mem hω1M hω1M) hω1M ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩,
      fun x₁ _ x₂ _ q _ h1 h2 => ?_⟩
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  · by_cases hxa : x ∈ a
    · obtain ⟨ξ, hxξ, _⟩ := hf₁Inj.1.2 x hxa
      have hξ1 := (ZFSet.pair_mem_prod.mp (hf₁Inj.1.1 hxξ)).2
      have hqP := ZFSet.pair_mem_prod.mpr ⟨h01, hξ1⟩
      refine ⟨ZFSet.pair ∅ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
        x, hx, _, hqP, rfl, Or.inl ⟨hxa, ξ, hξ1, hxξ, rfl⟩⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, ⟨_, ξ', _, hxξ', rfl⟩ | ⟨hNot, _⟩⟩ := ZFSet.mem_sep.mp hq'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        rw [(isFunction_of_isFunc hf₁Inj.1).2 x ξ' ξ hxξ' hxξ]
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNot hxa).elim
    · have hxb : x ∈ b := (ZFSet.mem_union.mp hx).elim (fun h => (hxa h).elim) id
      obtain ⟨ξ, hxξ, _⟩ := hf₂Inj.1.2 x hxb
      have hξ1 := (ZFSet.pair_mem_prod.mp (hf₂Inj.1.1 hxξ)).2
      have hqP := ZFSet.pair_mem_prod.mpr ⟨h11, hξ1⟩
      refine ⟨ZFSet.pair {∅} ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
        x, hx, _, hqP, rfl, Or.inr ⟨hxa, ξ, hξ1, hxξ, rfl⟩⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, ⟨ha', _⟩ | ⟨_, ξ', _, hxξ', rfl⟩⟩ := ZFSet.mem_sep.mp hq'
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hxa ha').elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        rw [(isFunction_of_isFunc hf₂Inj.1).2 x ξ' ξ hxξ' hxξ]
  · obtain ⟨_, _, _, _, _, hpq1, ⟨hx₁a, ξ₁, hξ₁, hx₁ξ₁, hq1⟩ | ⟨hx₁N, ξ₁, hξ₁, hx₁ξ₁, hq1⟩⟩ :=
      ZFSet.mem_sep.mp h1 <;>
      obtain ⟨_, _, _, _, _, hpq2, ⟨hx₂a, ξ₂, hξ₂, hx₂ξ₂, hq2⟩ | ⟨hx₂N, ξ₂, hξ₂, hx₂ξ₂, hq2⟩⟩ :=
      ZFSet.mem_sep.mp h2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      exact hf₁Inj.2 x₁ hx₁a x₂ hx₂a ξ₁ hξ₁ hx₁ξ₁ hx₂ξ₂
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      have h0eq := (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).1
      have hMem : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      rw [← h0eq] at hMem; exact (ZFSet.notMem_empty _ hMem).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      have h0eq := (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).1
      have hMem : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      rw [h0eq] at hMem; exact (ZFSet.notMem_empty _ hMem).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      have hx₁b : x₁ ∈ b := by
        rcases ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1 with h | h
        · exact (hx₁N h).elim
        · exact h
      have hx₂b : x₂ ∈ b := by
        rcases ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1 with h | h
        · exact (hx₂N h).elim
        · exact h
      exact hf₂Inj.2 x₁ hx₁b x₂ hx₂b ξ₁ hξ₁ hx₁ξ₁ hx₂ξ₂

/-- A union of `≤ ℵ₁^M`-many sets each of size `≤ ℵ₁^M` has size `≤ ℵ₁^M`. -/
theorem hasInjectionIn_sUnion_of_aleph1 {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSInj : HasInjectionIn M S (aleph1In M))
    (hMemInj : ∀ γ ∈ S, HasInjectionIn M γ (aleph1In M)) :
    HasInjectionIn M (ZFSet.sUnion S) (aleph1In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hU : ZFSet.sUnion S ∈ M := TransitiveModel.sUnion_mem hSM
  by_cases hEmpty : ZFSet.sUnion S = ∅
  · exact hEmpty ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  obtain ⟨x₀, hx₀U⟩ : ∃ x₀, x₀ ∈ ZFSet.sUnion S := by
    by_contra hNo; push Not at hNo
    exact hEmpty (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨γ₀, hγ₀S, _⟩ := ZFSet.mem_sUnion.mp hx₀U
  obtain ⟨eS, heSM, heSFunc, heSSurj⟩ := hasSurjectionIn_of_hasInjectionIn hSM hω1M hγ₀S hSInj
  let Funs := TransitiveModel.funsIn M (aleph1In M) (ZFSet.sUnion S)
  have hFunsM : Funs ∈ M := TransitiveModel.funsIn_mem hω1M hU
  obtain ⟨θ, hθM, hθOrd, eF, heFM, heFFunc, heFSurj⟩ := TransitiveModel.choice hFunsM
  have hExistsSurj : ∀ γ ∈ S, ∃ h ∈ Funs, ∀ x ∈ γ, ∃ η ∈ aleph1In M, ZFSet.pair η x ∈ h := by
    intro γ hγS
    by_cases hγ0 : γ = ∅
    · refine ⟨ZFSet.prod (aleph1In M) {x₀}, (TransitiveModel.mem_funsIn hω1M hU).mpr
        ⟨TransitiveModel.prod_mem hω1M
          (TransitiveModel.singleton_mem (TransitiveModel.trans hU hx₀U)),
         fun pr hpr => by
          obtain ⟨η, hη, y, hy, rfl⟩ := ZFSet.mem_prod.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hη, (ZFSet.mem_singleton.mp hy) ▸ hx₀U⟩,
         fun η hη => ⟨x₀, ZFSet.pair_mem_prod.mpr ⟨hη, ZFSet.mem_singleton.mpr rfl⟩,
          fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩,
        fun x hx => (ZFSet.notMem_empty x (hγ0 ▸ hx)).elim⟩
    · obtain ⟨y₀, hy₀γ⟩ : ∃ y₀, y₀ ∈ γ := by
        by_contra hNo; push Not at hNo
        exact hγ0 (ZFSet.ext fun x =>
          ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
      obtain ⟨h, hhM, hhFunc, hhSurj⟩ :=
        hasSurjectionIn_of_hasInjectionIn (TransitiveModel.trans hSM hγS) hω1M hy₀γ (hMemInj γ hγS)
      refine ⟨h, (TransitiveModel.mem_funsIn hω1M hU).mpr ⟨hhM, fun pr hpr => by
        obtain ⟨η, hη, x, hxγ, rfl⟩ := ZFSet.mem_prod.mp (hhFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hη, ZFSet.mem_sUnion.mpr ⟨γ, hγS, hxγ⟩⟩, hhFunc.2⟩, hhSurj⟩
  let sur := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ x ∈ ZFSet.sUnion S,
      pr = ZFSet.pair (ZFSet.pair ξ η) x ∧
      ∃ γ ∈ S, ZFSet.pair ξ γ ∈ eS ∧
      ∃ ζ ∈ θ, ∃ h ∈ Funs, ZFSet.pair ζ h ∈ eF ∧
        (∀ y ∈ γ, ∃ η' ∈ aleph1In M, ZFSet.pair η' y ∈ h) ∧
        (∀ ζ' ∈ ζ, ∀ h' ∈ Funs, ZFSet.pair ζ' h' ∈ eF →
          ¬ ∀ y ∈ γ, ∃ η' ∈ aleph1In M, ZFSet.pair η' y ∈ h') ∧
        ZFSet.pair η x ∈ h)
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) (ZFSet.sUnion S))
  have hSurM : sur ∈ M := by
    have hPairPair (a b c d : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ d = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair d ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [huv, hu, hv],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hSurjPred (γIdx hIdx ω1Idx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ y ∈ ρ γIdx, ∃ η' ∈ ρ ω1Idx, ZFSet.pair η' y ∈ ρ hIdx) :=
      PureDelta0.ball γIdx (PureDelta0.bex (ω1Idx + 1) (PureDelta0.pair_mem 0 1 (hIdx + 2)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair (ZFSet.pair ξ η) x ∧
          ∃ γ ∈ ρ 3, ZFSet.pair ξ γ ∈ ρ 4 ∧
          ∃ ζ ∈ ρ 5, ∃ h ∈ ρ 6, ZFSet.pair ζ h ∈ ρ 7 ∧
            (∀ y ∈ γ, ∃ η' ∈ ρ 1, ZFSet.pair η' y ∈ h) ∧
            (∀ ζ' ∈ ζ, ∀ h' ∈ ρ 6, ZFSet.pair ζ' h' ∈ ρ 7 →
              ¬ ∀ y ∈ γ, ∃ η' ∈ ρ 1, ZFSet.pair η' y ∈ h') ∧
            ZFSet.pair η x ∈ h) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 ((hPairPair 2 1 0 3).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 8).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.pair_mem 1 0 13).and
            ((hSurjPred 2 0 7).and
             ((PureDelta0.ball 1 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 15).imp
               (hSurjPred 4 0 9).not))).and (PureDelta0.pair_mem 4 3 0)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.sUnion S, S, eS, θ, Funs, eF]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M) hU)
  have hSur : HasSurjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (ZFSet.sUnion S) := by
    refine ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun x hx => ?_⟩
    · obtain ⟨ξ, hξ1, η, hη1, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨γ, hξγ, _⟩ := heSFunc.2 ξ hξ1
      have hγS : γ ∈ S := (ZFSet.pair_mem_prod.mp (heSFunc.1 hξγ)).2
      let Q : Set Ordinal.{u} := { o | ∃ ζ ∈ θ, o = ζ.rank ∧ ∃ h ∈ Funs, ZFSet.pair ζ h ∈ eF ∧
        ∀ y ∈ γ, ∃ η' ∈ aleph1In M, ZFSet.pair η' y ∈ h }
      have hQne : Q.Nonempty := by
        obtain ⟨h, hhF, hhS⟩ := hExistsSurj γ hγS
        obtain ⟨ζ, hζθ, hζh⟩ := heFSurj h hhF
        exact ⟨ζ.rank, ζ, hζθ, rfl, h, hhF, hζh, hhS⟩
      obtain ⟨ζ₀, hζ₀θ, hζ₀r, h₀, hh₀F, hζ₀h₀, hh₀Surj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q hQne
      have hMin : ∀ ζ' ∈ ζ₀, ∀ h' ∈ Funs, ZFSet.pair ζ' h' ∈ eF →
          ¬ ∀ y ∈ γ, ∃ η' ∈ aleph1In M, ZFSet.pair η' y ∈ h' := fun ζ' hζ' h' hh' hζ'h' hS' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
          (show ζ'.rank ∈ Q from ⟨ζ', hθOrd.isTransitive _ hζ₀θ hζ', rfl, h', hh', hζ'h', hS'⟩)
          (hζ₀r ▸ ZFSet.rank_lt_of_mem hζ')
      have hh₀Func := ((TransitiveModel.mem_funsIn hω1M hU).mp hh₀F).2
      obtain ⟨x, hηx, _⟩ := hh₀Func.2 η hη1
      have hxU : x ∈ ZFSet.sUnion S := (ZFSet.pair_mem_prod.mp (hh₀Func.1 hηx)).2
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hxU⟩,
        ξ, hξ1, η, hη1, x, hxU, rfl, γ, hγS, hξγ, ζ₀, hζ₀θ, h₀, hh₀F, hζ₀h₀,
        hh₀Surj, hMin, hηx⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, _, _, _, hpr, γ', _, hξγ', ζ', hζ'θ, h', hh'F, hζ'h', hh'S, hMin',
        hηx'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨hpr1, rfl⟩ := ZFSet.pair_inj.mp hpr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr1
      have hγEq : γ' = γ := (isFunction_of_isFunc heSFunc).2 ξ γ' γ hξγ' hξγ; subst hγEq
      have hζEq : ζ' = ζ₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hζ'θ) (hθOrd.mem hζ₀θ) with
          hlt | heq | hgt
        · exact (hMin ζ' hlt h' hh'F hζ'h' hh'S).elim
        · exact heq
        · exact (hMin' ζ₀ hgt h₀ hh₀F hζ₀h₀ hh₀Surj).elim
      subst hζEq
      have hhEq : h' = h₀ := (isFunction_of_isFunc heFFunc).2 ζ' h' h₀ hζ'h' hζ₀h₀; subst hhEq
      exact (isFunction_of_isFunc hh₀Func).2 η x' x hηx' hηx
    · obtain ⟨γ, hγS, hxγ⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨ξ, hξ1, hξγ⟩ := heSSurj γ hγS
      let Q : Set Ordinal.{u} := { o | ∃ ζ ∈ θ, o = ζ.rank ∧ ∃ h ∈ Funs, ZFSet.pair ζ h ∈ eF ∧
        ∀ y ∈ γ, ∃ η' ∈ aleph1In M, ZFSet.pair η' y ∈ h }
      have hQne : Q.Nonempty := by
        obtain ⟨h, hhF, hhS⟩ := hExistsSurj γ hγS
        obtain ⟨ζ, hζθ, hζh⟩ := heFSurj h hhF
        exact ⟨ζ.rank, ζ, hζθ, rfl, h, hhF, hζh, hhS⟩
      obtain ⟨ζ₀, hζ₀θ, hζ₀r, h₀, hh₀F, hζ₀h₀, hh₀Surj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q hQne
      have hMin : ∀ ζ' ∈ ζ₀, ∀ h' ∈ Funs, ZFSet.pair ζ' h' ∈ eF →
          ¬ ∀ y ∈ γ, ∃ η' ∈ aleph1In M, ZFSet.pair η' y ∈ h' := fun ζ' hζ' h' hh' hζ'h' hS' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
          (show ζ'.rank ∈ Q from ⟨ζ', hθOrd.isTransitive _ hζ₀θ hζ', rfl, h', hh', hζ'h', hS'⟩)
          (hζ₀r ▸ ZFSet.rank_lt_of_mem hζ')
      obtain ⟨η, hη1, hηx⟩ := hh₀Surj x hxγ
      exact ⟨ZFSet.pair ξ η, ZFSet.pair_mem_prod.mpr ⟨hξ1, hη1⟩,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hη1⟩, hx⟩,
          ξ, hξ1, η, hη1, x, hx, rfl, γ, hγS, hξγ, ζ₀, hζ₀θ, h₀, hh₀F, hζ₀h₀,
          hh₀Surj, hMin, hηx⟩⟩
  exact hasInjectionIn_trans hU (TransitiveModel.prod_mem hω1M hω1M) hω1M
    (hasInjectionIn_of_hasSurjectionIn hU (TransitiveModel.prod_mem hω1M hω1M) hSur)
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))

/-- Regularity of `ω₂^M`: every subset `S ⊆ ω₂^M` in `M` of size `≤ ℵ₁^M` is bounded below
`ω₂^M`. -/
theorem exists_bound_of_hasInjectionIn_aleph1_aleph2 {S : ZFSet.{u}}
    (hSM : S ∈ M) (hSSub : S ⊆ aleph2In M) (hSInj : HasInjectionIn M S (aleph1In M)) :
    ∃ β ∈ aleph2In M, S ⊆ β := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hSU : ZFSet.sUnion S ∈ M := TransitiveModel.sUnion_mem hSM
  have hUInj : HasInjectionIn M (ZFSet.sUnion S) (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 hSM hSInj fun γ hγS =>
      hasInjectionIn_of_mem_cardSuccIn hω1M (hSSub hγS)
  have hUnionInj : HasInjectionIn M (S ∪ ZFSet.sUnion S) (aleph1In M) :=
    hasInjectionIn_union_aleph1 hSM hSU hSInj hUInj
  have hEx : ∃ β ∈ aleph2In M, β ∉ S ∪ ZFSet.sUnion S := by
    by_contra hAll; push Not at hAll
    exact not_hasInjectionIn_aleph2In_aleph1In (M := M)
      (hasInjectionIn_trans hω2M (TransitiveModel.union_mem hSM hSU) hω1M
        (hasInjectionIn_of_subset hω2M hAll) hUnionInj)
  obtain ⟨β, hβ2, hβNot⟩ := hEx
  refine ⟨β, hβ2, fun γ hγS => ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (hω2Ord.mem (hSSub hγS)) (hω2Ord.mem hβ2) with
    hlt | rfl | hgt
  · exact hlt
  · exact (hβNot (ZFSet.mem_union.mpr (Or.inl hγS))).elim
  · exact (hβNot (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨γ, hγS, hgt⟩)))).elim

/-- If `a` does not inject into `b` in `M`, then `cardSuccIn M b` injects into `a` in `M`. -/
theorem hasInjectionIn_cardSuccIn_of_not_hasInjectionIn {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hno : ¬ HasInjectionIn M a b) :
    HasInjectionIn M (cardSuccIn M b) a := by
  obtain ⟨γ, hγM, hγOrd, hBij⟩ := exists_hasBijectionIn_ordinal (M := M) ha
  have hγNot : ¬ HasInjectionIn M γ b := fun hinj =>
    hno (hasInjectionIn_trans ha hγM hb
      (let ⟨f, hfM, hfI, _⟩ := hasBijectionIn_symm hγM ha hBij; ⟨f, hfM, hfI⟩) hinj)
  have hSub : cardSuccIn M b ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγOrd (isOrdinal_cardSuccIn hb) with hlt | heq | hgt
    · exact (hγNot (hasInjectionIn_of_mem_cardSuccIn hb hlt)).elim
    · rw [heq]
    · exact hγOrd.isTransitive _ hgt
  obtain ⟨g, hgM, hgI, _⟩ := hBij
  exact hasInjectionIn_trans (cardSuccIn_mem hb) hγM ha
    (hasInjectionIn_of_subset (cardSuccIn_mem hb) hSub) ⟨g, hgM, hgI⟩

/-- Every uncountable set `a ∈ M` receives an injection from `ω₁^M` inside `M`. -/
theorem hasInjectionIn_aleph1_of_not_isCountableIn {a : ZFSet.{u}} (ha : a ∈ M)
    (hUnc : ¬ IsCountableIn M a) : HasInjectionIn M (aleph1In M) a := by
  obtain ⟨θ, hθM, hθOrd, hBij⟩ := exists_hasBijectionIn_ordinal (M := M) ha
  have hSub : aleph1In M ⊆ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hθOrd with hlt | rfl | hgt
    · exact fun ξ hξ => hθOrd.isTransitive _ hlt hξ
    · exact fun _ h => h
    · obtain ⟨b, hbM, hbBij⟩ := hasBijectionIn_symm hθM ha hBij
      exact (hUnc (isCountableIn_of_hasInjectionIn ha hθM ⟨b, hbM, hbBij.1⟩
        (isCountableIn_of_mem_aleph1In hgt))).elim
  obtain ⟨f, hfM, hfBij⟩ := hBij
  exact hasInjectionIn_trans aleph1In_mem hθM ha
    (hasInjectionIn_of_subset aleph1In_mem hSub) ⟨f, hfM, hfBij.1⟩

end TopologyByExample.Forcing
