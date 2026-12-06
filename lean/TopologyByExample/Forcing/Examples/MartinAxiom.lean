/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Martin's Axiom at `ℵ₁` (Model 4) and Its Combinatorial Consequences

This file constructs **Model 4** satisfying Martin's Axiom `MA(ℵ₁)` by forcing over Gödel's
constructible universe `M_L ⊨ GCH` with the Solovay–Tennenbaum finite-support ccc iteration of
length `ω₂`, and derives its three classical combinatorial consequences:

* **Section 1 — `MartinAxiomAleph1In` and Model 4 (`exists_ctm_martinAxiomAleph1`):**
  - `MartinAxiomAleph1In M`: every ccc forcing poset of size `≤ ℵ₁` in `M` has a filter meeting
    any family of `≤ ℵ₁`-many dense subsets.
  - `hasInjectionIn_union_aleph1`, `hasInjectionIn_sUnion_of_aleph1`,
    `exists_bound_of_hasInjectionIn_aleph1_aleph2`.
  - `fsIter_satisfies_MA_aleph1`: `M[G] ⊨ MA(ℵ₁)` for any `M ⊨ GCH` and `M`-generic `G` on the
    length-`ω₂^M` finite-support ccc iteration.
  - `exists_ctm_martinAxiomAleph1`: existence of a CTM satisfying `MA(ℵ₁)`.
* **Section 2 — Combinatorial Consequences of `MA(ℵ₁)`:**
  - `martinAxiomAleph1In_implies_not_towerNumberEqAleph1In` (`¬ (𝔱 = ℵ₁)`, via Mathias–Prikry
    forcing `M(T)`).
  - `martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In` (`¬ (𝔟 = ℵ₁)`, via Hechler
    forcing `H(ℱ)`).
  - `martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn` (`¬ ∃` normal binary Souslin
    tree, via forcing with the reversed tree).
  - CTM existence corollaries: `exists_ctm_not_towerNumberEqAleph1`,
    `exists_ctm_not_boundingNumberEqAleph1`, `exists_ctm_not_existsBinarySouslinTree`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Section 1: `MartinAxiomAleph1In` and Model 4 (`exists_ctm_martinAxiomAleph1`) -/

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

/-- If `K' ∩ P_β = K` and `τ` is a `P_β`-name, then `val K' τ = val K τ`. -/
theorem val_eq_of_inter_eq {Pβ : ZFSet.{u}} {K K' : Set ZFSet.{u}}
    (hInter : { p | p ∈ K' ∧ p ∈ Pβ } = K) {τ : ZFSet.{u}} (hτ : IsName Pβ τ) :
    val K' τ = val K τ := by
  have hAux : ∀ (o : Ordinal.{u}) (τ : ZFSet.{u}), τ.rank = o → IsName Pβ τ →
      val K' τ = val K τ := fun o =>
    WellFounded.induction (C := fun o => ∀ τ : ZFSet.{u}, τ.rank = o → IsName Pβ τ →
        val K' τ = val K τ) (wellFounded_lt (α := Ordinal.{u})) o (fun o ih τ hr hτ => by
      ext x; rw [mem_val, mem_val]
      refine exists_congr fun σ => exists_congr fun p => and_congr_right fun hσp => ?_
      obtain ⟨σ', p', hpq, hpPβ, hσName⟩ := (isName_iff.mp hτ) _ hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hpIff : p ∈ K' ↔ p ∈ K := by
        constructor
        · intro hp; rw [← hInter]; exact ⟨hp, hpPβ⟩
        · intro hp; rw [← hInter] at hp; exact hp.1
      have hσLt : σ.rank < o := by
        rw [← hr]
        have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := by unfold ZFSet.pair; simp
        exact lt_trans (lt_trans (ZFSet.rank_lt_of_mem h1) (ZFSet.rank_lt_of_mem h2))
          (ZFSet.rank_lt_of_mem hσp)
      rw [ih σ.rank hσLt σ rfl hσName]
      exact and_congr_left fun _ => hpIff)
  exact hAux τ.rank τ rfl hτ

/-- If `β ⊆ α` and `K' ∩ P_β = K`, then `M[K] ⊆ M[K']`. -/
theorem fsIter_extend_subset {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) {K K' : Set ZFSet.{u}}
    (_hK : IsGeneric (fsIterPoset M book hBookM hBookFunc β hβ) K)
    (_hK' : IsGeneric (fsIterPoset M book hBookM hBookFunc α hα) K')
    (hInter : { p | p ∈ K' ∧ p ∈ fsDomain M β } = K) :
    genericExtension M (fsIterPoset M book hBookM hBookFunc β hβ).P K ⊆
      genericExtension M (fsIterPoset M book hBookM hBookFunc α hα).P K' := by
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hNameMono : ∀ (o : Ordinal.{u}) (τ : ZFSet.{u}), τ.rank = o →
      IsName (fsDomain M β) τ → IsName (fsDomain M α) τ := fun o =>
    WellFounded.induction (C := fun o => ∀ τ : ZFSet.{u}, τ.rank = o →
        IsName (fsDomain M β) τ → IsName (fsDomain M α) τ)
      (wellFounded_lt (α := Ordinal.{u})) o (fun o ih τ hr hτ => by
      rw [isName_iff] at hτ ⊢
      intro z hz
      obtain ⟨σ, p, rfl, hpβ, hσ⟩ := hτ z hz
      have hσLt : σ.rank < o := by
        rw [← hr]
        have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := by unfold ZFSet.pair; simp
        exact lt_trans (lt_trans (ZFSet.rank_lt_of_mem h1) (ZFSet.rank_lt_of_mem h2))
          (ZFSet.rank_lt_of_mem hz)
      exact ⟨σ, p, rfl, fsDomain_mono hβM hαM hβSubα hpβ, ih σ.rank hσLt σ rfl hσ⟩)
  intro x ⟨τ, hτM, hτName, hxEq⟩
  exact ⟨τ, hτM, hNameMono τ.rank τ rfl hτName, by rw [val_eq_of_inter_eq hInter hτName, hxEq]⟩

/-- Every `F ∈ fsNicePreorders M` is supported below some stage `α₂ < ω₂^M`. -/
theorem fsNicePreorder_support_bound {F : ZFSet.{u}} (hFN : F ∈ fsNicePreorders M) :
    ∃ α₂ ∈ aleph2In M, ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      ∀ t ∈ apply F z, t ∈ fsDomain M α₂ := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem hω2M
  have hFM : F ∈ M := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  -- Step 1: `T := ZFSet.sUnion (ran F) ⊆ P₂` has size `≤ ℵ₁^M`.
  let R := ran F
  have hRM : R ∈ M := ran_mem hFM
  have hRInj : HasInjectionIn M R (aleph1In M) := by
    have hSurj : HasSurjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) R :=
      ⟨F, hFM, ⟨fun pr hpr => by
        obtain ⟨z, hz, S, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hz, mem_ran.mpr ⟨z, hpr⟩⟩, hFFunc.2⟩,
       fun S hSR => let ⟨z, hzS⟩ := mem_ran.mp hSR
        ⟨z, (ZFSet.pair_mem_prod.mp (hFFunc.1 hzS)).1, hzS⟩⟩
    exact hasInjectionIn_trans hRM (TransitiveModel.prod_mem hω1M hω1M) hω1M
      (hasInjectionIn_of_hasSurjectionIn hRM (TransitiveModel.prod_mem hω1M hω1M) hSurj)
      (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  let T := ZFSet.sUnion R
  have hTM : T ∈ M := TransitiveModel.sUnion_mem hRM
  have hTInj : HasInjectionIn M T (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 hRM hRInj fun S hSR => by
      obtain ⟨z, hzS⟩ := mem_ran.mp hSR
      obtain ⟨hSM, _, hSCnt⟩ :=
        (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hzS)).2
      exact hasInjectionIn_trans hSM TransitiveModel.omega_mem hω1M hSCnt
        (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  have hTSub : T ⊆ fsDomain M (aleph2In M) := fun t ht => by
    obtain ⟨S, hSR, htS⟩ := ZFSet.mem_sUnion.mp ht
    obtain ⟨z, hzS⟩ := mem_ran.mp hSR
    exact ((mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hzS)).2).2.1 htS
  -- Step 2: `D := { dom t | t ∈ T } ⊆ 𝒫^M(ω₂^M)` has size `≤ ℵ₁^M` and every `d ∈ D` is finite.
  let D := ZFSet.sep (fun d => ∃ t ∈ T, (∀ γ ∈ d, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ d)
    (TransitiveModel.powersetIn M (aleph2In M))
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, (∀ γ ∈ ρ 0, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [T]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.powersetIn_mem hω2M)
  have hMemD : ∀ d, d ∈ D ↔ ∃ t ∈ T, d = dom t := by
    intro d; simp only [D, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hω2M]
    constructor
    · rintro ⟨_, t, htT, h1, h2⟩
      exact ⟨t, htT, ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩
    · rintro ⟨t, htT, rfl⟩
      exact ⟨⟨dom_mem (TransitiveModel.trans hTM htT),
        ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp (hTSub htT)).2⟩,
        t, htT, fun _ h => h, fun _ h => h⟩
  let domMap := ZFSet.sep (fun pr => ∃ t ∈ T, ∃ d ∈ D, pr = ZFSet.pair t d ∧
      (∀ γ ∈ d, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ d) (ZFSet.prod T D)
  have hDomMapM : domMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair t d ∧
          (∀ γ ∈ d, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ d) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
         (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [T, D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hTM hDM)
  have hDInj : HasInjectionIn M D (aleph1In M) := by
    have hSurj : HasSurjectionIn M T D := by
      refine ⟨domMap, hDomMapM, ⟨ZFSet.sep_subset, fun t htT => ?_⟩, fun d hdD => ?_⟩
      · have hdD : dom t ∈ D := (hMemD _).mpr ⟨t, htT, rfl⟩
        refine ⟨dom t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htT, hdD⟩,
          t, htT, dom t, hdD, rfl, fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩
      · obtain ⟨t, htT, rfl⟩ := (hMemD d).mp hdD
        exact ⟨t, htT, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htT, hdD⟩,
          t, htT, dom t, hdD, rfl, fun _ h => h, fun _ h => h⟩⟩
    exact hasInjectionIn_trans hDM hTM hω1M (hasInjectionIn_of_hasSurjectionIn hDM hTM hSurj) hTInj
  -- Step 3: `U := ZFSet.sUnion D ⊆ ω₂^M` has size `≤ ℵ₁^M`, hence is bounded below `α₂ ∈ ω₂^M`!
  let U := ZFSet.sUnion D
  have hUM : U ∈ M := TransitiveModel.sUnion_mem hDM
  have hUSub : U ⊆ aleph2In M := fun γ hγ => by
    obtain ⟨d, hdD, hγd⟩ := ZFSet.mem_sUnion.mp hγ
    obtain ⟨t, htT, rfl⟩ := (hMemD d).mp hdD
    exact ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp (hTSub htT)).2 hγd
  have hUInj : HasInjectionIn M U (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 hDM hDInj fun d hdD => by
      obtain ⟨t, htT, rfl⟩ := (hMemD d).mp hdD
      have hFin := ((mem_fsDomain hω2M).mp (hTSub htT)).2.2.2
      exact hasInjectionIn_trans (dom_mem (TransitiveModel.trans hTM htT))
        TransitiveModel.omega_mem hω1M
        (isCountableIn_of_isFiniteIn (dom_mem (TransitiveModel.trans hTM htT)) hFin)
        (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  obtain ⟨α₂, hα₂2, hUSubα₂⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hUM hUSub hUInj
  have hα₂M : α₂ ∈ M := TransitiveModel.trans hω2M hα₂2
  have hα₂Sub : α₂ ⊆ aleph2In M := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα₂2 hγ
  refine ⟨α₂, hα₂2, fun z hz t ht => ?_⟩
  have hzApp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
  have htT : t ∈ T := ZFSet.mem_sUnion.mpr ⟨apply F z, mem_ran.mpr ⟨z, hzApp⟩, ht⟩
  refine (mem_fsDomain_iff_dom_subset hα₂M hω2M hα₂Sub).mpr ⟨hTSub htT, fun γ hγ => ?_⟩
  exact hUSubα₂ (ZFSet.mem_sUnion.mpr ⟨dom t, (hMemD _).mpr ⟨t, htT, rfl⟩, hγ⟩)

/-- Given an injection `poset.P ↪ ω₁^M`, adjust it by swapping `e₀(poset.one)` and `∅` to get
an injection `e : poset.P ↪ ω₁^M` in `M` with `pair poset.one ∅ ∈ e`. -/
private theorem fsIter_swap_inj (poset : ForcingPoset M)
    (hQInj : HasInjectionIn M poset.P (aleph1In M)) :
    ∃ e ∈ M, IsInjection poset.P (aleph1In M) e ∧ ZFSet.pair poset.one ∅ ∈ e := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨e₀, he₀M, he₀Inj⟩ := hQInj
  let a₁ := apply e₀ poset.one
  have ha₁1 : a₁ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (he₀Inj.1.1
    (pair_apply_mem (isFunction_of_isFunc he₀Inj.1)
      ((dom_eq_of_isFunc he₀Inj.1).symm ▸ poset.one_mem_P)))).2
  have ha₁M : a₁ ∈ M := TransitiveModel.trans hω1M ha₁1
  let e := ZFSet.sep (fun pr => ∃ p ∈ poset.P, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair p ξ ∧
      ((ZFSet.pair p a₁ ∈ e₀ ∧ ξ = ∅) ∨
       (ZFSet.pair p ∅ ∈ e₀ ∧ ξ = a₁) ∨
       (ZFSet.pair p ξ ∈ e₀ ∧ ξ ≠ a₁ ∧ ξ ≠ ∅))) (ZFSet.prod poset.P (aleph1In M))
  have heM : e ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair p ξ ∧
          ((ZFSet.pair p (ρ 4) ∈ ρ 3 ∧ ξ = ρ 5) ∨
           (ZFSet.pair p (ρ 5) ∈ ρ 3 ∧ ξ = ρ 4) ∨
           (ZFSet.pair p ξ ∈ ρ 3 ∧ ξ ≠ ρ 4 ∧ ξ ≠ ρ 5))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.pair_mem 1 6 5).and (PureDelta0.eq 0 7)).or
         (((PureDelta0.pair_mem 1 7 5).and (PureDelta0.eq 0 6)).or
          ((PureDelta0.pair_mem 1 0 5).and
            ((PureDelta0.eq 0 6).not.and (PureDelta0.eq 0 7).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, aleph1In M, e₀, a₁, ∅] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact poset.P_mem
      · exact hω1M
      · exact he₀M
      · exact ha₁M
      · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem poset.P_mem hω1M)
  refine ⟨e, heM, ⟨⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ ξ _ h1 h2 => ?_⟩,
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨poset.one_mem_P, h01⟩,
      poset.one, poset.one_mem_P, ∅, h01, rfl,
      Or.inl ⟨pair_apply_mem (isFunction_of_isFunc he₀Inj.1)
        ((dom_eq_of_isFunc he₀Inj.1).symm ▸ poset.one_mem_P), rfl⟩⟩⟩
  · obtain ⟨η, hpη, _⟩ := he₀Inj.1.2 p hp
    have hη1 : η ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hpη)).2
    by_cases hA : η = a₁
    · subst hA
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h01⟩,
        p, hp, ∅, h01, rfl, Or.inl ⟨hpη, rfl⟩⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, ⟨_, rfl⟩ | ⟨h0, rfl⟩ | ⟨h', hne, _⟩⟩ := ZFSet.mem_sep.mp hξ'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact (isFunction_of_isFunc he₀Inj.1).2 p a₁ ∅ hpη h0
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact (hne ((isFunction_of_isFunc he₀Inj.1).2 p ξ' a₁ h' hpη)).elim
    · by_cases h0 : η = ∅
      · subst h0
        refine ⟨a₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ha₁1⟩,
          p, hp, a₁, ha₁1, rfl, Or.inr (Or.inl ⟨hpη, rfl⟩)⟩, fun ξ' hξ' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨ha, rfl⟩ | ⟨_, rfl⟩ | ⟨h', _, hne0⟩⟩ := ZFSet.mem_sep.mp hξ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          exact ((isFunction_of_isFunc he₀Inj.1).2 p a₁ ∅ ha hpη).symm
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          exact (hne0 ((isFunction_of_isFunc he₀Inj.1).2 p ξ' ∅ h' hpη)).elim
      · refine ⟨η, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hη1⟩,
          p, hp, η, hη1, rfl, Or.inr (Or.inr ⟨hpη, hA, h0⟩)⟩, fun ξ' hξ' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨ha, _⟩ | ⟨hz, _⟩ | ⟨h', _, _⟩⟩ := ZFSet.mem_sep.mp hξ'
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
          exact (hA ((isFunction_of_isFunc he₀Inj.1).2 p η a₁ hpη ha)).elim
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
          exact (h0 ((isFunction_of_isFunc he₀Inj.1).2 p η ∅ hpη hz)).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          exact (isFunction_of_isFunc he₀Inj.1).2 p ξ' η h' hpη
  · obtain ⟨_, _, _, _, _, hpq1, ⟨h1a, h1e⟩ | ⟨h1z, h1e⟩ | ⟨h1', h1na, h1nz⟩⟩ :=
      ZFSet.mem_sep.mp h1 <;>
      obtain ⟨_, _, _, _, _, hpq2, ⟨h2a, h2e⟩ | ⟨h2z, h2e⟩ | ⟨h2', h2na, h2nz⟩⟩ :=
      ZFSet.mem_sep.mp h2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ a₁ ha₁1 h1a h2a
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hpq2
      have ha0 : a₁ = ∅ := h2e.symm.trans (hEq.symm.trans h1e)
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ∅ h01 (ha0 ▸ h1a) h2z
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h2nz h1e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hpq2
      have ha0 : a₁ = ∅ := h1e.symm.trans (hEq.trans h2e)
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ∅ h01 h1z (ha0 ▸ h2a)
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ∅ h01 h1z h2z
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h2na h1e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h1nz h2e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h1na h2e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ξ (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 h1')).2 h1' h2'

/-- Transfer any ccc forcing poset `poset` of size `≤ ℵ₁^M` and nonempty family `𝒟` of
`≤ ℵ₁^M`-many dense sets to an equivalent ccc preorder `le ⊆ ω₁^M × ω₁^M` with top `∅`, together
with a retraction `π : ω₁^M → poset.P` (`π(∅) = poset.one`) and dense relation `E ⊆ ω₁^M × ω₁^M`. -/
private theorem fsIter_transfer_poset (poset : ForcingPoset M) (hQCCC : HasCCC M poset)
    (hQInj : HasInjectionIn M poset.P (aleph1In M)) {𝒟 D₀ : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M)
    (hD₀ : D₀ ∈ 𝒟) (h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ (le : ZFSet.{u}) (π : ZFSet.{u}) (E : ZFSet.{u}),
      le ∈ M ∧ le ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ξ ∈ le) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ∅ ∈ le) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ le → ZFSet.pair η ζ ∈ le → ZFSet.pair ξ ζ ∈ le) ∧
      (∀ A ∈ M, A ⊆ aleph1In M →
        (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M,
          ¬ (ZFSet.pair ζ ξ ∈ le ∧ ZFSet.pair ζ η ∈ le)) → IsCountableIn M A) ∧
      π ∈ M ∧ ZFSet.IsFunc (aleph1In M) poset.P π ∧
      apply π ∅ = poset.one ∧
      (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η)) ∧
      E ∈ M ∧ E ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M,
        ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ le) ∧
      (∀ D ∈ 𝒟, ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨e, heM, heInj, heOne⟩ := fsIter_swap_inj poset hQInj
  -- Build retraction `π : ω₁^M → poset.P` sending `e(p) ↦ p` and `ξ ∉ ran e ↦ poset.one`.
  let π := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ p ∈ poset.P, pr = ZFSet.pair ξ p ∧
      (ZFSet.pair p ξ ∈ e ∨ ((∀ p' ∈ poset.P, ZFSet.pair p' ξ ∉ e) ∧ p = poset.one)))
    (ZFSet.prod (aleph1In M) poset.P)
  have hπM : π ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair ξ p ∧
          (ZFSet.pair p ξ ∈ ρ 3 ∨ ((∀ p' ∈ ρ 2, ZFSet.pair p' ξ ∉ ρ 3) ∧ p = ρ 4))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).or
          ((PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 6).not).and (PureDelta0.eq 0 6)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, e, poset.one] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω1M
      · exact poset.P_mem
      · exact heM
      · exact poset.one_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M poset.P_mem)
  have hπFunc : ZFSet.IsFunc (aleph1In M) poset.P π := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hHit : ∃ p ∈ poset.P, ZFSet.pair p ξ ∈ e
    · obtain ⟨p, hp, hpξ⟩ := hHit
      refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hp⟩,
        ξ, hξ, p, hp, rfl, Or.inl hpξ⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpq, hp'ξ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hp'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; exact heInj.2 p' hp'P p hp ξ hξ hp'ξ hpξ
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNo p hp hpξ).elim
    · have hNo : ∀ p' ∈ poset.P, ZFSet.pair p' ξ ∉ e := fun p' hp' h => hHit ⟨p', hp', h⟩
      refine ⟨poset.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, poset.one_mem_P⟩,
        ξ, hξ, poset.one, poset.one_mem_P, rfl, Or.inr ⟨hNo, rfl⟩⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpq, hp'ξ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hp'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; exact (hNo p' hp'P hp'ξ).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
  have hπe : ∀ p ∈ poset.P, apply π (apply e p) = p := fun p hp => by
    have hpe := pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hp)
    have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hpe)).2
    exact apply_eq_of_mem (isFunction_of_isFunc hπFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hp⟩, _, hξ1, p, hp, rfl, Or.inl hpe⟩)
  have hπ0 : apply π ∅ = poset.one := apply_eq_of_mem (isFunction_of_isFunc hπFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, poset.one_mem_P⟩,
      ∅, h01, poset.one, poset.one_mem_P, rfl, Or.inl heOne⟩)
  -- Pull back `poset.le` along `π` to `le ⊆ ω₁ × ω₁`.
  let le := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, pr = ZFSet.pair ξ η ∧
      ∃ p ∈ poset.P, ∃ q ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair η q ∈ π ∧
        ZFSet.pair p q ∈ poset.le) (ZFSet.prod (aleph1In M) (aleph1In M))
  have hleM : le ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ρ 0 = ZFSet.pair ξ η ∧
          ∃ p ∈ ρ 2, ∃ q ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair η q ∈ ρ 3 ∧
            ZFSet.pair p q ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
          ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 0 8)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, π, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω1M
      · exact poset.P_mem
      · exact hπM
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hω1M)
  have hleIff : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η) := by
    intro ξ hξ η hη
    have hξp := pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)
    have hηq := pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hη)
    simp only [le, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hpq, p, _, q, _, h1, h2, hle⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      rw [apply_eq_of_mem (isFunction_of_isFunc hπFunc) h1,
        apply_eq_of_mem (isFunction_of_isFunc hπFunc) h2]; exact hle
    · intro hle
      exact ⟨⟨hξ, hη⟩, ξ, hξ, η, hη, rfl, apply π ξ, (ZFSet.pair_mem_prod.mp (hπFunc.1 hξp)).2,
        apply π η, (ZFSet.pair_mem_prod.mp (hπFunc.1 hηq)).2, hξp, hηq, hle⟩
  -- Enumerate `𝒟` by `d : ω₁^M ↠ 𝒟` and build `E := { (γ, ξ) | apply π ξ ∈ apply d γ }`.
  obtain ⟨d, hdM, hdFunc, hdSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒟M hω1M hD₀ h𝒟Inj
  let E := ZFSet.sep (fun pr => ∃ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair γ ξ ∧
      ∃ D ∈ 𝒟, ZFSet.pair γ D ∈ d ∧ ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ p ∈ D)
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ ξ ∈ ρ 1, ρ 0 = ZFSet.pair γ ξ ∧
          ∃ D ∈ ρ 2, ZFSet.pair γ D ∈ ρ 3 ∧ ∃ p ∈ ρ 4, ZFSet.pair ξ p ∈ ρ 5 ∧ p ∈ D) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 9).and (PureDelta0.mem 0 1)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, 𝒟, d, poset.P, π] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact h𝒟M
      · exact hdM
      · exact poset.P_mem
      · exact hπM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hω1M)
  refine ⟨le, π, E, hleM, ZFSet.sep_subset,
    fun ξ hξ => (hleIff ξ hξ ξ hξ).mpr (poset.le_refl _ (ZFSet.pair_mem_prod.mp
      (hπFunc.1 (pair_apply_mem (isFunction_of_isFunc hπFunc)
        ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)))).2),
    fun ξ hξ => (hleIff ξ hξ ∅ h01).mpr (hπ0 ▸ poset.le_one _ (ZFSet.pair_mem_prod.mp
      (hπFunc.1 (pair_apply_mem (isFunction_of_isFunc hπFunc)
        ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)))).2),
    fun ξ η ζ h1 h2 => by
      have hξ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
      have hη := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
      have hζ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).2
      exact (hleIff ξ hξ ζ hζ).mpr
        (poset.le_trans ((hleIff ξ hξ η hη).mp h1) ((hleIff η hη ζ hζ).mp h2)),
    fun A hAM hASub hAAnti => ?_, hπM, hπFunc, hπ0, hleIff, hEM, ZFSet.sep_subset,
    fun γ hγ ξ hξ => ?_, fun D hD𝒟 => ?_⟩
  · -- CCC of `le`: `π ↾ A` injects `A` into a `poset`-antichain `ran (restrict π A)`.
    let rπ := restrict π A
    have hrπM : rπ ∈ M := restrict_mem hπM hAM
    let B := ran rπ
    have hBM : B ∈ M := ran_mem hrπM
    have hBAnti : poset.IsAntichain B := by
      refine ⟨fun p hp => by
        obtain ⟨ξ, hξp⟩ := mem_ran.mp hp
        exact (ZFSet.pair_mem_prod.mp (hπFunc.1 (mem_restrict.mp hξp).1)).2,
        fun p₁ hp₁ p₂ hp₂ hne ⟨r, hrP, hr1, hr2⟩ => ?_⟩
      obtain ⟨ξ₁, h1⟩ := mem_ran.mp hp₁; obtain ⟨ξ₂, h2⟩ := mem_ran.mp hp₂
      have hξ₁A : ξ₁ ∈ A := let ⟨_, ξ', hξ'A, _, hEq⟩ := mem_restrict.mp h1
        (ZFSet.pair_inj.mp hEq).1 ▸ hξ'A
      have hξ₂A : ξ₂ ∈ A := let ⟨_, ξ', hξ'A, _, hEq⟩ := mem_restrict.mp h2
        (ZFSet.pair_inj.mp hEq).1 ▸ hξ'A
      have hp₁Eq : p₁ = apply π ξ₁ :=
        (apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h1).1).symm
      have hp₂Eq : p₂ = apply π ξ₂ :=
        (apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h2).1).symm
      have hξNe : ξ₁ ≠ ξ₂ := fun hEq => hne (by rw [hp₁Eq, hp₂Eq, hEq])
      have hζ1 : apply e r ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (heInj.1.1
        (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hrP)))).2
      exact hAAnti ξ₁ hξ₁A ξ₂ hξ₂A hξNe (apply e r) hζ1
        ⟨(hleIff _ hζ1 ξ₁ (hASub hξ₁A)).mpr (by rw [hπe r hrP, ← hp₁Eq]; exact hr1),
         (hleIff _ hζ1 ξ₂ (hASub hξ₂A)).mpr (by rw [hπe r hrP, ← hp₂Eq]; exact hr2)⟩
    have hrπInj : HasInjectionIn M A B := ⟨rπ, hrπM, ⟨fun pr hpr => by
        obtain ⟨_, ξ, hξA, p, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hξA, mem_ran.mpr ⟨ξ, hpr⟩⟩,
        fun ξ hξA => let ⟨p, hξp, hu⟩ := hπFunc.2 ξ (hASub hξA)
          ⟨p, mem_restrict.mpr ⟨hξp, ξ, hξA, p, rfl⟩, fun p' hp' => hu p' (mem_restrict.mp hp').1⟩⟩,
      fun ξ₁ hξ₁ ξ₂ hξ₂ p _ h1 h2 => by
        by_contra hne
        have hp1 := apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h1).1
        have hp2 := apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h2).1
        have hpP : p ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1 (mem_restrict.mp h1).1)).2
        exact hAAnti ξ₁ hξ₁ ξ₂ hξ₂ hne ξ₁ (hASub hξ₁)
          ⟨(hleIff ξ₁ (hASub hξ₁) ξ₁ (hASub hξ₁)).mpr (hp1 ▸ poset.le_refl p hpP),
           (hleIff ξ₁ (hASub hξ₁) ξ₂ (hASub hξ₂)).mpr (hp1 ▸ hp2 ▸ poset.le_refl p hpP)⟩⟩
    exact isCountableIn_of_hasInjectionIn hAM hBM hrπInj (hQCCC B hBM hBAnti)
  · obtain ⟨D, hγD, _⟩ := hdFunc.2 γ hγ
    have hD𝒟 : D ∈ 𝒟 := (ZFSet.pair_mem_prod.mp (hdFunc.1 hγD)).2
    have hpP : apply π ξ ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1
      (pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)))).2
    obtain ⟨q, hqD, hqp⟩ := h𝒟Dense D hD𝒟 (apply π ξ) hpP
    have hqP : q ∈ poset.P := hqp.mem_left
    have hη1 : apply e q ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (heInj.1.1
      (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hqP)))).2
    have hPair : ZFSet.pair (apply e q) q ∈ π := by
      have hApp := pair_apply_mem (isFunction_of_isFunc hπFunc)
        ((dom_eq_of_isFunc hπFunc).symm ▸ hη1)
      rw [hπe q hqP] at hApp; exact hApp
    refine ⟨apply e q, hη1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hη1⟩,
      γ, hγ, apply e q, hη1, rfl, D, hD𝒟, hγD, q, hqP, hPair, hqD⟩,
      (hleIff _ hη1 ξ hξ).mpr (by rw [hπe q hqP]; exact hqp)⟩
  · obtain ⟨γ, hγ1, hγD⟩ := hdSurj D hD𝒟
    refine ⟨γ, hγ1, fun ξ hξ hE => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, D', _, hγD', p, _, hξp, hpD'⟩ := ZFSet.mem_sep.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rw [apply_eq_of_mem (isFunction_of_isFunc hπFunc) hξp,
      ← (isFunction_of_isFunc hdFunc).2 γ D' D hγD' hγD]
    exact hpD'

/-- Pure `Δ₀` witness for `FSNameMem` on `P₂` (env: `0=p, 1=ξ, 2=η, 3=P₂, 4=le₂, 5=F`). -/
private theorem pureDelta0_fsNameMem_P2 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 3, ZFSet.pair q (ρ 0) ∈ ρ 4 →
        ∃ r ∈ ρ 3, ZFSet.pair r q ∈ ρ 4 ∧
          ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) S ∈ ρ 5 ∧
            ∃ t ∈ S, t ∈ ρ 3 ∧ ZFSet.pair r t ∈ ρ 4) := by
  have hPM (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [hu, hw] at huw; exact huw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  exact PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 6).and
      (PureDelta0.bex_ran 7 ((hPM 4 5 0 8).and
        (PureDelta0.bex 0 ((PureDelta0.mem 0 7).and (PureDelta0.pair_mem 2 0 8))))))))

/-- Pure `Δ₀` witness for `FSInA` on `P₂` (env: `0=p, 1=ξ, 2=g, 3=P₂, 4=le₂`). -/
private theorem pureDelta0_fsInA_P2 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 3, ZFSet.pair q (ρ 0) ∈ ρ 4 →
        ∃ r ∈ ρ 3, ZFSet.pair r q ∈ ρ 4 ∧
          ∃ S ∈ ran (ρ 2), ZFSet.pair (ρ 1) S ∈ ρ 2 ∧
            ∃ t ∈ S, t ∈ ρ 3 ∧ ZFSet.pair r t ∈ ρ 4) :=
  PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 6).and
      (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 4 0 5).and
        (PureDelta0.bex 0 ((PureDelta0.mem 0 7).and (PureDelta0.pair_mem 2 0 8))))))))

/-- Helper: finds a condition `p_pre ∈ G` forcing `F` to be a preorder on `ω₁^M` with top `∅`. -/
private theorem fsIter_condition_preorder (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F ∈ fsNicePreorders M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hReflG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈
      fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTopG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈
      fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTransG : ∀ ξ η ζ,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
        hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair η ζ ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
        hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair ξ ζ ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
        hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G)) :
    ∃ p_pre ∈ G,
      ∀ (H : Set ZFSet.{u}),
        IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) H → p_pre ∈ H →
        let RH := fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
          (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem P₂.P P₂.le F p ξ η ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
            ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
         t, ht, htP, hrt⟩,
       fun ⟨S, _, hFS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht, htP, hrt⟩⟩
  let PreAt (p : ZFSet.{u}) : Prop :=
    (∀ ξ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F p ξ ξ) ∧
    (∀ ξ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F p ξ ∅) ∧
    (∀ q ∈ P₂.P, P₂.Le q p → ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      ∀ ζ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F q ξ η →
        FSNameMem P₂.P P₂.le F q η ζ → FSNameMem P₂.P P₂.le F q ξ ζ)
  let Dpre := ZFSet.sep (fun p => PreAt p ∨
      (∃ ξ ∈ aleph1In M.carrier, (∀ r ∈ P₂.P, P₂.Le r p → ¬ FSNameMem P₂.P P₂.le F r ξ ξ) ∨
        (∀ r ∈ P₂.P, P₂.Le r p → ¬ FSNameMem P₂.P P₂.le F r ξ ∅)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ∃ ζ ∈ aleph1In M.carrier,
        FSNameMem P₂.P P₂.le F p ξ η ∧ FSNameMem P₂.P P₂.le F p η ζ ∧
        ∀ r ∈ P₂.P, P₂.Le r p → ¬ FSNameMem P₂.P P₂.le F r ξ ζ)) P₂.P
  have hDpreM : Dpre ∈ M.carrier := by
    let m (pI ξI ηI d : ℕ) : ℕ → ℕ
      | 0 => pI | 1 => ξI | 2 => ηI | 3 => 2 + d | 4 => 3 + d | _ => 4 + d
    have hGood : PureDelta0 _ :=
      (PureDelta0.ball 1 (pureDelta0_fsNameMem_P2.reindex (m 1 0 0 1))).and
      ((PureDelta0.ball 1 (pureDelta0_fsNameMem_P2.reindex (m 1 0 6 1))).and
       (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp
         (PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 4
           ((pureDelta0_fsNameMem_P2.reindex (m 3 2 1 4)).imp
            ((pureDelta0_fsNameMem_P2.reindex (m 3 1 0 4)).imp
              (pureDelta0_fsNameMem_P2.reindex (m 3 2 0 4))))))))))
    have hBad1 : PureDelta0 _ :=
      PureDelta0.bex 1 ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
        (pureDelta0_fsNameMem_P2.reindex (m 0 1 1 2)).not)).or
        (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
          (pureDelta0_fsNameMem_P2.reindex (m 0 1 7 2)).not)))
    have hBad2 : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3
        ((pureDelta0_fsNameMem_P2.reindex (m 3 2 1 3)).and
         ((pureDelta0_fsNameMem_P2.reindex (m 3 1 0 3)).and
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 4 7).imp
            (pureDelta0_fsNameMem_P2.reindex (m 0 3 1 4)).not))))))
    have hD1 := (hGood.or (hBad1.or hBad2)).toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, P₂.P, P₂.le, F, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hω1M
        · exact hP2M
        · exact P₂.le_mem
        · exact hFM
        · exact TransitiveModel.empty_mem M.carrier)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, PreAt, ForcingPoset.Le]
      refine or_congr (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
        (hMemIff (ρ 0) ξ ξ hξ hξ).symm)
        (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
          (hMemIff (ρ 0) ξ ∅ hξ h01).symm)
          (forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun ξ => imp_congr_right fun hξ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            forall_congr' fun ζ => imp_congr_right fun hζ =>
            imp_congr (hMemIff q ξ η hξ hη).symm
              (imp_congr (hMemIff q η ζ hη hζ).symm (hMemIff q ξ ζ hξ hζ).symm))))
        (or_congr (exists_congr fun ξ => and_congr_right fun hξ =>
          or_congr (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
            not_congr (hMemIff r ξ ξ hξ hξ).symm)
            (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
              not_congr (hMemIff r ξ ∅ hξ h01).symm))
          (exists_congr fun ξ => and_congr_right fun hξ =>
            exists_congr fun η => and_congr_right fun hη =>
            exists_congr fun ζ => and_congr_right fun hζ =>
            and_congr (hMemIff (ρ 0) ξ η hξ hη).symm (and_congr (hMemIff (ρ 0) η ζ hη hζ).symm
              (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
                not_congr (hMemIff r ξ ζ hξ hζ).symm))))) P₂.P_mem
  have hDpreDense : P₂.IsDense Dpre := by
    intro w hw
    by_cases hP : PreAt w
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl hP⟩, P₂.le_refl w hw⟩
    · simp only [PreAt, not_and_or, not_forall] at hP
      rcases hP with ⟨ξ, hξ, hNot⟩ | ⟨ξ, hξ, hNot⟩ |
          ⟨q, hqP, hqw, ξ, hξ, η, hη, ζ, hζ, h1, h2, hNot⟩
      · simp only [FSNameMem, not_forall, not_exists, not_and] at hNot
        obtain ⟨q, hqP, hqw, hNo⟩ := hNot
        refine ⟨q, ZFSet.mem_sep.mpr
          ⟨hqP, Or.inr (Or.inl ⟨ξ, hξ, Or.inl fun r hrP hrq hMem => ?_⟩)⟩, hqw⟩
        obtain ⟨r', hr'P, hr'r, t, htF, htP, hr't⟩ := hMem r hrP (P₂.le_refl r hrP)
        exact hNo r' hr'P (P₂.le_trans hr'r hrq) t htF htP hr't
      · simp only [FSNameMem, not_forall, not_exists, not_and] at hNot
        obtain ⟨q, hqP, hqw, hNo⟩ := hNot
        refine ⟨q, ZFSet.mem_sep.mpr
          ⟨hqP, Or.inr (Or.inl ⟨ξ, hξ, Or.inr fun r hrP hrq hMem => ?_⟩)⟩, hqw⟩
        obtain ⟨r', hr'P, hr'r, t, htF, htP, hr't⟩ := hMem r hrP (P₂.le_refl r hrP)
        exact hNo r' hr'P (P₂.le_trans hr'r hrq) t htF htP hr't
      · simp only [FSNameMem, not_forall, not_exists, not_and] at hNot
        obtain ⟨q', hq'P, hq'q, hNo⟩ := hNot
        refine ⟨q', ZFSet.mem_sep.mpr ⟨hq'P, Or.inr (Or.inr ⟨ξ, hξ, η, hη, ζ, hζ,
          fsNameMem_of_le (fun _ _ _ h1' h2' => P₂.le_trans h1' h2') hq'q h1,
          fsNameMem_of_le (fun _ _ _ h1' h2' => P₂.le_trans h1' h2') hq'q h2,
          fun r hrP hrq' hMem => ?_⟩)⟩, P₂.le_trans hq'q hqw⟩
        obtain ⟨r', hr'P, hr'r, t, htF, htP, hr't⟩ := hMem r hrP (P₂.le_refl r hrP)
        exact hNo r' hr'P (P₂.le_trans hr'r hrq') t htF htP hr't
  obtain ⟨p_pre, hpPreG, hpPreD⟩ := hG.meets_dense Dpre hDpreM hDpreDense
  have hpPreP : p_pre ∈ P₂.P := hG.toIsFilter.subset hpPreG
  have hPreAt : PreAt p_pre := by
    rcases (ZFSet.mem_sep.mp hpPreD).2 with hOk | ⟨ξ, hξ, hNo | hNo⟩ |
        ⟨ξ, hξ, η, hη, ζ, hζ, h1, h2, hNo⟩
    · exact hOk
    · obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp (hReflG ξ hξ)
      have htK := (mem_genericSet hG.toIsFilter.subset).mp htG
      obtain ⟨r, hrG, hrp, hrt⟩ := hG.toIsFilter.directed hpPreG htK
      exact (hNo r (hG.toIsFilter.subset hrG) hrp (fun w hw hwr =>
        ⟨w, hw, P₂.le_refl w hw, t, htF, hG.toIsFilter.subset htK, P₂.le_trans hwr hrt⟩)).elim
    · obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp (hTopG ξ hξ)
      have htK := (mem_genericSet hG.toIsFilter.subset).mp htG
      obtain ⟨r, hrG, hrp, hrt⟩ := hG.toIsFilter.directed hpPreG htK
      exact (hNo r (hG.toIsFilter.subset hrG) hrp (fun w hw hwr =>
        ⟨w, hw, P₂.le_refl w hw, t, htF, hG.toIsFilter.subset htK, P₂.le_trans hwr hrt⟩)).elim
    · have h1G := (fsNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hξ hη).mp
        h1 G hG hpPreG
      have h2G := (fsNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hη hζ).mp
        h2 G hG hpPreG
      obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp (hTransG ξ η ζ h1G h2G)
      have htK := (mem_genericSet hG.toIsFilter.subset).mp htG
      obtain ⟨r, hrG, hrp, hrt⟩ := hG.toIsFilter.directed hpPreG htK
      exact (hNo r (hG.toIsFilter.subset hrG) hrp (fun w hw hwr =>
        ⟨w, hw, P₂.le_refl w hw, t, htF, hG.toIsFilter.subset htK, P₂.le_trans hwr hrt⟩)).elim
  refine ⟨p_pre, hpPreG, fun H hH hpPreH =>
    ⟨fun ξ hξ => (fsNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hξ hξ).mp
        (hPreAt.1 ξ hξ) H hH hpPreH,
     fun ξ hξ => (fsNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hξ h01).mp
        (hPreAt.2.1 ξ hξ) H hH hpPreH, fun ξ η ζ h1 h2 => ?_⟩⟩
  obtain ⟨hξ, hη, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp h1
  obtain ⟨_, hζ, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp h2
  have ht₁H := (mem_genericSet hH.toIsFilter.subset).mp ht₁G
  have ht₂H := (mem_genericSet hH.toIsFilter.subset).mp ht₂G
  obtain ⟨u, huH, hup, hut₁⟩ := hH.toIsFilter.directed hpPreH ht₁H
  obtain ⟨q, hqH, hqu, hqt₂⟩ := hH.toIsFilter.directed huH ht₂H
  exact (fsNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN
    (hH.toIsFilter.subset hqH) hξ hζ).mp
    (hPreAt.2.2 q (hH.toIsFilter.subset hqH) (P₂.le_trans hqu hup) ξ hξ η hη ζ hζ
      (fun w hw hwq => ⟨w, hw, P₂.le_refl w hw, t₁, ht₁F, hH.toIsFilter.subset ht₁H,
        P₂.le_trans hwq (P₂.le_trans hqu hut₁)⟩)
      (fun w hw hwq => ⟨w, hw, P₂.le_refl w hw, t₂, ht₂F, hH.toIsFilter.subset ht₂H,
        P₂.le_trans hwq hqt₂⟩)) H hH hqH

/-- Helper: definability of the ccc-deciding dense set `Dccc` in `M`. -/
private theorem fsIter_dccc_mem (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F ∈ fsNicePreorders M.carrier) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let C1 (g p : ZFSet.{u}) : Prop :=
      ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, P₂.Le q p →
        ∃ r ∈ P₂.P, P₂.Le r q ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ
    let C2 (g p : ZFSet.{u}) : Prop :=
      ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
        ∀ q ∈ P₂.P, P₂.Le q p → FSInA P₂.P P₂.le g q ξ → FSInA P₂.P P₂.le g q η →
          ∀ r ∈ P₂.P, P₂.Le r q → ∀ ζ ∈ aleph1In M.carrier,
            ¬ (FSNameMem P₂.P P₂.le F r ζ ξ ∧ FSNameMem P₂.P P₂.le F r ζ η)
    ZFSet.sep (fun p =>
      (∀ g ∈ fsCntFuns M.carrier, ∀ q ∈ P₂.P, P₂.Le q p → ¬ (C1 g q ∧ C2 g q)) ∨
      (∃ g ∈ fsCntFuns M.carrier, C1 g p ∧ C2 g p)) P₂.P ∈ M.carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem P₂.P P₂.le F p ξ η ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
            ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
         t, ht, htP, hrt⟩,
       fun ⟨S, _, hFS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht, htP, hrt⟩⟩
  have hInAIff : ∀ g ∈ fsCntFuns M.carrier, ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA P₂.P P₂.le g p ξ ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro g hg p ξ hξ
    have hgFunc := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    simp only [FSInA]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, hrt⟩,
       fun ⟨S, _, hgS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hgFunc).2 _ S _ hgS hgapp) ▸ ht, htP, hrt⟩⟩
  let inA (pI ξI gI d : ℕ) : ℕ → ℕ
    | 0 => pI | 1 => ξI | 2 => gI | 3 => 2 + d | _ => 3 + d
  let memF (pI ξI ηI d : ℕ) : ℕ → ℕ
    | 0 => pI | 1 => ξI | 2 => ηI | 3 => 2 + d | 4 => 3 + d | _ => 4 + d
  have hC1 (gI pI d : ℕ) : PureDelta0 _ :=
    PureDelta0.ball (1 + d) (PureDelta0.ball (3 + d) ((PureDelta0.pair_mem 0 (pI + 2) (5 + d)).imp
      (PureDelta0.bex (4 + d) ((PureDelta0.pair_mem 0 1 (6 + d)).and
        (PureDelta0.bex (4 + d) ((PureDelta0.mem 3 0).and
          (pureDelta0_fsInA_P2.reindex (inA 1 0 (gI + 4) (d + 4)))))))))
  have hC2 (gI pI d : ℕ) : PureDelta0 _ :=
    PureDelta0.ball (1 + d) (PureDelta0.ball (2 + d) ((PureDelta0.eq 1 0).not.imp
      (PureDelta0.ball (4 + d) ((PureDelta0.pair_mem 0 (pI + 3) (6 + d)).imp
        ((pureDelta0_fsInA_P2.reindex (inA 0 2 (gI + 3) (d + 3))).imp
         ((pureDelta0_fsInA_P2.reindex (inA 0 1 (gI + 3) (d + 3))).imp
          (PureDelta0.ball (5 + d) ((PureDelta0.pair_mem 0 1 (7 + d)).imp
            (PureDelta0.ball (5 + d) (((pureDelta0_fsNameMem_P2.reindex (memF 1 0 4 (d + 5))).and
              (pureDelta0_fsNameMem_P2.reindex (memF 1 0 3 (d + 5)))).not))))))))))
  have hBr1 : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
      ((hC1 1 0 2).and (hC2 1 0 2)).not))
  have hBr2 : PureDelta0 _ := PureDelta0.bex 5 ((hC1 0 1 1).and (hC2 0 1 1))
  have hD1 := (hBr1.or hBr2).toDefinable1 (M := M.carrier)
    [aleph1In M.carrier, P₂.P, P₂.le, F, fsCntFuns M.carrier] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact hP2M
      · exact P₂.le_mem
      · exact hFM
      · exact fsCntFuns_mem)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    have hC1Iff (g : ZFSet.{u}) (hg : g ∈ fsCntFuns M.carrier) (p : ZFSet.{u}) :
        (∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le →
          ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧
            ∀ q' ∈ P₂.P, ZFSet.pair q' r ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
              ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) ↔
        ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le →
          ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧
            FSInA P₂.P P₂.le g r ξ :=
      forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q =>
      imp_congr_right fun _ => imp_congr_right fun _ => exists_congr fun r =>
      and_congr_right fun _ => and_congr_right fun _ => exists_congr fun ξ =>
      and_congr_right fun hξ => and_congr_right fun _ => (hInAIff g hg r ξ hξ).symm
    have hC2Iff (g : ZFSet.{u}) (hg : g ∈ fsCntFuns M.carrier) (p : ZFSet.{u}) :
        (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
          ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le →
            (∀ q' ∈ P₂.P, ZFSet.pair q' q ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
              ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) →
            (∀ q' ∈ P₂.P, ZFSet.pair q' q ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
              ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) →
            ∀ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le → ∀ ζ ∈ aleph1In M.carrier,
              ¬ ((∀ q' ∈ P₂.P, ZFSet.pair q' r ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
                    ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ F ∧
                      ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) ∧
                 (∀ q' ∈ P₂.P, ZFSet.pair q' r ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
                    ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ η) S ∈ F ∧
                      ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le))) ↔
        ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
          ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → FSInA P₂.P P₂.le g q ξ → FSInA P₂.P P₂.le g q η →
            ∀ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le → ∀ ζ ∈ aleph1In M.carrier,
              ¬ (FSNameMem P₂.P P₂.le F r ζ ξ ∧ FSNameMem P₂.P P₂.le F r ζ η) :=
      forall_congr' fun ξ => imp_congr_right fun hξ => forall_congr' fun η =>
      imp_congr_right fun hη => imp_congr_right fun _ => forall_congr' fun q =>
      imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr (hInAIff g hg q ξ hξ).symm (imp_congr (hInAIff g hg q η hη).symm
        (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ζ => imp_congr_right fun hζ =>
          not_congr (and_congr (hMemIff r ζ ξ hζ hξ).symm (hMemIff r ζ η hζ hη).symm)))
    exact or_congr (forall_congr' fun g => imp_congr_right fun hg =>
      forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
        not_congr (and_congr (hC1Iff g hg q) (hC2Iff g hg q)))
      (exists_congr fun g => and_congr_right fun hg =>
        and_congr (hC1Iff g hg (ρ 0)) (hC2Iff g hg (ρ 0)))) P₂.P_mem

/-- Helper: `Dγ := { r ∈ P₂ | (∃ ξ > γ, FSInA g r ξ) ∨ r ⊥ p₁ }` lies in `M`. -/
private theorem fsIter_dgamma_mem (M : CTM.{u}) {book g γ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hg : g ∈ fsCntFuns M.carrier) (hγ1 : γ ∈ aleph1In M.carrier)
    (hp₁P : p₁ ∈ fsDomain M.carrier (aleph2In M.carrier)) :
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)
    ZFSet.sep (fun r => (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ) ∨
      (∀ u ∈ P₂.P, ¬ (P₂.Le u r ∧ P₂.Le u p₁))) P₂.P ∈ M.carrier := by
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hgFunc := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA P₂.P P₂.le g p ξ ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    simp only [FSInA]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, hrt⟩,
       fun ⟨S, _, hgS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hgFunc).2 _ S _ hgS hgapp) ▸ ht, htP, hrt⟩⟩
  let inA : ℕ → ℕ | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | _ => 5
  have hRaw : PureDelta0 _ :=
    (PureDelta0.bex 1 ((PureDelta0.mem 6 0).and (pureDelta0_fsInA_P2.reindex inA))).or
    (PureDelta0.ball 3 (((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 7 5)).not))
  have hD1 := hRaw.toDefinable1 (M := M.carrier)
    [aleph1In M.carrier, g, P₂.P, P₂.le, γ, p₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact TransitiveModel.trans fsCntFuns_mem hg
      · exact hP2M
      · exact P₂.le_mem
      · exact TransitiveModel.trans hω1M hγ1
      · exact TransitiveModel.trans hP2M hp₁P)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    exact or_congr (exists_congr fun ξ => and_congr_right fun hξ =>
      and_congr_right fun _ => (hInAIff (ρ 0) ξ hξ).symm) Iff.rfl) P₂.P_mem

/-- Helper: finds a condition `p₁ ∈ G` forcing `F` to satisfy ccc in every `M`-generic `H ∋ p₁`. -/
private theorem fsIter_condition_ccc (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F ∈ fsNicePreorders M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hCCCG : ∀ A ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier,
      A ⊆ aleph1In M.carrier →
      (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
        ¬ (ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
              hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G) ∧
           ZFSet.pair ζ η ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
              hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G))) →
      IsCountableIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier A) :
    ∃ p₁ ∈ G,
      ∀ (H : Set ZFSet.{u})
        (hH : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) H), p₁ ∈ H →
        let RH := fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
          (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
        ∀ A ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier,
          A ⊆ aleph1In M.carrier →
          (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
            ¬ (ZFSet.pair ζ ξ ∈ RH ∧ ZFSet.pair ζ η ∈ RH)) →
          IsCountableIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier A := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  let C1 (g p : ZFSet.{u}) : Prop :=
    ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, P₂.Le q p →
      ∃ r ∈ P₂.P, P₂.Le r q ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ
  let C2 (g p : ZFSet.{u}) : Prop :=
    ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
      ∀ q ∈ P₂.P, P₂.Le q p → FSInA P₂.P P₂.le g q ξ → FSInA P₂.P P₂.le g q η →
        ∀ r ∈ P₂.P, P₂.Le r q → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (FSNameMem P₂.P P₂.le F r ζ ξ ∧ FSNameMem P₂.P P₂.le F r ζ η)
  let Dccc := ZFSet.sep (fun p =>
      (∀ g ∈ fsCntFuns M.carrier, ∀ q ∈ P₂.P, P₂.Le q p → ¬ (C1 g q ∧ C2 g q)) ∨
      (∃ g ∈ fsCntFuns M.carrier, C1 g p ∧ C2 g p)) P₂.P
  have hDcccM : Dccc ∈ M.carrier := fsIter_dccc_mem M hBookM hBookFunc hFN
  have hDcccDense : P₂.IsDense Dccc := by
    intro w hw
    by_cases hBad : ∃ g ∈ fsCntFuns M.carrier, ∃ q ∈ P₂.P, P₂.Le q w ∧ C1 g q ∧ C2 g q
    · obtain ⟨g, hg, q, hqP, hqw, h1, h2⟩ := hBad
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨g, hg, h1, h2⟩⟩, hqw⟩
    · push Not at hBad
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl fun g hg q hqP hqw ⟨h1, h2⟩ =>
        hBad g hg q hqP hqw h1 h2⟩, P₂.le_refl w hw⟩
  obtain ⟨p₁, hp₁G, hp₁D⟩ := hG.meets_dense Dccc hDcccM hDcccDense
  have hp₁P : p₁ ∈ P₂.P := hG.toIsFilter.subset hp₁G
  have hp₁Ok : ∀ g ∈ fsCntFuns M.carrier, ∀ q ∈ P₂.P, P₂.Le q p₁ → ¬ (C1 g q ∧ C2 g q) := by
    rcases (ZFSet.mem_sep.mp hp₁D).2 with hOk | ⟨g, hg, hC1, hC2⟩
    · exact hOk
    · let A := fsEvalSet M.carrier g (genericSet P₂ G)
      have hAM : A ∈ (M.extend P₂ hG).carrier := fsEvalSet_mem_ext (N := (M.extend P₂ hG).carrier)
        (fun _ hx => subset_genericExtension P₂ hG.toIsFilter.one_mem hx) hg
        (genericSet_mem_genericExtension P₂ hG.toIsFilter)
      have hASub : A ⊆ aleph1In M.carrier := fun ξ hξ => (mem_fsEvalSet.mp hξ).1
      have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ := by
        intro γ hγ1
        let Dγ := ZFSet.sep (fun r => (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ) ∨
            (∀ u ∈ P₂.P, ¬ (P₂.Le u r ∧ P₂.Le u p₁))) P₂.P
        have hDγM : Dγ ∈ M.carrier := fsIter_dgamma_mem M hBookM hBookFunc hg hγ1 hp₁P
        have hDγDense : P₂.IsDense Dγ := by
          intro w hw
          by_cases hComp : ∃ q ∈ P₂.P, P₂.Le q w ∧ P₂.Le q p₁
          · obtain ⟨q, hqP, hqw, hqp⟩ := hComp
            obtain ⟨r, hrP, hrq, ξ, hξ1, hγξ, hIn⟩ := hC1 γ hγ1 q hqP hqp
            exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨ξ, hξ1, hγξ, hIn⟩⟩, P₂.le_trans hrq hqw⟩
          · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
              P₂.le_refl w hw⟩
        obtain ⟨r, hrG, hrD⟩ := hG.meets_dense Dγ hDγM hDγDense
        rcases (ZFSet.mem_sep.mp hrD).2 with ⟨ξ, hξ1, hγξ, hIn⟩ | hNo
        · exact ⟨ξ, (fsInA_iff_forall_generic M hBookM hBookFunc hω2Ins hg
            (hG.toIsFilter.subset hrG) hξ1).mp hIn G hG hrG, hγξ⟩
        · obtain ⟨u, huG, hur, hup⟩ := hG.toIsFilter.directed hrG hp₁G
          exact (hNo u (hG.toIsFilter.subset huG) ⟨hur, hup⟩).elim
      have hAnti : ∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet P₂ G) ∧
             ZFSet.pair ζ η ∈ fsEvalRel M.carrier F (genericSet P₂ G)) := by
        intro ξ hξA η hηA hne ζ hζ1 ⟨h1, h2⟩
        obtain ⟨hξ1, t₁, ht₁g, ht₁G⟩ := mem_fsEvalSet.mp hξA
        obtain ⟨hη1, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp hηA
        obtain ⟨_, _, t₃, ht₃F, ht₃G⟩ := mem_fsEvalRel.mp h1
        obtain ⟨_, _, t₄, ht₄F, ht₄G⟩ := mem_fsEvalRel.mp h2
        have ht₁K := (mem_genericSet hG.toIsFilter.subset).mp ht₁G
        have ht₂K := (mem_genericSet hG.toIsFilter.subset).mp ht₂G
        have ht₃K := (mem_genericSet hG.toIsFilter.subset).mp ht₃G
        have ht₄K := (mem_genericSet hG.toIsFilter.subset).mp ht₄G
        obtain ⟨u₁, hu₁G, hu₁p, hu₁t₁⟩ := hG.toIsFilter.directed hp₁G ht₁K
        obtain ⟨u₂, hu₂G, hu₂u₁, hu₂t₂⟩ := hG.toIsFilter.directed hu₁G ht₂K
        obtain ⟨u₃, hu₃G, hu₃u₂, hu₃t₃⟩ := hG.toIsFilter.directed hu₂G ht₃K
        obtain ⟨r, hrG, hru₃, hrt₄⟩ := hG.toIsFilter.directed hu₃G ht₄K
        have hrP := hG.toIsFilter.subset hrG
        exact hC2 ξ hξ1 η hη1 hne r hrP
          (P₂.le_trans hru₃ (P₂.le_trans hu₃u₂ (P₂.le_trans hu₂u₁ hu₁p)))
          (fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₁, ht₁g, hG.toIsFilter.subset ht₁K,
            P₂.le_trans hwr (P₂.le_trans hru₃ (P₂.le_trans hu₃u₂ (P₂.le_trans hu₂u₁ hu₁t₁)))⟩)
          (fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₂, ht₂g, hG.toIsFilter.subset ht₂K,
            P₂.le_trans hwr (P₂.le_trans hru₃ (P₂.le_trans hu₃u₂ hu₂t₂))⟩)
          r hrP (P₂.le_refl r hrP) ζ hζ1
          ⟨fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₃, ht₃F, hG.toIsFilter.subset ht₃K,
             P₂.le_trans hwr (P₂.le_trans hru₃ hu₃t₃)⟩,
           fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₄, ht₄F, hG.toIsFilter.subset ht₄K,
             P₂.le_trans hwr hrt₄⟩⟩
      exact ((unbounded_aleph1_iff_not_isCountableIn_ext M P₂ hCCC₂ hG hAM hASub).mp hUnb
        (hCCCG A hAM hASub hAnti)).elim
  refine ⟨p₁, hp₁G, fun H hH hp₁H A hAM hASub hAAnti => ?_⟩
  by_contra hUnc
  have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ :=
    (unbounded_aleph1_iff_not_isCountableIn_ext M P₂ hCCC₂ hH hAM hASub).mpr hUnc
  obtain ⟨τ, hτM, hτName, hAeq⟩ := hAM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M P₂ hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := P₂))).mp hgFuns
  have hgCnt : g ∈ fsCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₂)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn hP2M).mpr ⟨hSM, hSA.1, hCCC₂ S hSM hSA⟩⟩
  have hAeval : A = fsEvalSet M.carrier g (genericSet P₂ H) := by
    ext ξ; rw [mem_fsEvalSet]
    exact ⟨fun hξA => let ⟨t, htg, htH⟩ := (hgIff ξ (hASub hξA) H hH).mp (hAeq ▸ hξA)
        ⟨hASub hξA, t, htg, (mem_genericSet hH.toIsFilter.subset).mpr htH⟩,
      fun ⟨hξ1, t, htg, htG⟩ => hAeq ▸ (hgIff ξ hξ1 H hH).mpr
        ⟨t, htg, (mem_genericSet hH.toIsFilter.subset).mp htG⟩⟩
  let D := ZFSet.sep (fun p => (C1 g p ∧ C2 g p) ∨
      (∃ γ ∈ aleph1In M.carrier, ∀ r ∈ P₂.P, P₂.Le r p →
        ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ¬ FSInA P₂.P P₂.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ξ ≠ η ∧
        FSInA P₂.P P₂.le g p ξ ∧ FSInA P₂.P P₂.le g p η ∧
        ∃ ζ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F p ζ ξ ∧ FSNameMem P₂.P P₂.le F p ζ η))
    P₂.P
  have hDM : D ∈ M.carrier := fsIter_isCCC_decide_mem hBookM hBookFunc hω2Ins hFN hgCnt
  have hDDense : P₂.IsDense D := by
    intro w hw
    by_cases h1 : C1 g w
    · by_cases h2 : C2 g w
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl ⟨h1, h2⟩⟩, P₂.le_refl w hw⟩
      · simp only [C2, not_forall, not_not] at h2
        obtain ⟨ξ, hξ, η, hη, hne, q, hqP, hqw, hqξ, hqη, r, hrP, hrq, ζ, hζ, hr1, hr2⟩ := h2
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr (Or.inr ⟨ξ, hξ, η, hη, hne,
          fun u hu hur => hqξ u hu (P₂.le_trans hur hrq),
          fun u hu hur => hqη u hu (P₂.le_trans hur hrq), ζ, hζ, hr1, hr2⟩)⟩,
          P₂.le_trans hrq hqw⟩
    · simp only [C1, not_forall, not_exists, not_and] at h1
      obtain ⟨γ, hγ, q, hqP, hqw, hNo⟩ := h1
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr (Or.inl ⟨γ, hγ, fun r hrP hrq ξ hξ hγξ =>
        hNo r hrP hrq ξ hξ hγξ⟩)⟩, hqw⟩
  obtain ⟨q₀, hq₀H, hq₀D⟩ := hH.meets_dense D hDM hDDense
  have hq₀P := hH.toIsFilter.subset hq₀H
  rcases (ZFSet.mem_sep.mp hq₀D).2 with ⟨h1, h2⟩ | ⟨γ, hγ, hFail1⟩ |
      ⟨ξ, hξ, η, hη, hne, hqξ, hqη, ζ, hζ, hq1, hq2⟩
  · obtain ⟨q, hqH, hqq₀, hqp₁⟩ := hH.toIsFilter.directed hq₀H hp₁H
    exact hp₁Ok g hgCnt q (hH.toIsFilter.subset hqH) hqp₁
      ⟨fun γ hγ r hrP hrq => h1 γ hγ r hrP (P₂.le_trans hrq hqq₀),
       fun ξ hξ η hη hne r hrP hrq => h2 ξ hξ η hη hne r hrP (P₂.le_trans hrq hqq₀)⟩
  · obtain ⟨ξ, hξA, hγξ⟩ := hUnb γ hγ
    obtain ⟨hξ1, t, htg, htG⟩ := mem_fsEvalSet.mp (hAeval ▸ hξA)
    have htH := (mem_genericSet hH.toIsFilter.subset).mp htG
    obtain ⟨r, hrH, hrq₀, hrt⟩ := hH.toIsFilter.directed hq₀H htH
    exact hFail1 r (hH.toIsFilter.subset hrH) hrq₀ ξ hξ1 hγξ
      (fun u huP hur => ⟨u, huP, P₂.le_refl u huP, t, htg, hH.toIsFilter.subset htH,
        P₂.le_trans hur hrt⟩)
  · exact hAAnti ξ (hAeval.symm ▸ (fsInA_iff_forall_generic M hBookM hBookFunc hω2Ins hgCnt
        hq₀P hξ).mp hqξ H hH hq₀H)
      η (hAeval.symm ▸ (fsInA_iff_forall_generic M hBookM hBookFunc hω2Ins hgCnt
        hq₀P hη).mp hqη H hH hq₀H) hne ζ hζ
      ⟨(fsNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hq₀P hζ hξ).mp hq1 H hH hq₀H,
       (fsNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hq₀P hζ hη).mp hq2 H hH hq₀H⟩

/-- Given `F ∈ fsNicePreorders M` whose evaluation at `G` on `P₂` is a ccc preorder on `ω₁^M` with
top `∅` in `M[G]`, there exists a condition `p₁ ∈ G` that forces `F` to be a ccc preorder on `ω₁^M`
with top `∅` in every `M`-generic extension `M[H]` containing `p₁`. -/
private theorem fsIter_condition_ccc_preorder (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F ∈ fsNicePreorders M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hReflG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈
      fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTopG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈
      fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTransG : ∀ ξ η ζ,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
        hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair η ζ ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
        hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair ξ ζ ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
        hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G))
    (hCCCG : ∀ A ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier,
      A ⊆ aleph1In M.carrier →
      (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
        ¬ (ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
              hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G) ∧
           ZFSet.pair ζ η ∈ fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM
              hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G))) →
      IsCountableIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier A) :
    ∃ p₁ ∈ G,
      ∀ (H : Set ZFSet.{u})
        (hH : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) H), p₁ ∈ H →
        let RH := fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
          (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
        (∀ A ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier,
          A ⊆ aleph1In M.carrier →
          (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
            ¬ (ZFSet.pair ζ ξ ∈ RH ∧ ZFSet.pair ζ η ∈ RH)) →
          IsCountableIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier A) := by
  obtain ⟨p_pre, hpPreG, hPre⟩ :=
    fsIter_condition_preorder M hBookM hBookFunc hFN hG hReflG hTopG hTransG
  obtain ⟨p_ccc, hpCccG, hCcc⟩ := fsIter_condition_ccc M hBookM hBookFunc hFN hG hCCCG
  obtain ⟨p₁, hp₁G, hp₁Pre, hp₁Ccc⟩ := hG.toIsFilter.directed hpPreG hpCccG
  refine ⟨p₁, hp₁G, fun H hH hp₁H => ?_⟩
  have h1 := hPre H hH (hH.toIsFilter.upward hp₁H (hG.toIsFilter.subset hpPreG) hp₁Pre)
  exact ⟨h1.1, h1.2.1, h1.2.2,
    hCcc H hH (hH.toIsFilter.upward hp₁H (hG.toIsFilter.subset hpCccG) hp₁Ccc)⟩

/-- Helper: builds the conditioned nice preorder `F'(z) := F_le(z) ∪ Anot` with its evaluation
dichotomy (`p₁ ∈ K → F' = F_le` and `p₁ ∉ K → F' = ω₁ × ω₁`) at every stage `α ≥ α₃`. -/
private theorem fsIter_conditioned_build (M : CTM.{u}) {book F_le α₃ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F_le ∈ fsNicePreorders M.carrier)
    (hα₃2 : α₃ ∈ aleph2In M.carrier) (hp₁ : p₁ ∈ fsDomain M.carrier α₃) :
    ∃ F' ∈ fsNicePreorders M.carrier,
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier), α₃ ⊆ α →
        ∀ (K : Set ZFSet.{u}),
          IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K →
          (p₁ ∈ K →
            fsEvalRel M.carrier F' (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
              (ZFSet.mem_insert_of_mem _ hα2)) K) =
            fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
              (ZFSet.mem_insert_of_mem _ hα2)) K)) ∧
          (p₁ ∉ K →
            fsEvalRel M.carrier F' (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
              (ZFSet.mem_insert_of_mem _ hα2)) K) =
            ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let P₃ := fsIterPoset M.carrier book hBookM hBookFunc α₃ (ZFSet.mem_insert_of_mem _ hα₃2)
  have hCCC₃ : HasCCC M.carrier P₃ := fsIter_hasCCC M hBookM hBookFunc _ _
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα₃2 hγ
  have hp₁M : p₁ ∈ M.carrier := TransitiveModel.trans P₃.P_mem hp₁
  let Snot := ZFSet.sep (fun q => ∀ u ∈ P₃.P, ¬ (P₃.Le u q ∧ P₃.Le u p₁)) P₃.P
  have hSnotM : Snot ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 1, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 2 ∧ ZFSet.pair u (ρ 3) ∈ ρ 2)) :=
      PureDelta0.ball 1 (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3)).not)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [P₃.P, P₃.le, p₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact P₃.P_mem
      · exact P₃.le_mem
      · exact hp₁M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) P₃.P_mem
  obtain ⟨Anot, hAnotAnt, hAnotSub, hAnotMax⟩ :=
    exists_max_antichain_in_subset P₃ hSnotM ZFSet.sep_subset
  obtain ⟨hAnotM, hAnotA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₃)).mp hAnotAnt
  have hAnotCnt : IsCountableIn M.carrier Anot := hCCC₃ Anot hAnotM hAnotA
  have hFM : F_le ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  let F' := ZFSet.sep (fun pr => ∃ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∃ T ∈ cntSubsetsIn M.carrier P₂.P, pr = ZFSet.pair z T ∧
      ∃ S ∈ ran F_le, ZFSet.pair z S ∈ F_le ∧
        (∀ t ∈ T, t ∈ S ∨ t ∈ Anot) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ Anot, t ∈ T))
    (ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier P₂.P))
  have hF'M : F' ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair z T ∧
          ∃ S ∈ ran (ρ 3), ZFSet.pair z S ∈ ρ 3 ∧
            (∀ t ∈ T, t ∈ S ∨ t ∈ ρ 4) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ ρ 4, t ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).or (PureDelta0.mem 0 8))).and
           ((PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
            (PureDelta0.ball 7 (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
       cntSubsetsIn M.carrier P₂.P, F_le, Anot] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.prod_mem hω1M hω1M
        · exact cntSubsetsIn_mem hP2M
        · exact hFM
        · exact hAnotM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M) (cntSubsetsIn_mem hP2M))
  have hF'Func : ZFSet.IsFunc (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier P₂.P) F' := by
    refine ⟨ZFSet.sep_subset, fun z hz => ?_⟩
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ :=
      (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M.carrier P₂.P :=
      (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht => by
        rcases ZFSet.mem_union.mp ht with h | h
        · exact hSSub h
        · exact fsDomain_mono hα₃M hω2M hα₃Sub (hAnotA.1 h),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    refine ⟨apply F_le z ∪ Anot, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩,
      z, hz, _, hTCnt, rfl, apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp,
      fun t ht => ZFSet.mem_union.mp ht,
      fun t ht => ZFSet.mem_union.mpr (Or.inl ht),
      fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩, fun T' hT' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, S', _, hzS', h1, h2, h3⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hSEq : S' = apply F_le z := (isFunction_of_isFunc hFFunc).2 z S' _ hzS' hFapp
    subst hSEq
    ext t; rw [ZFSet.mem_union]
    exact ⟨fun ht => h1 t ht, fun h => h.elim (h2 t) (h3 t)⟩
  have hF'N : F' ∈ fsNicePreorders M.carrier :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M) (cntSubsetsIn_mem hP2M)).mpr
      ⟨hF'M, hF'Func⟩
  have hF'App : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      apply F' z = apply F_le z ∪ Anot := by
    intro z hz
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ :=
      (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M.carrier P₂.P :=
      (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht => by
        rcases ZFSet.mem_union.mp ht with h | h
        · exact hSSub h
        · exact fsDomain_mono hα₃M hω2M hα₃Sub (hAnotA.1 h),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hF'Func)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩,
        z, hz, _, hTCnt, rfl, apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp,
        fun t ht => ZFSet.mem_union.mp ht,
        fun t ht => ZFSet.mem_union.mpr (Or.inl ht),
        fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩)
  refine ⟨F', hF'N, fun α hα2 h3α K hK => ?_⟩
  let hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let h3Ins := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα₃2
  have hK₃ : IsGeneric P₃ { p | p ∈ K ∧ p ∈ fsDomain M.carrier α₃ } :=
    fsIter_generic_restrict hBookM hBookFunc hαIns h3Ins h3α hK
  constructor
  · intro hp₁K
    have hNoAnot : ∀ s ∈ Anot, s ∉ K := fun s hsAnot hsK => by
      obtain ⟨u, huK₃, hus, hup₁⟩ := hK₃.toIsFilter.directed ⟨hsK, hAnotA.1 hsAnot⟩ ⟨hp₁K, hp₁⟩
      exact (ZFSet.mem_sep.mp (hAnotSub hsAnot)).2 u (hK₃.toIsFilter.subset huK₃) ⟨hus, hup₁⟩
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => ?_
    rw [hF'App z hz]
    exact ⟨fun ⟨t, ht, htG⟩ => by
        rcases ZFSet.mem_union.mp ht with h | h
        · exact ⟨t, h, htG⟩
        · exact (hNoAnot t h ((mem_genericSet hK.toIsFilter.subset).mp htG)).elim,
      fun ⟨t, ht, htG⟩ => ⟨t, ZFSet.mem_union.mpr (Or.inl ht), htG⟩⟩
  · intro hp₁Not
    let Ddec := ZFSet.sep (fun q => P₃.Le q p₁ ∨ ∃ s ∈ Anot, P₃.Le q s) P₃.P
    have hDdecM : Ddec ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨ ∃ s ∈ ρ 3, ZFSet.pair (ρ 0) s ∈ ρ 2) :=
        (PureDelta0.pair_mem 0 1 2).or (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 3))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [p₁, P₃.le, Anot] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hp₁M
        · exact P₃.le_mem
        · exact hAnotM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) P₃.P_mem
    have hDdecDense : P₃.IsDense Ddec := by
      intro w hw
      by_cases hComp : ∃ u ∈ P₃.P, P₃.Le u w ∧ P₃.Le u p₁
      · obtain ⟨u, huP, huw, hup₁⟩ := hComp
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl hup₁⟩, huw⟩
      · have hwSnot : w ∈ Snot :=
          ZFSet.mem_sep.mpr ⟨hw, fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩
        obtain ⟨s, hsAnot, u, huP, huw, hus⟩ := hAnotMax w hwSnot
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨s, hsAnot, hus⟩⟩, huw⟩
    obtain ⟨q, hqK₃, hqD⟩ := hK₃.meets_dense Ddec hDdecM hDdecDense
    have ⟨s, hsAnot, hsK⟩ : ∃ s ∈ Anot, s ∈ K := by
      rcases (ZFSet.mem_sep.mp hqD).2 with hqp₁ | ⟨s, hsAnot, hqs⟩
      · exact (hp₁Not (hK₃.toIsFilter.upward hqK₃ hp₁ hqp₁).1).elim
      · exact ⟨s, hsAnot, (hK₃.toIsFilter.upward hqK₃ (hAnotA.1 hsAnot) hqs).1⟩
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    exact ⟨And.left, fun hz => ⟨hz, s, hF'App z hz ▸ ZFSet.mem_union.mpr (Or.inr hsAnot),
      (mem_genericSet hK.toIsFilter.subset).mpr hsK⟩⟩

/-- Conditioning a nice preorder `F_le` (supported below `α₂`) on `p₁ ∈ fsDomain M α₃` (`α₂ ⊆ α₃`):
returns `F' ∈ fsNicePreorders M` such that at every stage `α ∈ ω₂^M` with `α₃ ⊆ α`,
`FSStageGood M α (fsIterLe book α) F'` holds AND for any `M`-generic `K` on `P_α` with `p₁ ∈ K`,
`fsEvalRel M F' (genericSet P_α K) = fsEvalRel M F_le (genericSet P_α K)`. -/
private theorem fsIter_conditioned_stageGood (M : CTM.{u}) {book F_le α₂ α₃ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F_le ∈ fsNicePreorders M.carrier)
    (hα₂2 : α₂ ∈ aleph2In M.carrier) (hα₃2 : α₃ ∈ aleph2In M.carrier) (h23 : α₂ ⊆ α₃)
    (hSupp : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply F_le z, t ∈ fsDomain M.carrier α₂)
    (hp₁ : p₁ ∈ fsDomain M.carrier α₃)
    (hp₁Forces : ∀ (H : Set ZFSet.{u})
      (hH : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) H), p₁ ∈ H →
      let RH := fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
      (∀ A ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) hH).carrier,
        A ⊆ aleph1In M.carrier →
        (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (ZFSet.pair ζ ξ ∈ RH ∧ ZFSet.pair ζ η ∈ RH)) →
        IsCountableIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) hH).carrier A)) :
    ∃ F' ∈ fsNicePreorders M.carrier,
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier), α₃ ⊆ α →
        FSStageGood M.carrier α (fsIterLe M.carrier book α) F' ∧
        ∀ (K : Set ZFSet.{u}),
          IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K → p₁ ∈ K →
          fsEvalRel M.carrier F' (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
          fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc _ hω2Ins
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hα₂M : α₂ ∈ M.carrier := TransitiveModel.trans hω2M hα₂2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα₃2 hγ
  obtain ⟨F', hF'N, hDich⟩ := fsIter_conditioned_build M hBookM hBookFunc hFN hα₃2 hp₁
  refine ⟨F', hF'N, fun α hα2 h3α => ?_⟩
  let hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  have hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F' := by
    rw [fsIter_isPreorder_iff M hBookM hBookFunc hαIns hF'N]
    intro K hK
    by_cases hp₁K : p₁ ∈ K
    · rw [(hDich α hα2 h3α K hK).1 hp₁K]
      have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
      obtain ⟨K', hK', hp₁K', hInter⟩ := fsIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
        hαSub hK (fsDomain_mono hα₃M hω2M hα₃Sub hp₁)
        (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
      have hRelEq : fsEvalRel M.carrier F_le (genericSet Pα K) =
          fsEvalRel M.carrier F_le (genericSet P₂ K') := by
        ext z; simp only [fsEvalRel, ZFSet.mem_sep]
        refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
        rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
        have htPα : t ∈ fsDomain M.carrier α :=
          fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSupp z hz t ht)
        exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
      rw [hRelEq]
      exact ⟨(hp₁Forces K' hK' hp₁K').1, (hp₁Forces K' hK' hp₁K').2.1,
        (hp₁Forces K' hK' hp₁K').2.2.1⟩
    · rw [(hDich α hα2 h3α K hK).2 hp₁K]
      have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
        omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
      exact ⟨fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
        fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, h01⟩,
        fun ξ η ζ h1 h2 => ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp h1).1, (ZFSet.pair_mem_prod.mp h2).2⟩⟩
  refine ⟨⟨hPre,
    (fsIter_isCCC_iff M hBookM hBookFunc hαIns hF'N hPre hCCCα).mpr fun K hK A hAM hAnti => ?_⟩,
    fun K hK hp₁K => (hDich α hα2 h3α K hK).1 hp₁K⟩
  by_cases hp₁K : p₁ ∈ K
  · have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
    obtain ⟨K', hK', hp₁K', hInter⟩ := fsIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
      hαSub hK (fsDomain_mono hα₃M hω2M hα₃Sub hp₁)
      (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
    have hRelEq : fsEvalRel M.carrier F' (genericSet Pα K) =
        fsEvalRel M.carrier F_le (genericSet P₂ K') := by
      rw [(hDich α hα2 h3α K hK).1 hp₁K]
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
      rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
      have htPα : t ∈ fsDomain M.carrier α :=
        fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSupp z hz t ht)
      exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
    have hAM' : A ∈ (M.extend P₂ hK').carrier :=
      fsIter_extend_subset hBookM hBookFunc hω2Ins hαIns hαSub hK hK' hInter hAM
    have hCntK' : IsCountableIn (M.extend P₂ hK').carrier A :=
      (hp₁Forces K' hK' hp₁K').2.2.2 A hAM' hAnti.1 fun ξ hξ η hη hne ζ hζ ⟨h1, h2⟩ =>
        hAnti.2 ξ hξ η hη hne ⟨ζ, hζ,
          (show ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hRelEq]; exact h1),
          (show ZFSet.pair ζ η ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hRelEq]; exact h2)⟩
    by_contra hUnc
    have hUnb := (unbounded_aleph1_iff_not_isCountableIn_ext M Pα hCCCα hK hAM hAnti.1).mpr hUnc
    exact (unbounded_aleph1_iff_not_isCountableIn_ext M P₂ hCCC₂ hK' hAM' hAnti.1).mp hUnb hCntK'
  · have hFull := (hDich α hα2 h3α K hK).2 hp₁K
    have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
    by_cases hNe : ∃ ξ₀, ξ₀ ∈ A
    · obtain ⟨ξ₀, hξ₀A⟩ := hNe
      have hSub : A ⊆ {ξ₀} := fun ξ hξA => ZFSet.mem_singleton.mpr (by
        by_contra hne
        exact hAnti.2 ξ hξA ξ₀ hξ₀A hne ⟨∅, h01,
          (show ZFSet.pair ∅ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hFull]; exact ZFSet.pair_mem_prod.mpr ⟨h01, hAnti.1 hξA⟩),
          (show ZFSet.pair ∅ ξ₀ ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hFull]; exact ZFSet.pair_mem_prod.mpr ⟨h01, hAnti.1 hξ₀A⟩)⟩)
      exact isCountableIn_of_subset hAM
        (TransitiveModel.singleton_mem (TransitiveModel.trans hAM hξ₀A)) hSub
        (isCountableIn_singleton (TransitiveModel.trans hAM hξ₀A))
    · push Not at hNe
      exact isCountableIn_of_subset hAM (TransitiveModel.empty_mem _)
        (fun ξ hξ => (hNe ξ hξ).elim) isCountableIn_empty

/-- Helper: for any `α ∈ ω₂^M`, every `M`-generic `G` on `P₂` contains some `p` with `α ∈ dom p`. -/
private theorem fsIter_exists_dom_mem (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hαIns2 : insert α α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ∃ p ∈ G, α ∈ dom p := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  let D0 := ZFSet.sep (fun p => α ∈ dom p) P₂.P
  have hD0M : D0 ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [α]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) P₂.P_mem
  have hD0Dense : P₂.IsDense D0 := by
    intro w hw
    by_cases hαw : α ∈ dom w
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, hαw⟩, P₂.le_refl w hw⟩
    · have hwα : restrict w α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hw
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hwα
      let q := insert (ZFSet.pair α ∅) (restrict w α)
      have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.empty_mem M.carrier)) huM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h01⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (huSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, ∅, h⟩) (huFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
            · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
        have hdom : dom q = insert α (dom (restrict w α)) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨∅, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
      have hRestrEq : restrict w (insert α α) = restrict w α := by
        ext z; simp only [mem_restrict]
        refine ⟨fun ⟨hzw, γ, hγ1, ζ, hE⟩ => ?_,
          fun ⟨hzw, γ, hγα, ζ, hE⟩ => ⟨hzw, γ, ZFSet.mem_insert_of_mem _ hγα, ζ, hE⟩⟩
        rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
        · exact (hαw (mem_dom.mpr ⟨ζ, hE ▸ hzw⟩)).elim
        · exact ⟨hzw, γ, hγα, ζ, hE⟩
      have hqLe : ZFSet.pair q (restrict w (insert α α)) ∈
          fsIterLe M.carrier book (insert α α) := by
        rw [hRestrEq, mem_fsIterLe_iff hα1Sub hα1M]
        have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
        have hRestrQ : restrict q α = restrict w α := by
          ext z; constructor
          · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
            rcases ZFSet.mem_insert_iff.mp hzq with hE | hzu
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.mem_irrefl γ hγα).elim
            · exact hzu
          · intro hzu; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγα, ζ, rfl⟩
        refine ⟨hqPα1, fsDomain_mono hαM hα1M hαSubα1 hwα,
          fun γ hγ => let ⟨ζ, h⟩ := mem_dom.mp hγ
            mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩, fun γ hγ hG' => ?_⟩
        have hγα := (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).2
        have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_aleph2In.mem hα2).isTransitive _ hγα hδ
        have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγ
          mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
        rw [← restrict_restrict_of_subset hγSubα, hRestrQ, ← apply_restrict hqFn hγq hγα, hRestrQ]
        exact ((mem_fsIterLe_iff hαSub hαM).mp (Pα.le_refl _ hwα)).2.2.2 γ hγ hG'
      obtain ⟨hrP₂, _, _, hrw⟩ :=
        fsIter_compat_of_le_restrict hω2Ins hα1Ins hα1Sub hw hqPα1 hqLe
      exact ⟨q ∪ (w \ restrict w (insert α α)), ZFSet.mem_sep.mpr ⟨hrP₂,
        mem_dom.mpr ⟨∅, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _))⟩⟩, hrw⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D0 hD0M hD0Dense
  exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩

/-- Helper: the stage-`α` filter `H := { apply p α | p ∈ G ∧ α ∈ dom p } ∈ M[G]` is a filter on
`(ω₁^M, R_α, ∅)`. -/
private theorem fsIter_stage_filter_basic (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    H ∈ (M.extend P₂ hG).carrier ∧ H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ p ∈ G, restrict p α ∈ Gα) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ aleph2In M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α.rank < (aleph2In M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
        isOrdinal_aleph2In.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_aleph2In.toZFSet_rank_eq, ← (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hFαN : apply book α ∈ fsNicePreorders M.carrier :=
    (ZFSet.pair_mem_prod.mp (hBookFunc.1 (pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hα2)))).2
  let MG := (M.extend P₂ hG).carrier
  let GSet := genericSet P₂ G
  let H := ZFSet.sep (fun ξ => ∃ p ∈ GSet, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  have hHM : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair (ρ 2) (ρ 0) ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)
    have hD1 := hRaw.toDefinable1 (M := MG) [GSet, α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact genericSet_mem_genericExtension P₂ hG.toIsFilter
      · exact subset_genericExtension P₂ hG.toIsFilter.one_mem hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension P₂ hG.toIsFilter.one_mem hω1M)
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  have hRestrGα : ∀ p ∈ G, restrict p α ∈ Gα := by
    intro p hpG
    have hpP₂ := hG.toIsFilter.subset hpG
    have hrα : restrict p α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hpP₂
    have hple : P₂.Le p (restrict p α) := by
      rw [ForcingPoset.Le]
      change ZFSet.pair p (restrict p α) ∈ fsIterLe M.carrier book (aleph2In M.carrier)
      rw [mem_fsIterLe_iff (fun _ h => h) hω2M]
      refine ⟨hpP₂, fsDomain_mono hαM hω2M hαSub hrα,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hG' => ?_⟩
      obtain ⟨hγp, hγα⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hω2M).mp hpP₂).2.2.1 hγp hγα]
      exact ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl p hpP₂)).2.2.2 γ hγp hG'
    exact ⟨hG.toIsFilter.upward hpG (fsDomain_mono hαM hω2M hαSub hrα) hple, hrα⟩
  have hUp : ∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) → η ∈ H := by
    intro ξ hξH η hη1 hξη
    obtain ⟨hξ1, p, hpG, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨_, _, t, htF, htGα⟩ := mem_fsEvalRel.mp hξη
    have htGα' : t ∈ Gα := (mem_genericSet hGα.toIsFilter.subset).mp htGα
    obtain ⟨v, hvG, hvp, hvt⟩ := hG.toIsFilter.directed hpG htGα'.1
    have hvP₂ := hG.toIsFilter.subset hvG
    have hvα : restrict v α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hvP₂
    have hvαt : Pα.Le (restrict v α) t := by
      have h1 := fsIter_le_restrict hω2Ins hαIns hαSub hvt
      rwa [restrict_eq_self_of_mem_fsDomain hαM htGα'.2] at h1
    let q := insert (ZFSet.pair α η) (restrict v α)
    have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hvα
      refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
        (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) huM,
        fun z hz => by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
          · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩
          · obtain ⟨γ, hγ, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩,
        ⟨fun z hz => by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
          · exact ⟨α, η, rfl⟩
          · exact huFn.1 z hzu,
         fun γ ζ₁ ζ₂ h1 h2 => by
          rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
            rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
          · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
          · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
      have hdomQ : dom q = insert α (dom (restrict v α)) := by
        ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
        exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
            (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
          fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
            (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
      rw [hdomQ]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
    have hvq : P₂.Le v q := by
      rw [ForcingPoset.Le]; change ZFSet.pair v q ∈ fsIterLe M.carrier book (aleph2In M.carrier)
      rw [mem_fsIterLe_iff (fun _ h => h) hω2M]
      have hαp : α ∈ dom p := mem_dom.mpr ⟨ξ, hαξ⟩
      have hvp' := (mem_fsIterLe_iff (fun _ h => h) hω2M).mp hvp
      have hαv : α ∈ dom v := hvp'.2.2.1 hαp
      have hvFn := ((mem_fsDomain hω2M).mp hvP₂).2.2.1
      have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
      refine ⟨hvP₂, fsDomain_mono hα1M hω2M hα1Sub hqPα1, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · exact (ZFSet.pair_inj.mp hEq).1 ▸ hαv
        · exact (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          rw [apply_eq_of_mem hqFn (ZFSet.mem_insert _ _)]
          have h1 := hvp'.2.2.2 γ hαp hGood
          rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαξ] at h1
          have hvζ1 : apply v γ ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp
            (((mem_fsDomain hω2M).mp hvP₂).2.1 (pair_apply_mem hvFn hαv))).2
          exact hGood.1.2.2 (restrict v γ) hvα (apply v γ) hvζ1 ξ hξ1 η hη1 h1
            (fun w hw hwv => ⟨w, hw, Pα.le_refl w hw, t, htF, htGα'.2, Pα.le_trans hwv hvαt⟩)
        · have hγv : γ ∈ dom v := (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
          have hAppQ : apply q γ = apply v γ := by
            rw [apply_eq_of_mem hqFn hγζ, apply_eq_of_mem hvFn (mem_restrict.mp hzu).1]
          rw [hAppQ]
          exact ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl v hvP₂)).2.2.2 γ hγv hG'
    exact (hMemH η).mpr ⟨hη1, q,
      hG.toIsFilter.upward hvG (fsDomain_mono hα1M hω2M hα1Sub hqPα1) hvq, ZFSet.mem_insert _ _⟩
  have h0H : (∅ : ZFSet.{u}) ∈ H := by
    obtain ⟨p, hpG, hαp⟩ := fsIter_exists_dom_mem M hBookM hBookFunc hα2 hαIns2 hG
    have hξp := pair_apply_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαp
    have hξ1 : apply p α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.1 hξp)).2
    exact hUp (apply p α) ((hMemH _).mpr ⟨hξ1, p, hpG, hξp⟩) ∅ h01
      ((fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN Pα.one_mem_P hξ1 h01).mp
        (hGood.1.2.1 (apply p α) hξ1) Gα hGα hGα.toIsFilter.one_mem)
  have hDir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H,
      ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) ∧
      ZFSet.pair ζ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) := by
    intro ξ hξH η hηH
    obtain ⟨hξ1, p₁, hp₁G, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨hη1, p₂, hp₂G, hαη⟩ := (hMemH η).mp hηH
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.toIsFilter.directed hp₁G hp₂G
    have hrP₂ := hG.toIsFilter.subset hrG
    have hαp₁ : α ∈ dom p₁ := mem_dom.mpr ⟨ξ, hαξ⟩
    have hαp₂ : α ∈ dom p₂ := mem_dom.mpr ⟨η, hαη⟩
    have hαr : α ∈ dom r := ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.1 hαp₁
    have hζr := pair_apply_mem ((mem_fsDomain hω2M).mp hrP₂).2.2.1 hαr
    have hζ1 : apply r α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hrP₂).2.1 hζr)).2
    have hrαG : restrict r α ∈ Gα := hRestrGα r hrG
    have h1 := ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.2 α hαp₁ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₁G)).2.2.1 hαξ] at h1
    have h2 := ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp hrp₂).2.2.2 α hαp₂ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₂G)).2.2.1 hαη] at h2
    exact ⟨apply r α, (hMemH _).mpr ⟨hζ1, r, hrG, hζr⟩,
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hξ1).mp h1 Gα hGα hrαG,
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hη1).mp h2 Gα hGα hrαG⟩
  exact ⟨hHM, ZFSet.sep_subset, h0H, hUp, hDir, hRestrGα⟩

/-- Helper: definability in `M` of the stage-`(α+1)` dense set `UD` deciding membership in `g`. -/
private theorem fsIter_stage_ud_mem (M : CTM.{u}) {book α g : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hαIns2 : insert α α ∈ aleph2In M.carrier)
    (hgCnt : g ∈ fsCntFuns M.carrier) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α)
      (ZFSet.mem_insert_of_mem _ hαIns2)
    ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
  let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α)
    (ZFSet.mem_insert_of_mem _ hαIns2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have hFαN : apply book α ∈ fsNicePreorders M.carrier :=
    (ZFSet.pair_mem_prod.mp (hBookFunc.1 (pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hα2)))).2
  have hgM : g ∈ M.carrier := TransitiveModel.trans fsCntFuns_mem hgCnt
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  have hRestrQ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ ∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) ∧
      (∀ z ∈ ρ 1, (∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
      (PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 1 ((PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  let inA1 : ℕ → ℕ | 0 => 3 | 1 => 4 | 2 => 6 | 3 => 1 | 4 => 0 | _ => 8
  let inA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 8 | 3 => 1 | 4 => 0 | _ => 10
  let memF2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 1 | 4 => 0 | 5 => 2 | _ => 10
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 6 ((hDomSub 0 2).and (hRestrQ.and
      ((PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 2).and (pureDelta0_fsInA.reindex inA1))).or
       (PureDelta0.bex 6 (PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 2 5).imp
         (PureDelta0.ball 8 (((pureDelta0_fsNameMem.reindex memF2).and
           (pureDelta0_fsInA.reindex inA2)).not)))))))))
  have hD1 := hRaw.toDefinable1 (M := M.carrier)
    [α, Pα.le, apply book α, g, aleph1In M.carrier, P₂.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact TransitiveModel.trans fsNicePreorders_mem hFαN
      · exact hgM
      · exact hω1M
      · exact P₂.P_mem)
  have hFαFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem P₂.P_mem)).mp hFαN).2
  have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mp hgCnt).2
  have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ P₂.P ∧ dom x ⊆ α :=
    fun x => mem_fsDomain_iff_dom_subset hαM hω2M hαSub
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem Pα.P Pα.le (apply book α) p ξ η ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran (apply book α), ZFSet.pair (ZFSet.pair ξ η) S ∈ apply book α ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFαFunc)
      ((dom_eq_of_isFunc hFαFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply (apply book α) (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFαFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA Pα.P Pα.le g p ξ ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
      ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hEqUD : ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P =
      ZFSet.sep (fun q =>
        ∃ q' ∈ P₂.P, dom q' ⊆ α ∧
          ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
           (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ∧
          ((∃ ζ ∈ aleph1In M.carrier, ZFSet.pair α ζ ∈ q ∧ FSInA Pα.P Pα.le g q' ζ) ∨
           (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r q' → ∀ η ∈ aleph1In M.carrier,
             ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η)))) Pα1.P := by
    ext q; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hqP => ?_
    have hRestrSpec : ∀ q',
        ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
         (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ↔
        q' = restrict q α := fun q' =>
      ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z =>
        ⟨fun hz => let ⟨hzq, γ, hγα, η, _, hzeq⟩ := h1 z hz
          mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩,
         fun hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          h2 _ hzq ⟨γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩⟩,
       fun h => h ▸ ⟨fun z hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          ⟨hzq, γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩,
        fun z hzq ⟨γ, hγα, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩⟩⟩
    constructor
    · intro h
      have hrP₂ := (hDomIff _).mp (restrict_mem_fsDomain hα1M hαM hαSubα1 hqP)
      refine ⟨restrict q α, hrP₂.1, hrP₂.2, (hRestrSpec _).mpr rfl, ?_⟩
      rcases h with ⟨hαq, hInA⟩ | h2
      · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαq
        exact Or.inl ⟨apply q α,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 hαζ)).2, hαζ, hInA⟩
      · exact Or.inr h2
    · rintro ⟨q', _, _, hR, ⟨ζ, _, hαζ, hInA⟩ | h2⟩
      · rw [(hRestrSpec q').mp hR] at hInA
        have hApp := apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαζ
        exact Or.inl ⟨mem_dom.mpr ⟨ζ, hαζ⟩, hApp.symm ▸ hInA⟩
      · rw [(hRestrSpec q').mp hR] at h2; exact Or.inr h2
  change ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier
  rw [hEqUD]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    refine exists_congr fun q' => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => or_congr
        (exists_congr fun ζ => and_congr_right fun hζ => and_congr_right fun _ =>
          (hInAIff q' ζ hζ).symm)
        (exists_congr fun ξ => and_congr_right fun hξ => forall_congr' fun r => by
          rw [hDomIff, and_imp]
          exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            not_congr (and_congr (hMemIff r η ξ hη hξ).symm (hInAIff r η hη).symm))) Pα1.P_mem

/-- At any good stage `α ∈ ω₂^M`, the stage-`α` generic filter
`H_α := { apply p α | p ∈ G ∧ α ∈ dom p } ∈ M[G]` is a filter on `fsStagePoset G_α` meeting every
dense subset `D ∈ M[G_α]`. -/
private theorem fsIter_stage_generic_filter (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    ∃ H ∈ (M.extend P₂ hG).carrier, H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ D ∈ (M.extend Pα (fsIter_generic_restrict hBookM hBookFunc hω2Ins
          (ZFSet.mem_insert_of_mem _ hα2)
          (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG)).carrier,
        (∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα) →
        ∃ ξ ∈ H, ξ ∈ D) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ aleph2In M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α.rank < (aleph2In M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
        isOrdinal_aleph2In.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_aleph2In.toZFSet_rank_eq, ← (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hGα1 : IsGeneric Pα1 Gα1 := fsIter_generic_restrict hBookM hBookFunc hω2Ins hα1Ins hα1Sub hG
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  obtain ⟨hHM, hHSub, h0H, hUp, hDir, hRestrGα⟩ :=
    fsIter_stage_filter_basic M hBookM hBookFunc hα2 hGood hG
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  refine ⟨H, hHM, hHSub, h0H, hUp, hDir, fun D hDM hDDense => ?_⟩
  obtain ⟨τ, hτM, hτName, hDeq⟩ := hDM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := Pα))).mp hgFuns
  have hgCnt : g ∈ fsCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn P₂.P_mem).mpr
      ⟨hSM, fun t ht => fsDomain_mono hαM hω2M hαSub (hSA.1 ht), hCCCα S hSM hSA⟩⟩
  have hDeval : ∀ ξ ∈ aleph1In M.carrier,
      ξ ∈ D ↔ ξ ∈ fsEvalSet M.carrier g (genericSet Pα Gα) := by
    intro ξ hξ; rw [mem_fsEvalSet, ← hDeq]
    exact ⟨fun h => let ⟨t, htg, htG⟩ := (hgIff ξ hξ Gα hGα).mp h
        ⟨hξ, t, htg, (mem_genericSet hGα.toIsFilter.subset).mpr htG⟩,
      fun ⟨_, t, htg, htG⟩ => (hgIff ξ hξ Gα hGα).mpr
        ⟨t, htg, (mem_genericSet hGα.toIsFilter.subset).mp htG⟩⟩
  let UD := ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
  have hUDM : UD ∈ M.carrier := fsIter_stage_ud_mem M hBookM hBookFunc hα2 hαIns2 hgCnt
  have hUDDense : Pα1.IsDense UD := by
    classical
    intro w hw
    let ξ := if α ∈ dom w then apply w α else ∅
    have hξ1 : ξ ∈ aleph1In M.carrier := by
      dsimp only [ξ]; split_ifs with h
      · exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hw).2.1
          (pair_apply_mem ((mem_fsDomain hα1M).mp hw).2.2.1 h))).2
      · exact h01
    by_cases hHit : ∃ r ∈ Pα.P, Pα.Le r (restrict w α) ∧ ∃ η ∈ aleph1In M.carrier,
        FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η
    · obtain ⟨r, hrPα, hrw, η, hη1, hMem, hInA⟩ := hHit
      let q := insert (ZFSet.pair α η) r
      obtain ⟨hrM, hrSub, hrFn, hrFin⟩ := (mem_fsDomain hαM).mp hrPα
      have hqP : q ∈ Pα1.P := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) hrM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (hrSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, η, h⟩) (hrFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1r <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2r
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h2r)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h1r)).1).elim
            · exact hrFn.2 γ ζ₁ ζ₂ h1r h2r⟩, ?_⟩
        have hdom : dom q = insert α (dom r) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem hrM) hrFin
      have hRestrQ : restrict q α = r := by
        ext z; constructor
        · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
          rcases ZFSet.mem_insert_iff.mp hzq with hEq | hzr
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl γ hγα).elim
          · exact hzr
        · intro hzr; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hzr)
          exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzr, γ, hγα, ζ, rfl⟩
      have hAppQ : apply q α = η :=
        apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 (ZFSet.mem_insert _ _)
      have hqw : Pα1.Le q w := by
        rw [ForcingPoset.Le]; change ZFSet.pair q w ∈ fsIterLe M.carrier book (insert α α)
        rw [mem_fsIterLe_iff hα1Sub hα1M]
        have hrw' := (mem_fsIterLe_iff hαSub hαM).mp hrw
        have hwFn := ((mem_fsDomain hα1M).mp hw).2.2.1
        have hqFn := ((mem_fsDomain hα1M).mp hqP).2.2.1
        refine ⟨hqP, hw, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · exact mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩
          · obtain ⟨ζ, hγζ⟩ := mem_dom.mp
              (hrw'.2.2.1 (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩))
            exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ hγζ⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · rw [hRestrQ, hAppQ]
            have hξEq : ξ = apply w γ := by dsimp only [ξ]; split_ifs; rfl
            exact hξEq ▸ hMem
          · have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_aleph2In.mem hα2).isTransitive _ hγα hδ
            have hγrw : γ ∈ dom (restrict w α) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩
            have hγr : γ ∈ dom r := hrw'.2.2.1 hγrw
            have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγr
              mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
            rw [← restrict_restrict_of_subset hγSubα, hRestrQ,
              ← apply_restrict hqFn hγq hγα, hRestrQ, ← apply_restrict hwFn hγ hγα]
            exact hrw'.2.2.2 γ hγrw hG'
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩,
        by rw [hRestrQ, hAppQ]; exact hInA⟩⟩, hqw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr ⟨ξ, hξ1, fun r hr hrw η hη ⟨h1, h2⟩ =>
        hHit ⟨r, hr, hrw, η, hη, h1, h2⟩⟩⟩, Pα1.le_refl w hw⟩
  obtain ⟨q, hqGα1, hqUD⟩ := hGα1.meets_dense UD hUDM hUDDense
  rcases (ZFSet.mem_sep.mp hqUD).2 with ⟨hαq, hInA⟩ | ⟨ξ, hξ1, hFail⟩
  · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqGα1.2).2.2.1 hαq
    have hζ1 : apply q α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqGα1.2).2.1 hαζ)).2
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    exact ⟨apply q α, (hMemH _).mpr ⟨hζ1, q, hqGα1.1, hαζ⟩,
      (hDeval (apply q α) hζ1).mpr
        ((fsInA_iff_forall_generic M hBookM hBookFunc hαIns hgCnt hqrGα.2 hζ1).mp
          hInA Gα hGα hqrGα)⟩
  · obtain ⟨η, hηD, hη1, hηξ⟩ := hDDense ξ hξ1
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp hηξ
    obtain ⟨_, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp ((hDeval η hη1).mp hηD)
    have ht₁Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₁G
    have ht₂Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₂G
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    obtain ⟨u, huGα, huq, hut₁⟩ := hGα.toIsFilter.directed hqrGα ht₁Gα
    obtain ⟨r, hrGα, hru, hrt₂⟩ := hGα.toIsFilter.directed huGα ht₂Gα
    have hrPα := hGα.toIsFilter.subset hrGα
    exact (hFail r hrPα (Pα.le_trans hru huq) η hη1
      ⟨fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₁, ht₁F, hGα.toIsFilter.subset ht₁Gα,
         Pα.le_trans hwr (Pα.le_trans hru hut₁)⟩,
       fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₂, ht₂g, hGα.toIsFilter.subset ht₂Gα,
         Pα.le_trans hwr hrt₂⟩⟩).elim

/-- **Model 4 (`MA(ℵ₁)`):** Over any CTM `M ⊨ GCH`, forcing with the length-`ω₂^M` finite-support
ccc iteration yields a CTM satisfying `MartinAxiomAleph1In`. -/
theorem fsIter_satisfies_MA_aleph1 (M : CTM.{u})
    {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hBookHit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    MartinAxiomAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have hω1Eq : aleph1In MG = aleph1In M.carrier := by
    have h1 := ccc_alephNatIn_eq M P₂ hCCC₂ hG 1; simpa only [alephNatIn, aleph1In] using h1
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  intro poset hQCCC hQInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  -- Handle `𝒟 = ∅` trivially with `H = {poset.one}`.
  by_cases h𝒟Empty : 𝒟 = ∅
  · let H0 := ZFSet.sep (fun q => poset.Le poset.one q) poset.P
    have hH0M : H0 ∈ MG := by
      have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := MG) [poset.one, poset.le]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact poset.one_mem
          · exact poset.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
    exact ⟨H0, hH0M, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
      fun p hp q hq hle => ZFSet.mem_sep.mpr ⟨hq, poset.le_trans (ZFSet.mem_sep.mp hp).2 hle⟩,
      fun p hp q hq => ⟨poset.one,
        ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp).2, (ZFSet.mem_sep.mp hq).2⟩,
      fun D hD => (ZFSet.notMem_empty D (h𝒟Empty ▸ hD)).elim⟩
  obtain ⟨D₀, hD₀⟩ : ∃ D₀, D₀ ∈ 𝒟 := by
    by_contra hNo; push Not at hNo
    exact h𝒟Empty (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  -- Step 1: transfer `(poset, 𝒟)` to `(ω₁^M, le, ∅)` and `E ⊆ ω₁^M × ω₁^M`.
  obtain ⟨le, π, E, hleMG, hleSub, hRefl, hTop, hTrans, hLeCCC, hπMG, hπFunc, hπ0, hleIff,
    hEMG, hESub, hEDense, hECov⟩ := fsIter_transfer_poset poset hQCCC hQInj h𝒟M hD₀ h𝒟Inj h𝒟Dense
  rw [hω1Eq] at hleSub hRefl hTop hLeCCC hπFunc hleIff hESub hEDense hECov
  -- Step 2: represent `le` and `E` by `F_le, F_E ∈ fsNicePreorders M`.
  have hNiceOf : ∀ X ∈ MG, X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      ∃ F ∈ fsNicePreorders M.carrier, fsEvalRel M.carrier F (genericSet P₂ G) = X := by
    intro X hXMG hXSub
    obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
    obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M P₂
      (TransitiveModel.prod_mem hω1M hω1M) hτM hτName
    obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
      (antichainsIn_mem (M := M.carrier) (poset := P₂))).mp hFFuns
    have hFN : F ∈ fsNicePreorders M.carrier := by
      refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => ?_, hFFunc.2⟩
      obtain ⟨z, hz, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
      obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₂)).mp hSAnt
      exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_cntSubsetsIn hP2M).mpr ⟨hSM, hSA.1, hCCC₂ S hSM hSA⟩⟩
    refine ⟨F, hFN, ZFSet.ext fun z => ?_⟩
    simp only [fsEvalRel, ZFSet.mem_sep]
    exact ⟨fun ⟨hz, t, htF, htG⟩ => hXeq ▸ (hFIff z hz G hG).mpr
        ⟨t, htF, (mem_genericSet hG.toIsFilter.subset).mp htG⟩,
      fun hzX => let ⟨t, htF, htG⟩ := (hFIff z (hXSub hzX) G hG).mp (hXeq.symm ▸ hzX)
        ⟨hXSub hzX, t, htF, (mem_genericSet hG.toIsFilter.subset).mpr htG⟩⟩
  obtain ⟨F_le, hFleN, hFleEq⟩ := hNiceOf le hleMG hleSub
  obtain ⟨F_E, hFEN, hFEEq⟩ := hNiceOf E hEMG hESub
  -- Step 3: bound supports of `F_le` and `F_E`, and find `p₁ ∈ G` forcing `F_le` is a ccc preorder.
  obtain ⟨α_le, hαle2, hSuppLe⟩ := fsNicePreorder_support_bound hFleN
  obtain ⟨α_E, hαE2, hSuppE⟩ := fsNicePreorder_support_bound hFEN
  obtain ⟨p₁, hp₁G, hp₁Forces⟩ := fsIter_condition_ccc_preorder M hBookM hBookFunc hFleN hG
    (hFleEq.symm ▸ hRefl) (hFleEq.symm ▸ hTop) (hFleEq.symm ▸ hTrans)
    (fun A hAM hASub hAAnti => hLeCCC A hAM hASub (hFleEq.symm ▸ hAAnti))
  have hp₁P₂ := hG.toIsFilter.subset hp₁G
  obtain ⟨α_p, hαp2, hdomP₁⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2
    (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
    ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp hp₁P₂).2
    (hasInjectionIn_trans (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
      TransitiveModel.omega_mem hω1M
      (isCountableIn_of_isFiniteIn (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
        ((mem_fsDomain hω2M).mp hp₁P₂).2.2.2)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In))
  -- Take `α₃ := max {α_le, α_E, α_p} ∈ ω₂^M`.
  have hOrdMax : ∀ a ∈ aleph2In M.carrier, ∀ b ∈ aleph2In M.carrier,
      ∃ c ∈ aleph2In M.carrier, a ⊆ c ∧ b ⊆ c := fun a ha b hb => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha)
      (isOrdinal_aleph2In.mem hb) with hlt | rfl | hgt
    · exact ⟨b, hb, fun γ hγ => (isOrdinal_aleph2In.mem hb).isTransitive _ hlt hγ, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun γ hγ => (isOrdinal_aleph2In.mem ha).isTransitive _ hgt hγ⟩
  obtain ⟨α₂, hα₂2, hLeSub₂, hESub₂⟩ := hOrdMax α_le hαle2 α_E hαE2
  obtain ⟨α₃, hα₃2, h23, hpSub₃⟩ := hOrdMax α₂ hα₂2 α_p hαp2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα₃2 hγ
  have hp₁P₃ : p₁ ∈ fsDomain M.carrier α₃ :=
    (mem_fsDomain_iff_dom_subset hα₃M hω2M hα₃Sub).mpr ⟨hp₁P₂, fun γ hγ => hpSub₃ (hdomP₁ hγ)⟩
  -- Step 4: build conditioned `F'` and pick bookkeeping stage `α > α₃` with `book(α) = F'`.
  obtain ⟨F', hF'N, hF'Good⟩ := fsIter_conditioned_stageGood M hBookM hBookFunc hFleN hα₂2 hα₃2 h23
    (fun z hz t ht => fsDomain_mono (TransitiveModel.trans hω2M hαle2)
      (TransitiveModel.trans hω2M hα₂2) hLeSub₂ (hSuppLe z hz t ht)) hp₁P₃ hp₁Forces
  obtain ⟨α, hα2, hα₃ltα, hBookα⟩ := hBookHit F' hF'N α₃ hα₃2
  have h3α : α₃ ⊆ α := fun γ hγ => (isOrdinal_aleph2In.mem hα2).isTransitive _ hα₃ltα hγ
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  obtain ⟨hStageGood, hStageEq⟩ := hF'Good α hα2 h3α
  -- Step 5: extract stage-`α` generic filter `H' ∈ MG` and push forward along `π`!
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hp₁Gα : p₁ ∈ Gα := ⟨hp₁G, fsDomain_mono hα₃M hαM h3α hp₁P₃⟩
  have hRαEq : fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) = le := by
    rw [hBookα, hStageEq Gα hGα hp₁Gα, ← hFleEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαle2) hαM
        (fun γ hγ => h3α (h23 (hLeSub₂ hγ))) (hSuppLe z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEEqGα : fsEvalRel M.carrier F_E (genericSet Pα Gα) = E := by
    rw [← hFEEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαE2) hαM
        (fun γ hγ => h3α (h23 (hESub₂ hγ))) (hSuppE z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEMGa : E ∈ (M.extend Pα hGα).carrier := by
    rw [← hEEqGα]
    exact fsEvalRel_mem_ext (N := (M.extend Pα hGα).carrier)
      (fun _ hx => subset_genericExtension Pα hGα.toIsFilter.one_mem hx) hFEN
      (genericSet_mem_genericExtension Pα hGα.toIsFilter)
  obtain ⟨H', hH'MG, hH'Sub, h0H', hH'Up, hH'Dir, hH'Dense⟩ :=
    fsIter_stage_generic_filter M hBookM hBookFunc hα2 (hBookα.symm ▸ hStageGood) hG
  rw [hRαEq] at hH'Up hH'Dir hH'Dense
  -- Push `H'` forward along `π` to `H := { q ∈ poset.P | ∃ ξ ∈ H', π ξ ≤ q }`.
  let H := ZFSet.sep
    (fun q => ∃ ξ ∈ H', ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair p q ∈ poset.le) poset.P
  have hHMG : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair p (ρ 0) ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 0 2 6)))
    have hD1 := hRaw.toDefinable1 (M := MG) [H', poset.P, π, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hH'MG
      · exact poset.P_mem
      · exact hπMG
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
  have hMemH : ∀ q, q ∈ H ↔ q ∈ poset.P ∧ ∃ ξ ∈ H', poset.Le (apply π ξ) q := by
    intro q; simp only [H, ZFSet.mem_sep]
    refine and_congr_right fun _ => ⟨fun ⟨ξ, hξH', p, _, hξp, hpq⟩ =>
      ⟨ξ, hξH', (apply_eq_of_mem (isFunction_of_isFunc hπFunc) hξp).symm ▸ hpq⟩,
      fun ⟨ξ, hξH', hle⟩ => by
        have hξp := pair_apply_mem (isFunction_of_isFunc hπFunc)
          ((dom_eq_of_isFunc hπFunc).symm ▸ hH'Sub hξH')
        exact ⟨ξ, hξH', apply π ξ, (ZFSet.pair_mem_prod.mp (hπFunc.1 hξp)).2, hξp, hle⟩⟩
  refine ⟨H, hHMG, ZFSet.sep_subset,
    (hMemH _).mpr ⟨poset.one_mem_P, ∅, h0H', hπ0.symm ▸ poset.le_refl _ poset.one_mem_P⟩,
    fun p hpH q hqP hpq => let ⟨_, ξ, hξH', hξp⟩ := (hMemH p).mp hpH
      (hMemH q).mpr ⟨hqP, ξ, hξH', poset.le_trans hξp hpq⟩,
    fun p hpH q hqH => by
      obtain ⟨_, ξ, hξH', hξp⟩ := (hMemH p).mp hpH
      obtain ⟨_, η, hηH', hηq⟩ := (hMemH q).mp hqH
      obtain ⟨ζ, hζH', hζξ, hζη⟩ := hH'Dir ξ hξH' η hηH'
      have hζP : apply π ζ ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1
        (pair_apply_mem (isFunction_of_isFunc hπFunc)
          ((dom_eq_of_isFunc hπFunc).symm ▸ hH'Sub hζH')))).2
      exact ⟨apply π ζ, (hMemH _).mpr ⟨hζP, ζ, hζH', poset.le_refl _ hζP⟩,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') ξ (hH'Sub hξH')).mp hζξ) hξp,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') η (hH'Sub hηH')).mp hζη) hηq⟩,
    fun D hD𝒟 => ?_⟩
  obtain ⟨γ, hγ1, hγCov⟩ := hECov D hD𝒟
  let Eγ := ZFSet.sep (fun ξ => ZFSet.pair γ ξ ∈ E) (aleph1In M.carrier)
  have hEγM : Eγ ∈ (M.extend Pα hGα).carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) :=
      PureDelta0.pair_mem 1 0 2
    have hD1 := hRaw.toDefinable1 (M := (M.extend Pα hGα).carrier) [γ, E] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact subset_genericExtension Pα hGα.toIsFilter.one_mem (TransitiveModel.trans hω1M hγ1)
      · exact hEMGa)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension Pα hGα.toIsFilter.one_mem hω1M)
  have hEγDense : ∀ ξ ∈ aleph1In M.carrier,
      ∃ η ∈ Eγ, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ le := by
    intro ξ hξ; obtain ⟨η, hη1, hγη, hηξ⟩ := hEDense γ hγ1 ξ hξ
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hη1, hγη⟩, hη1, hηξ⟩
  obtain ⟨ξ, hξH', hξEγ⟩ := hH'Dense Eγ hEγM hEγDense
  have hξP : apply π ξ ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1
    (pair_apply_mem (isFunction_of_isFunc hπFunc)
      ((dom_eq_of_isFunc hπFunc).symm ▸ hH'Sub hξH')))).2
  exact ⟨apply π ξ, (hMemH _).mpr ⟨hξP, ξ, hξH', poset.le_refl _ hξP⟩,
    hγCov ξ (hH'Sub hξH') (ZFSet.mem_sep.mp hξEγ).2⟩

/-- **Model 4 (`∃ M : CTM, MA(ℵ₁)`):** There exists a countable transitive model of ZFC satisfying
Martin's Axiom at `ℵ₁`. -/
theorem exists_ctm_martinAxiomAleph1 : ∃ M : CTM.{u}, MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, _⟩ := exists_generic M P₂ P₂.one_mem_P
  exact ⟨M.extend P₂ hG, fsIter_satisfies_MA_aleph1 M hBookM hBookFunc hBookHit hG⟩

end Forcing

end TopologyByExample
