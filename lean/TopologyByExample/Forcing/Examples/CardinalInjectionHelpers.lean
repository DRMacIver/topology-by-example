/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer018

/-!
# Cardinal Injection, Recursion, and Cohen Poset Helpers

Reusable internal ZFC helpers extracted from the forcing example modules so that
countably closed forcing, proper forcing, and combinatorial consequences of `MA(ℵ₁)`
compile independently of the Solovay–Tennenbaum finite-support iteration and model
profile assemblies.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of countable subsets of `P` in `M`. -/
def cntSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A => IsCountableIn M A) (TransitiveModel.powersetIn M P)

theorem mem_cntSubsetsIn {P A : ZFSet.{u}} (hPM : P ∈ M) :
    A ∈ cntSubsetsIn M P ↔ A ∈ M ∧ A ⊆ P ∧ IsCountableIn M A := by
  unfold cntSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hPM]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem cntSubsetsIn_mem {P : ZFSet.{u}} (hPM : P ∈ M) : cntSubsetsIn M P ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isCountableIn (TransitiveModel.powersetIn_mem hPM)

/-- Every set `a ∈ M` is in bijection with some ordinal `θ ∈ M` inside `M`. -/
theorem exists_hasBijectionIn_ordinal {a : ZFSet.{u}} (ha : a ∈ M) :
    ∃ θ ∈ M, ZFSet.IsOrdinal θ ∧ HasBijectionIn M θ a := by
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice ha
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_of_hasSurjectionIn ha hγM ⟨e, heM, heFunc, heSurj⟩
  let S := ran f
  have hSM : S ∈ M := ran_mem hfM
  have hSSub : S ⊆ γ := fun y hy => by
    obtain ⟨x, hxy⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
  have hSExt : IsExtensionalIn {z | z ∈ S} := fun x hx y hy hEq => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem (hSSub hx)) (hγOrd.mem (hSSub hy)) with
      hlt | heq | hgt
    · exact (ZFSet.mem_irrefl x ((hEq x hx).mpr hlt)).elim
    · exact heq
    · exact (ZFSet.mem_irrefl y ((hEq y hy).mp hgt)).elim
  have hColM := mostowskiCollapseGraph_mem (M := M) hSM
  let col := mostowskiCollapseGraph S
  let θ := ran col
  have hθM : θ ∈ M := ran_mem hColM
  have hColMem : ∀ p, p ∈ col ↔ ∃ x ∈ S, p = ZFSet.pair x (mostowskiCollapse {z | z ∈ S} x) := by
    intro p; simp only [col, mostowskiCollapseGraph, mem_wfRecGraph]
    exact exists_congr fun x => and_congr_right fun _ => by rw [wfRec_collapseStep_eq S x]
  have hColOrd : ∀ x ∈ S, ZFSet.IsOrdinal (mostowskiCollapse {z | z ∈ S} x) := by
    intro x hx
    refine ZFSet.mem_wf.induction
      (C := fun y => y ∈ S → ZFSet.IsOrdinal (mostowskiCollapse {z | z ∈ S} y))
      x (fun y ih hy => ?_) hx
    refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun a ha b hb => ?_, fun a ha => ?_⟩
    · obtain ⟨u, huS, huy, rfl⟩ := mem_mostowskiCollapse.mp ha
      obtain ⟨v, hvS, hvu, rfl⟩ := mem_mostowskiCollapse.mp hb
      exact mem_mostowskiCollapse.mpr
        ⟨v, hvS, (hγOrd.mem (hSSub hy)).isTransitive _ huy hvu, rfl⟩
    · obtain ⟨u, huS, huy, rfl⟩ := mem_mostowskiCollapse.mp ha; exact ih u huy huS
  have hθOrd : ZFSet.IsOrdinal θ := by
    refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun a ha b hb => ?_, fun a ha => ?_⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp ha
      obtain ⟨x', hx'S, hp⟩ := (hColMem _).mp hx; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨y, hyS, _, rfl⟩ := mem_mostowskiCollapse.mp hb
      exact mem_ran.mpr ⟨y, (hColMem _).mpr ⟨y, hyS, rfl⟩⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp ha
      obtain ⟨x', hx'S, hp⟩ := (hColMem _).mp hx; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hColOrd x hx'S
  -- Combine `col⁻¹ : θ ↔ S` and `f⁻¹ : S ↔ a` into `g : θ ↔ a`.
  let g := ZFSet.sep (fun pr => ∃ ξ ∈ θ, ∃ x ∈ a, pr = ZFSet.pair ξ x ∧
      ∃ y ∈ S, ZFSet.pair x y ∈ f ∧ ZFSet.pair y ξ ∈ col) (ZFSet.prod θ a)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair ξ x ∧
          ∃ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair y ξ ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.pair_mem 0 2 8)))))
    have hD1 := hRaw.toDefinable1 (M := M) [θ, a, S, f, col] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hθM ha)
  have hgFunc : ZFSet.IsFunc θ a g := by
    refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun ξ hξ => ?_⟩
    obtain ⟨y, hycol⟩ := mem_ran.mp hξ
    obtain ⟨y', hy'S, hp⟩ := (hColMem _).mp hycol; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨x, hxy⟩ := mem_ran.mp hy'S
    have hxa : x ∈ a := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).1
    refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hxa⟩,
      _, hξ, x, hxa, rfl, y, hy'S, hxy, hycol⟩, fun x' hx' => ?_⟩
    obtain ⟨_, _, _, _, _, hp', y'', hy''S, hx'y'', hy''col⟩ := ZFSet.mem_sep.mp hx'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    obtain ⟨y₂, hy₂S, hp₂⟩ := (hColMem _).mp hy''col; obtain ⟨rfl, hEqC⟩ := ZFSet.pair_inj.mp hp₂
    have hyEq : y'' = y := mostowskiCollapse_injOn hSExt hy₂S hy'S hEqC.symm
    exact hfInj.2 x' (ZFSet.pair_mem_prod.mp (hfInj.1.1 hx'y'')).1 x hxa y (hSSub hy'S)
      (hyEq ▸ hx'y'') hxy
  refine ⟨θ, hθM, hθOrd, g, hgM, ⟨hgFunc, fun ξ₁ _ ξ₂ _ x _ h1 h2 => ?_⟩, hgFunc, fun x hxa => ?_⟩
  · obtain ⟨_, _, _, _, _, hp1, y₁, _, hxy₁, hy₁col⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, _, _, hp2, y₂, _, hxy₂, hy₂col⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hyEq : y₁ = y₂ := (isFunction_of_isFunc hfInj.1).2 x y₁ y₂ hxy₁ hxy₂
    obtain ⟨_, _, hp1'⟩ := (hColMem _).mp hy₁col; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1'
    obtain ⟨_, _, hp2'⟩ := (hColMem _).mp hy₂col; obtain ⟨hEqY, rfl⟩ := ZFSet.pair_inj.mp hp2'
    rw [hyEq, hEqY]
  · obtain ⟨y, hxy, _⟩ := hfInj.1.2 x hxa
    have hyS : y ∈ S := mem_ran.mpr ⟨x, hxy⟩
    have hcol : ZFSet.pair y (mostowskiCollapse {z | z ∈ S} y) ∈ col :=
      (hColMem _).mpr ⟨y, hyS, rfl⟩
    have hξθ : mostowskiCollapse {z | z ∈ S} y ∈ θ := mem_ran.mpr ⟨y, hcol⟩
    exact ⟨_, hξθ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξθ, hxa⟩,
      _, hξθ, x, hxa, rfl, y, hyS, hxy, hcol⟩⟩

/-- Martin's Axiom at `ℵ₁` inside `M`: for every ccc forcing poset `poset` in `M` with
`|poset.P| ≤ ℵ₁^M` and every family `𝒟 ∈ M` of `≤ ℵ₁^M`-many dense subsets of `poset`, there
exists a filter `H ∈ M` on `poset` meeting every `D ∈ 𝒟`. -/
def MartinAxiomAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), HasCCC M poset → HasInjectionIn M poset.P (aleph1In M) →
    ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) → (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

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

/-- Two Cohen conditions in `Add(ω, κ)` agreeing on their shared domain are compatible via
`p₁ ∪ p₂`. -/
theorem cohenPoset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (cohenPoset M κ hκM).P) (hp₂ : p₂ ∈ (cohenPoset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (cohenPoset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁sub, hp₁Fn, hp₁Fin⟩ := (mem_cohenPoset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂sub, hp₂Fn, hp₂Fin⟩ := (mem_cohenPoset_P hκM).mp hp₂
  have hFn : IsFunction (p₁ ∪ p₂) := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hDomU : dom (p₁ ∪ p₂) = dom p₁ ∪ dom p₂ := by
    ext x; simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun h1 => Or.inl ⟨y, h1⟩) (fun h2 => Or.inr ⟨y, h2⟩),
      fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
  have hU : p₁ ∪ p₂ ∈ (cohenPoset M κ hκM).P := (mem_cohenPoset_P hκM).mpr
    ⟨TransitiveModel.union_mem hp₁M hp₂M,
     fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hp₁sub h) (fun h => hp₂sub h),
     hFn, hDomU ▸ isFiniteIn_union (dom_mem hp₁M) (dom_mem hp₂M) hp₁Fin hp₂Fin⟩
  exact ⟨p₁ ∪ p₂, hU,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₁, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₂, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩

/-- Functoriality of Cohen forcing under injections: `I ↪ J` induces
`(Add(ω, I)).P ↪ (Add(ω, J)).P`. -/
theorem hasInjectionIn_cohenPoset_of_hasInjectionIn {I J : ZFSet.{u}}
    (hIM : I ∈ M) (hJM : J ∈ M) (hIJ : HasInjectionIn M I J) :
    HasInjectionIn M (cohenPoset M I hIM).P (cohenPoset M J hJM).P := by
  let posI := cohenPoset M I hIM
  let posJ := cohenPoset M J hJM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨e, heM, heInj⟩ := hIJ
  let Φ := ZFSet.sep (fun pr => ∃ p ∈ posI.P, ∃ q ∈ posJ.P, pr = ZFSet.pair p q ∧
      (∀ z ∈ p, ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        z = ZFSet.pair (ZFSet.pair α m) b ∧
        ∃ β ∈ J, ZFSet.pair α β ∈ e ∧ ZFSet.pair (ZFSet.pair β m) b ∈ q) ∧
      (∀ w ∈ q, ∃ α ∈ I, ∃ β ∈ J, ZFSet.pair α β ∈ e ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        w = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p))
    (ZFSet.prod posI.P posJ.P)
  have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
    (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
  have hPM (a b c s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ s) :=
    (PureDelta0.bex s (hPP (a + 1) (b + 1) (c + 1) 0)).of_iff fun ρ =>
      ⟨fun ⟨z, hz, heq⟩ => by simpa [envCons_zero, envCons_succ] using heq ▸ hz,
       fun h => ⟨_, h, rfl⟩⟩
  have hΦM : Φ ∈ M := by
    -- Env: `0=pr, 1=posI.P, 2=posJ.P, 3=I, 4=ω, 5=2, 6=J, 7=e`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair p q ∧
          (∀ z ∈ p, ∃ α ∈ ρ 3, ∃ m ∈ ρ 4, ∃ b ∈ ρ 5, z = ZFSet.pair (ZFSet.pair α m) b ∧
            ∃ β ∈ ρ 6, ZFSet.pair α β ∈ ρ 7 ∧ ZFSet.pair (ZFSet.pair β m) b ∈ q) ∧
          (∀ w ∈ q, ∃ α ∈ ρ 3, ∃ β ∈ ρ 6, ZFSet.pair α β ∈ ρ 7 ∧ ∃ m ∈ ρ 4, ∃ b ∈ ρ 5,
            w = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 1 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
          ((hPP 2 1 0 3).and (PureDelta0.bex 12 ((PureDelta0.pair_mem 3 0 14).and
            (hPM 0 2 1 5)))))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 12).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((hPP 2 1 0 4).and (hPM 3 1 0 6)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [posI.P, posJ.P, I, ZFSet.omega, zfNat.{u} 2, J, e]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact posI.P_mem
        · exact posJ.P_mem
        · exact hIM
        · exact hW
        · exact h2M
        · exact hJM
        · exact heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem posI.P_mem posJ.P_mem)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 => ?_⟩
  · obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hIM).mp hp
    -- Image `q` of `p` under `((α, m), b) ↦ ((e(α), m), b)` inside `(J × ω) × 2`.
    let q := ZFSet.sep (fun w => ∃ α ∈ I, ∃ β ∈ J, ZFSet.pair α β ∈ e ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
          w = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p)
      (ZFSet.prod (ZFSet.prod J ZFSet.omega.{u}) (zfNat.{u} 2))
    have hqM : q ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ β ∈ ρ 2, ZFSet.pair α β ∈ ρ 3 ∧ ∃ m ∈ ρ 4, ∃ b ∈ ρ 5,
            ρ 0 = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ ρ 6) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
          (PureDelta0.bex 6 (PureDelta0.bex 8 ((hPP 2 1 0 4).and (hPM 3 1 0 10))))))
      have hD1 := hRaw.toDefinable1 (M := M) [I, J, e, ZFSet.omega, zfNat.{u} 2, p]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem hJM hW) h2M)
    have hqFn : IsFunction q := by
      refine ⟨fun w hw => by
          obtain ⟨_, _, _, β, _, _, m, _, b, _, rfl, _⟩ := ZFSet.mem_sep.mp hw
          exact ⟨ZFSet.pair β m, b, rfl⟩, fun x b₁ b₂ hb1 hb2 => ?_⟩
      obtain ⟨_, α₁, hα₁, β₁, hβ₁, he1, m₁, _, _, _, hpeq1, hp1⟩ := ZFSet.mem_sep.mp hb1
      obtain ⟨_, α₂, hα₂, β₂, hβ₂, he2, m₂, _, _, _, hpeq2, hp2⟩ := ZFSet.mem_sep.mp hb2
      obtain ⟨hx1, rfl⟩ := ZFSet.pair_inj.mp hpeq1
      obtain ⟨hx2, rfl⟩ := ZFSet.pair_inj.mp hpeq2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx1.symm.trans hx2)
      have hαEq : α₁ = α₂ := heInj.2 α₁ hα₁ α₂ hα₂ β₁ hβ₁ he1 he2
      exact hpFn.2 (ZFSet.pair α₁ m₁) b₁ b₂ hp1 (hαEq ▸ hp2)
    have hqFin : IsFiniteIn M (dom q) := by
      obtain ⟨k, g, hgM, hgInj, hgSurj⟩ := hpFin
      -- Compose `g : k ↔ dom p` with `(α, m) ↦ (e(α), m)` to get a bijection `k ↔ dom q`.
      let g' := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ u ∈ dom q, pr = ZFSet.pair i u ∧
          ∃ α ∈ I, ∃ β ∈ J, ZFSet.pair α β ∈ e ∧ ∃ m ∈ ZFSet.omega.{u},
            ZFSet.pair i (ZFSet.pair α m) ∈ g ∧ u = ZFSet.pair β m)
        (ZFSet.prod (zfNat.{u} k) (dom q))
      have hg'M : g' ∈ M := by
        have hP2 (a b c : ℕ) (s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ s) :=
          (PureDelta0.bex s (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 (a + 3)).and
            (PureDelta0.isPair (b + 3) (c + 3) 0)))).of_iff fun ρ =>
              ⟨fun ⟨z, hz, x, y, hxy, hx, hy⟩ => by
                simp only [envCons_zero, envCons_succ] at hxy hx hy
                rw [hxy, hx, hy] at hz; exact hz,
               fun h => ⟨ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)), h,
                 ρ a, ZFSet.pair (ρ b) (ρ c), rfl, rfl, rfl⟩⟩
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ i ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair i u ∧ ∃ α ∈ ρ 3, ∃ β ∈ ρ 4,
              ZFSet.pair α β ∈ ρ 5 ∧ ∃ m ∈ ρ 6, ZFSet.pair i (ZFSet.pair α m) ∈ ρ 7 ∧
              u = ZFSet.pair β m) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
              (PureDelta0.bex 10 ((hP2 4 2 0 12).and (PureDelta0.isPair 1 0 3))))))))
        have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k, dom q, I, J, e, ZFSet.omega, g]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega k)
            · exact dom_mem hqM
            · exact hIM
            · exact hJM
            · exact heM
            · exact hW
            · exact hgM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.trans hW (zfNat_mem_omega k)) (dom_mem hqM))
      have hg'Func : ZFSet.IsFunc (zfNat.{u} k) (dom q) g' := by
        refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
        obtain ⟨x, hix, _⟩ := hgInj.1.2 i hi
        have hxD : x ∈ dom p := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hix)).2
        obtain ⟨b, hxb⟩ := mem_dom.mp hxD
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hpSub hxb)).1
        have hb2 := (ZFSet.pair_mem_prod.mp (hpSub hxb)).2
        obtain ⟨β, hαβ, _⟩ := heInj.1.2 α hαI
        have hβJ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαβ)).2
        have huq : ZFSet.pair β m ∈ dom q := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβJ, hmW⟩, hb2⟩,
           α, hαI, β, hβJ, hαβ, m, hmW, b, hb2, rfl, hxb⟩⟩
        refine ⟨ZFSet.pair β m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, huq⟩,
          i, hi, ZFSet.pair β m, huq, rfl, α, hαI, β, hβJ, hαβ, m, hmW, hix, rfl⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', α', _, β', _, hαβ', m', _, hix', rfl⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hgInj.1).2 i _ _ hix' hix)
        rw [(isFunction_of_isFunc heInj.1).2 α' β' β hαβ' hαβ]
      refine ⟨k, g', hg'M, ⟨hg'Func, fun i₁ hi₁ i₂ hi₂ u _ h1 h2 => ?_⟩,
        ⟨hg'Func, fun u hu => ?_⟩⟩
      · obtain ⟨_, _, _, _, _, hp1, α₁, hα₁, β₁, hβ₁, he1, m₁, _, hg1, hu1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, α₂, hα₂, β₂, hβ₂, he2, m₂, _, hg2, hu2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
        have hαEq := heInj.2 α₁ hα₁ α₂ hα₂ β₁ hβ₁ he1 he2
        exact hgInj.2 i₁ hi₁ i₂ hi₂ (ZFSet.pair α₁ m₁)
          (ZFSet.pair_mem_prod.mp (hgInj.1.1 hg1)).2 hg1 (hαEq ▸ hg2)
      · obtain ⟨b, hub⟩ := mem_dom.mp hu
        obtain ⟨_, α, hαI, β, hβJ, hαβ, m, hmW, _, _, hpeq, hpm⟩ := ZFSet.mem_sep.mp hub
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
        obtain ⟨i, hi, hig⟩ := hgSurj.2 (ZFSet.pair α m) (mem_dom.mpr ⟨b, hpm⟩)
        exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hu⟩,
          i, hi, ZFSet.pair β m, hu, rfl, α, hαI, β, hβJ, hαβ, m, hmW, hig, rfl⟩⟩
    have hqP : q ∈ posJ.P := (mem_cohenPoset_P hJM).mpr ⟨hqM, ZFSet.sep_subset, hqFn, hqFin⟩
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqP⟩, p, hp, q, hqP, rfl,
      fun z hz => by
        obtain ⟨u, hu, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hu
        obtain ⟨β, hαβ, _⟩ := heInj.1.2 α hαI
        have hβJ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαβ)).2
        exact ⟨α, hαI, m, hmW, b, hb2, rfl, β, hβJ, hαβ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβJ, hmW⟩, hb2⟩,
           α, hαI, β, hβJ, hαβ, m, hmW, b, hb2, rfl, hz⟩⟩,
      fun w hw => (ZFSet.mem_sep.mp hw).2⟩, fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, hq'P, hp', h1, h2⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    ext w; rw [ZFSet.mem_sep]; constructor
    · intro hw; exact ⟨((mem_cohenPoset_P hJM).mp hq'P).2.1 hw, h2 w hw⟩
    · rintro ⟨_, α, _, β, _, hαβ, m, _, b, _, rfl, hpz⟩
      obtain ⟨α', _, m', _, b', _, hpeq, β', _, hα'β', hq'm⟩ := h1 _ hpz
      obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      rw [(isFunction_of_isFunc heInj.1).2 α β β' hαβ hα'β']; exact hq'm
  · obtain ⟨_, _, _, _, _, hp1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, _, _, hp2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    ext z; constructor
    · intro hz
      obtain ⟨α, hα, m, _, b, _, rfl, β, hβ, hαβ, hq⟩ := h1a z hz
      obtain ⟨α', hα', β', _, hα'β', m', _, b', _, hpeq, hp2z⟩ := h2b _ hq
      obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      exact (heInj.2 α hα α' hα' β hβ hαβ hα'β') ▸ hp2z
    · intro hz
      obtain ⟨α, hα, m, _, b, _, rfl, β, hβ, hαβ, hq⟩ := h2a z hz
      obtain ⟨α', hα', β', _, hα'β', m', _, b', _, hpeq, hp1z⟩ := h1b _ hq
      obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      exact (heInj.2 α hα α' hα' β hβ hαβ hα'β') ▸ hp1z

/-- If `I ∈ M` is countable, then `(Add(ω, I)).P` is countable in `M`. -/
theorem isCountableIn_cohenPoset_of_isCountableIn {I : ZFSet.{u}}
    (hIM : I ∈ M) (hICnt : IsCountableIn M I) :
    IsCountableIn M (cohenPoset M I hIM).P :=
  hasInjectionIn_trans (cohenPoset M I hIM).P_mem
    (cohenPoset M ZFSet.omega TransitiveModel.omega_mem).P_mem TransitiveModel.omega_mem
    (hasInjectionIn_cohenPoset_of_hasInjectionIn hIM TransitiveModel.omega_mem hICnt)
    (hasInjectionIn_cohenPoset_card TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
      (fun _ h => h))

/-- Generic definable transfinite recursion with choice inside `M`: given an ordinal `κ ∈ M`,
a nonempty target set `A ∈ M` (`a₀ ∈ A`), and a `Definable3 M` step predicate `Step α r y`,
if every valid partial sequence `r : α → A` admits some `y ∈ A` with `Step α r y`, then there
exists `f ∈ funsIn M κ A` such that `Step α (restrict f α) (apply f α)` for all `α ∈ κ`. -/
theorem exists_ord_seq_of_step {κ A a₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α A r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ A, Step α r y) :
    ∃ f ∈ TransitiveModel.funsIn M κ A, ∀ α ∈ κ, Step α (restrict f α) (apply f α) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have ha₀M : a₀ ∈ M := hTrans hAM ha₀
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hAM
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun α r =>
    open Classical in
    if h : ∃ ξ ∈ θ, ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α r y then
      let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α r y }
      apply W (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S
        (let ⟨ξ, hξ, y, hy, hξy, hSt⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, y, hy, hξy, hSt⟩)).toZFSet
    else a₀
  have hGMemA : ∀ α r, G α r ∈ A := fun α r => by
    dsimp only [G]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α r y }
      have hSne : S.Nonempty :=
        let ⟨ξ, hξ, y, hy, hξy, hSt⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, y, hy, hξy, hSt⟩
      obtain ⟨ξ₀, hξ₀θ, hξ₀r, y₀, hy₀A, hξ₀y₀, _⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      rw [hξ₀r, (hθOrd.mem hξ₀θ).toZFSet_rank_eq,
        apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξ₀y₀]
      exact hy₀A
    · exact ha₀
  have hGMem : ∀ α ∈ M, ∀ r ∈ M, G α r ∈ M := fun α _ r _ => hTrans hAM (hGMemA α r)
  have hGDef : Definable3 M (fun α r y => y = G α r) := by
    -- Branch 1: `∃ ξ ∈ θ, (ξ, y) ∈ W ∧ y ∈ A ∧ Step α r y ∧` minimality of `ξ`
    have hB1 : DefinablePred M (fun ρ =>
        ∃ ξ ∈ θ, ZFSet.pair ξ (ρ 2) ∈ W ∧ ρ 2 ∈ A ∧ Step (ρ 0) (ρ 1) (ρ 2) ∧
          ∀ η ∈ ξ, ∀ z ∈ A, ZFSet.pair η z ∈ W → ¬ Step (ρ 0) (ρ 1) z) :=
      (DefinablePred.bex_const hTrans hθM
        ((Delta0Pred.pair_mem_const hTrans hNe hWM 0 3).toDefinable.and
          ((Delta0Pred.mem_const hAM 3).toDefinable.and
            ((hStepDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | n => n)).and
              (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hAM
                ((Delta0Pred.pair_mem_const hTrans hNe hWM 1 0).toDefinable.imp
                  (hStepDef.reindex (fun | 0 => 3 | 1 => 4 | 2 => 0 | n => n)).not))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    -- Branch 2: `(∀ ξ ∈ θ, ∀ z ∈ A, (ξ, z) ∈ W → ¬ Step α r z) ∧ y = a₀`
    have hB2 : DefinablePred M (fun ρ =>
        (∀ ξ ∈ θ, ∀ z ∈ A, ZFSet.pair ξ z ∈ W → ¬ Step (ρ 0) (ρ 1) z) ∧ ρ 2 = a₀) :=
      ((DefinablePred.ball_const hTrans hθM (DefinablePred.ball_const hTrans hAM
          ((Delta0Pred.pair_mem_const hTrans hNe hWM 1 0).toDefinable.imp
            (hStepDef.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | n => n)).not))).and
        ((Delta0Pred.eq hNe 3 0).spec ha₀M).toDefinable).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (hB1.or hB2).of_iff fun ρ _ => ?_
    dsimp only [G]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step (ρ 0) (ρ 1) y }
      have hSne : S.Nonempty :=
        let ⟨ξ, hξ, y, hy, hξy, hSt⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, y, hy, hξy, hSt⟩
      obtain ⟨ξ₀, hξ₀θ, hξ₀r, y₀, hy₀A, hξ₀y₀, hSt₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      rw [hξ₀r, (hθOrd.mem hξ₀θ).toZFSet_rank_eq,
        apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξ₀y₀]
      constructor
      · rintro (⟨ξ, hξθ, hξy, hyA, hSty, hMin⟩ | ⟨hNo, _⟩)
        · have hξEq : ξ = ξ₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξθ) (hθOrd.mem hξ₀θ) with
              hlt | heq | hgt
            · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
                ⟨ξ, hξθ, rfl, ρ 2, hyA, hξy, hSty⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
            · exact heq
            · exact (hMin ξ₀ hgt y₀ hy₀A hξ₀y₀ hSt₀).elim
          exact (isFunction_of_isFunc hWFunc).2 ξ₀ (ρ 2) y₀ (hξEq ▸ hξy) hξ₀y₀
        · exact (hNo ξ₀ hξ₀θ y₀ hy₀A hξ₀y₀ hSt₀).elim
      · rintro rfl
        exact Or.inl ⟨ξ₀, hξ₀θ, hξ₀y₀, hy₀A, hSt₀, fun η hη z hz hηz hStz =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξ₀θ hη, rfl, z, hz, hηz, hStz⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)⟩
    · constructor
      · rintro (⟨ξ, hξθ, hξy, hyA, hSty, _⟩ | ⟨_, hEq⟩)
        · exact (h ⟨ξ, hξθ, ρ 2, hyA, hξy, hSty⟩).elim
        · exact hEq
      · rintro rfl
        exact Or.inr ⟨fun ξ hξ z hz hξz hStz => h ⟨ξ, hξ, z, hz, hξz, hStz⟩, rfl⟩
  let f := wfRecGraph G κ
  have hfM : f ∈ M := wfRecGraph_mem hGMem hGDef hκM
  have hfFunc : ZFSet.IsFunc κ A f := by
    refine ⟨fun p hp => ?_, fun α hα => ?_⟩
    · obtain ⟨α, hα, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hα, by rw [wfRec_eq]; exact hGMemA _ _⟩
    · refine ⟨wfRec G α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩, fun y hy => ?_⟩
      obtain ⟨α', _, hp⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  have hfApp : ∀ α ∈ κ, apply f α = wfRec G α := fun α hα =>
    apply_eq_of_mem (isFunction_of_isFunc hfFunc) (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  have hfRestr : ∀ α ∈ κ, restrict f α = wfRecGraph G α := fun α hα => by
    ext p; rw [mem_restrict]; constructor
    · rintro ⟨hp, β, hβα, y, rfl⟩
      obtain ⟨β', _, hp'⟩ := mem_wfRecGraph.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
    · intro hp
      obtain ⟨β, hβα, rfl⟩ := mem_wfRecGraph.mp hp
      exact ⟨mem_wfRecGraph.mpr ⟨β, hκOrd.isTransitive _ hα hβα, rfl⟩, β, hβα, wfRec G β, rfl⟩
  refine ⟨f, (TransitiveModel.mem_funsIn hκM hAM).mpr ⟨hfM, hfFunc⟩, fun α hα => ?_⟩
  refine ZFSet.mem_wf.induction (C := fun α => α ∈ κ → Step α (restrict f α) (apply f α)) α
    (fun α ih hα => ?_) hα
  have hrM : restrict f α ∈ M := restrict_mem hfM (hTrans hκM hα)
  have hrFunc : ZFSet.IsFunc α A (restrict f α) :=
    ⟨fun p hp => let ⟨hpf, β, hβα, y, hE⟩ := mem_restrict.mp hp
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨hβα, (ZFSet.pair_mem_prod.mp (hfFunc.1 (hE ▸ hpf))).2⟩,
     fun β hβα => let ⟨y, hβy, hu⟩ := hfFunc.2 β (hκOrd.isTransitive _ hα hβα)
      ⟨y, mem_restrict.mpr ⟨hβy, β, hβα, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
  have hrPrev : ∀ β ∈ α, Step β (restrict (restrict f α) β) (apply (restrict f α) β) := by
    intro β hβα
    have hβκ : β ∈ κ := hκOrd.isTransitive _ hα hβα
    have hRestrEq : restrict (restrict f α) β = restrict f β := by
      ext p; simp only [mem_restrict]
      exact ⟨fun ⟨⟨hpf, _⟩, γ, hγβ, y, hE⟩ => ⟨hpf, γ, hγβ, y, hE⟩,
        fun ⟨hpf, γ, hγβ, y, hE⟩ => ⟨⟨hpf, γ, (hκOrd.mem hα).isTransitive _ hβα hγβ, y, hE⟩,
          γ, hγβ, y, hE⟩⟩
    have hAppEq : apply (restrict f α) β = apply f β :=
      apply_eq_of_mem (isFunction_of_isFunc hrFunc)
        (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hfFunc)
          ((dom_eq_of_isFunc hfFunc).symm ▸ hβκ), β, hβα, apply f β, rfl⟩)
    rw [hRestrEq, hAppEq]
    exact ih β hβα hβκ
  obtain ⟨y₁, hy₁A, hSty₁⟩ := hStepEx α hα (restrict f α) hrM hrFunc hrPrev
  obtain ⟨ξ₁, hξ₁θ, hξ₁y₁⟩ := hWSurj y₁ hy₁A
  rw [hfApp α hα, wfRec_eq, ← hfRestr α hα]
  dsimp only [G]
  have hEx : ∃ ξ ∈ θ, ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α (restrict f α) y :=
    ⟨ξ₁, hξ₁θ, y₁, hy₁A, hξ₁y₁, hSty₁⟩
  simp only [hEx, ↓reduceDIte]
  let S : Set Ordinal.{u} :=
    { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α (restrict f α) y }
  have hSne : S.Nonempty := ⟨ξ₁.rank, ξ₁, hξ₁θ, rfl, y₁, hy₁A, hξ₁y₁, hSty₁⟩
  obtain ⟨ξ₀, hξ₀θ, hξ₀r, y₀, _, hξ₀y₀, hSt₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
  rw [hξ₀r, (hθOrd.mem hξ₀θ).toZFSet_rank_eq,
    apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξ₀y₀]
  exact hSt₀

/-- Specialized `ω`-chain recursion inside `M`: given `A ∈ M`, `a₀ ∈ A`, and a `Definable3 M`
transition predicate `Step n prev y` such that every `(n, prev) ∈ ω × A` has some `y ∈ A` with
`Step n prev y`, there exists `f ∈ funsIn M ω A` with `f(0) = a₀` and `Step n (f n) (f (n+1))`. -/
theorem exists_omega_chain_of_step {A a₀ : ZFSet.{u}} (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ n ∈ ZFSet.omega, ∀ prev ∈ A, ∃ y ∈ A, Step n prev y) :
    ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega A,
      apply f ∅ = a₀ ∧ ∀ n : ℕ, Step (zfNat.{u} n) (apply f (zfNat.{u} n))
        (apply f (zfNat.{u} (n + 1))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have ha₀M : a₀ ∈ M := hTrans hAM ha₀
  let StepOrd : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n r y =>
    (n = ∅ ∧ y = a₀) ∨ (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ A, ZFSet.pair k prev ∈ r ∧ Step k prev y)
  have hStepOrdDef : Definable3 M StepOrd :=
    (((Delta0Pred.isEmpty hTrans hNe 0).and ((Delta0Pred.eq hNe 3 0).spec ha₀M)).toDefinable.or
      (DefinablePred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).toDefinable.and
        (DefinablePred.bex_const hTrans hAM
          ((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable.and
            (hStepDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 4 | n => n))))))).of_iff fun _ _ => by
      simp only [StepOrd, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨f, hfFuns, hfSpec⟩ := exists_ord_seq_of_step hW isOrdinal_omega hAM ha₀ hStepOrdDef
    (fun n hnW r _ hrFunc _ => by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      cases m with
      | zero => exact ⟨a₀, ha₀, Or.inl ⟨rfl, rfl⟩⟩
      | succ k =>
        obtain ⟨prev, hkp, _⟩ := hrFunc.2 (zfNat k) (ZFSet.mem_insert _ _)
        have hprevA : prev ∈ A := (ZFSet.pair_mem_prod.mp (hrFunc.1 hkp)).2
        obtain ⟨y, hyA, hSty⟩ := hStepEx (zfNat k) (zfNat_mem_omega k) prev hprevA
        exact ⟨y, hyA, Or.inr ⟨zfNat k, ZFSet.mem_insert _ _, rfl, prev, hprevA, hkp, hSty⟩⟩)
  have hfFunc := ((TransitiveModel.mem_funsIn hW hAM).mp hfFuns).2
  refine ⟨f, hfFuns, ?_, fun n => ?_⟩
  · rcases hfSpec ∅ ZFSet.omega_zero with ⟨_, h0⟩ | ⟨k, hk, _⟩
    · exact h0
    · exact (ZFSet.notMem_empty k hk).elim
  · rcases hfSpec (zfNat (n + 1)) (zfNat_mem_omega (n + 1)) with
      ⟨h0, _⟩ | ⟨k, hk, hEq, prev, _, hkp, hSt⟩
    · exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert _ _)).elim
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hk)
      have hjn : j = n := Nat.succ.inj (zfNat_injective hEq.symm)
      subst hjn
      have hprevEq : prev = apply f (zfNat j) :=
        (apply_eq_of_mem (isFunction_of_isFunc hfFunc) (mem_restrict.mp hkp).1).symm
      exact hprevEq ▸ hSt

/-- Restricting twice to nested domains `β ⊆ α` equals restricting directly to `β`. -/
theorem restrict_restrict_of_subset {p α β : ZFSet.{u}} (hsub : β ⊆ α) :
    restrict (restrict p α) β = restrict p β := by
  ext z; simp only [mem_restrict]
  constructor
  · rintro ⟨⟨hzp, _⟩, γ, hγβ, ξ, rfl⟩; exact ⟨hzp, γ, hγβ, ξ, rfl⟩
  · rintro ⟨hzp, γ, hγβ, ξ, rfl⟩; exact ⟨⟨hzp, γ, hsub hγβ, ξ, rfl⟩, γ, hγβ, ξ, rfl⟩

end TopologyByExample.Forcing
