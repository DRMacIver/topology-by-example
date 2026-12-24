/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeD0
public import TopologyByExample.Forcing.Proper.Basic

/-!
# `H(θ)` reflection of `ForcesEq`, `ForcesMem`, and `D0F.Forces` without `𝒫(P) ∈ H(θ)`

Weakens the `powersetIn M poset.P ∈ H(θ)^M` hypothesis of
`Proper.Basic.exists_forcesEqApprox_mem_heredCardLtIn` to just
`poset.P ∈ H(θ)^M` (using `mem_heredCardLtIn_of_subset`: every entry of a
`ForcesEq`-approximation table `F` on `tc({a}) × tc({b})` is a subset of
`poset.P`, hence lies in `H(θ)^M`, and `|F| = |D| < θ`), and lifts this to
`exists_formula_d0f_forces_H` for every bounded formula `φ : D0F`.

This gives unconditional `N ≺ H(θ)` reflection for:
- `ForcesMem (normPoset (S.iters n).poset) (normElem r) (check node) τ`
- `D0F.fromD0.Forces (normPoset (S.iters n).poset) (normElem r) ...`
- `exists_elem_from_bound` (finding a level `γ ∈ N ∩ Ω` bounding `From` across
  any countable family of region indices in `N`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureGuides CaptureBranch ZFFormula

/-! ### 1. `ForcesEq`, `ForcesMem`, and `D0F.Forces` inside `H(θ)` from `P.P ∈ H(θ)` -/

/-- `dom x ∈ H(θ)^M` whenever `x ∈ H(θ)^M` (since `dom x ⊆ tc x`). -/
theorem dom_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ x : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hx : x ∈ heredCardLtIn M θ) : dom x ∈ heredCardLtIn M θ := by
  have hxM := ((mem_heredCardLtIn hθM hθCard).mp hx).1
  refine subset_mem_heredCardLtIn_of_mem hθM hθCard (dom_mem hxM)
    (tc_mem_heredCardLtIn hθM hθCard hx) fun a ha ↦ ?_
  obtain ⟨b, hab⟩ := mem_dom.mp ha
  exact isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hab)
    (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)

/-- Every `ForcesEq`-approximation table on `tc({a}) × tc({b})` belongs to
`H(θ)^M` using only `poset.P ∈ H(θ)^M` (no `powersetIn M poset.P ∈ H(θ)^M`). -/
theorem exists_forcesEqApprox_mem_H {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (poset : ForcingPoset M)
    (hPH : poset.P ∈ heredCardLtIn M θ)
    {a b : ZFSet.{u}} (ha : a ∈ heredCardLtIn M θ) (hb : b ∈ heredCardLtIn M θ) :
    ∃ F ∈ heredCardLtIn M θ, IsForcesEqApprox poset F ∧ ZFSet.pair a b ∈ dom F := by
  have hTrans := TransitiveModel.trans (M := M)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have haM := ((mem_heredCardLtIn hθM hθReg.1).mp ha).1
  have hbM := ((mem_heredCardLtIn hθM hθReg.1).mp hb).1
  obtain ⟨F₀, hF₀M, hF₀Approx, habF₀⟩ := exists_forcesEqApprox_mem poset haM hbM
  let D := ZFSet.prod (insert a (tc a)) (insert b (tc b))
  have hDM : D ∈ M := prod_mem (insert_mem haM (tc_mem haM)) (insert_mem hbM (tc_mem hbM))
  have hDH : D ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hWθ
      (insert_mem_heredCardLtIn hθM hθReg hWθ ha (tc_mem_heredCardLtIn hθM hθReg.1 ha))
      (insert_mem_heredCardLtIn hθM hθReg hWθ hb (tc_mem_heredCardLtIn hθM hθReg.1 hb))
  let F := restrict F₀ D
  have hFM : F ∈ M := restrict_mem hF₀M hDM
  have hFn : IsFunction F :=
    ⟨fun pr hpr ↦ hF₀Approx.1.1 pr (mem_restrict.mp hpr).1,
     fun z w₁ w₂ h1 h2 ↦ hF₀Approx.1.2 z w₁ w₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
  have hDomF : ∀ z, z ∈ dom F ↔ z ∈ D ∧ z ∈ dom F₀ := fun z ↦ by
    simp only [mem_dom, F, mem_restrict]
    constructor
    · rintro ⟨w, hzw, z', hz'D, w', hp⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hz'D, w, hzw⟩
    · rintro ⟨hzD, w, hzw⟩
      exact ⟨w, hzw, z, hzD, w, rfl⟩
  have hFSubH : F ⊆ heredCardLtIn M θ := by
    intro pr hpr
    obtain ⟨hprF₀, z, hzD, w, rfl⟩ := mem_restrict.mp hpr
    have hzDom : z ∈ dom F₀ := mem_dom.mpr ⟨w, hprF₀⟩
    obtain ⟨x, y, rfl⟩ := hF₀Approx.2.1 z hzDom
    have hweq : w = apply F₀ (ZFSet.pair x y) := (apply_eq_of_mem hF₀Approx.1 hprF₀).symm
    have hwM : w ∈ M := hTrans (ran_mem hF₀M) (mem_ran.mpr ⟨_, hprF₀⟩)
    have hwSub : w ⊆ poset.P := fun p hp ↦
      ((hF₀Approx.2.2 x y hzDom).2 p |>.mp (hweq ▸ hp)).1
    have hwH : w ∈ heredCardLtIn M θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hwM hPH hwSub
    exact pair_mem_heredCardLtIn hθM hθReg hWθ (hHTrans _ hDH hzD) hwH
  have hFcard : ∃ κ ∈ θ, HasInjectionIn M F κ := by
    obtain ⟨_, hκD⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hDH
    obtain ⟨κ, hκθ, inj, hinjM, hinj⟩ := hκD
    have hκM := hTrans hθM hκθ
    let proj := ZFSet.pairSep (fun pr y ↦ ∃ z ∈ D, ∃ w ∈ ran F,
      pr = ZFSet.pair z w ∧ ZFSet.pair z y ∈ inj) F κ
    have hprojM : proj ∈ M := by
      have _ := hFM; have _ := hDM; have _ := ran_mem hFM; have _ := hinjM
      exact pairSep_mem (by zfdef) hFM hκM
    refine ⟨κ, hκθ, proj, hprojM, ⟨Filling.pairSep_subset, fun pr hpr ↦ ?_⟩, ?_⟩
    · obtain ⟨_, z, hzD, w, rfl⟩ := mem_restrict.mp hpr
      obtain ⟨y, hy, huy⟩ := hinj.1.2 z (subset_tc D hzD)
      have hyκ := (ZFSet.pair_mem_prod.mp (hinj.1.1 hy)).2
      exact ⟨y, Filling.pair_mem_pairSep.mpr
        ⟨hpr, hyκ, z, hzD, w, mem_ran.mpr ⟨z, hpr⟩, rfl, hy⟩,
        fun y' hy' ↦ by
          obtain ⟨-, -, z', -, w', -, he, hzy⟩ := Filling.pair_mem_pairSep.mp hy'
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
          exact huy y' hzy⟩
    · intro pr₁ hpr₁ pr₂ hpr₂ y hy h1 h2
      obtain ⟨-, -, z₁, hz₁, w₁, -, rfl, hz₁y⟩ := Filling.pair_mem_pairSep.mp h1
      obtain ⟨-, -, z₂, hz₂, w₂, -, rfl, hz₂y⟩ := Filling.pair_mem_pairSep.mp h2
      obtain rfl := hinj.2 z₁ (subset_tc D hz₁) z₂ (subset_tc D hz₂) y hy hz₁y hz₂y
      exact congrArg (ZFSet.pair z₁) (hFn.2 z₁ w₁ w₂ hpr₁ hpr₂)
  have hFH : F ∈ heredCardLtIn M θ :=
    mem_heredCardLtIn_of_subset hθM hθReg hWθ hFM hFSubH hFcard
  have hAppEq : ∀ z ∈ dom F, apply F z = apply F₀ z := fun z hz ↦ by
    have hzw : ZFSet.pair z (apply F z) ∈ F := pair_apply_mem hFn hz
    exact (apply_eq_of_mem hF₀Approx.1 (mem_restrict.mp hzw).1).symm
  have hFApprox : IsForcesEqApprox poset F := by
    refine ⟨hFn, fun z hz ↦ hF₀Approx.2.1 z ((hDomF z).mp hz).2, fun x y hxy ↦ ?_⟩
    obtain ⟨hxyD, hxyF₀⟩ := (hDomF _).mp hxy
    obtain ⟨hxIns, hyIns⟩ := ZFSet.pair_mem_prod.mp hxyD
    obtain ⟨hcl₀, hstep₀⟩ := hF₀Approx.2.2 x y hxyF₀
    have hcl : ∀ π ∈ dom x, ∀ η ∈ dom y, ZFSet.pair π η ∈ dom F := fun π hπ η hη ↦ by
      refine (hDomF _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨?_, ?_⟩, hcl₀ π hπ η hη⟩
      · obtain ⟨s, hπs⟩ := mem_dom.mp hπ
        have hπtc : π ∈ tc x :=
          isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hπs)
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        exact ZFSet.mem_insert_of_mem _ (by
          rcases ZFSet.mem_insert_iff.mp hxIns with rfl | hxtc
          · exact hπtc
          · exact tc_subset_of_isTransitive
              (isTransitive_tc a x hxtc) (isTransitive_tc a) hπtc)
      · obtain ⟨t, hηt⟩ := mem_dom.mp hη
        have hηtc : η ∈ tc y :=
          isTransitive_tc y _ (isTransitive_tc y _ (subset_tc y hηt)
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        exact ZFSet.mem_insert_of_mem _ (by
          rcases ZFSet.mem_insert_iff.mp hyIns with rfl | hytc
          · exact hηtc
          · exact tc_subset_of_isTransitive
              (isTransitive_tc b y hytc) (isTransitive_tc b) hηtc)
    refine ⟨hcl, fun p ↦ ?_⟩
    rw [hAppEq _ hxy, hstep₀ p]
    unfold ForcesEqStep
    exact and_congr_right fun _ ↦ and_congr
      (forall₂_congr fun π hπ ↦ forall₂_congr fun s _ ↦ imp_congr_right fun _ ↦
        forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
        exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun η ↦ and_congr_right fun hη ↦ exists_congr fun t ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        by rw [hAppEq _ (hcl π hπ η hη)])
      (forall₂_congr fun η hη ↦ forall₂_congr fun t _ ↦ imp_congr_right fun _ ↦
        forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
        exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun π ↦ and_congr_right fun hπ ↦ exists_congr fun s ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        by rw [hAppEq _ (hcl π hπ η hη)])
  exact ⟨F, hFH, hFApprox, (hDomF _).mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert a _, ZFSet.mem_insert b _⟩, habF₀⟩⟩

/-- `ZFFormula` realizing `ForcesEq poset p a b` in `H(θ)^M` using only
`poset.P ∈ H(θ)^M` (indices: `0=P, 1=le, 2=p, 3=a, 4=b`). -/
theorem exists_formula_forcesEq_H {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      poset.P ∈ heredCardLtIn M θ → poset.le ∈ heredCardLtIn M θ →
      ∀ {p a b : ZFSet.{u}}, p ∈ heredCardLtIn M θ → a ∈ heredCardLtIn M θ →
      b ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = a → ρ 4 = b →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesEq poset p a b) := by
  have hPairInF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) w ∈ ρ 0 ∧ ρ 3 ∈ w) :=
    PureDelta0.bex_ran 0
      (((PureDelta0.bex_pair_mem 1
          ((PureDelta0.isPair 7 8 1).and (PureDelta0.eq 0 2))).of_iff fun ρ ↦
          ⟨fun ⟨u, v, huv, hu, hv⟩ ↦ by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h ↦ ⟨ZFSet.pair (ρ 5) (ρ 6), ρ 0, h, rfl, rfl⟩⟩).and
        (PureDelta0.mem 4 0))
  have hPF := ((pureDelta0_isForcesEqApprox.reindex
    (fun | 0 => 0 | 1 => 1 | _ => 2)).and hPairInF).toPureFormula.ex
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPH _ {p a b} _ ha hb ρ h0 h1 h2 h3 h4 hρH ↦ ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv ↦ hHTrans _ hu hv) ρ hρH]
  change (∃ F ∈ heredCardLtIn M θ, _ ∧ _) ↔ _
  simp only [h0, h1, h2, h3, h4, envCons_zero, envCons_succ,
    Function.comp_apply]
  constructor
  · rintro ⟨F, _, hApproxRaw, w, _, habw, hpw⟩
    have hApprox : IsForcesEqApprox poset F :=
      (isForcesEqApprox_iff_pureDelta0 poset F).mpr hApproxRaw
    have hdom : ZFSet.pair a b ∈ dom F := mem_dom.mpr ⟨w, habw⟩
    exact (hApprox.mem_apply_iff hdom).mp ((apply_eq_of_mem hApprox.1 habw).symm ▸ hpw)
  · intro hFEq
    obtain ⟨F, hFH, hApprox, habF⟩ :=
      exists_forcesEqApprox_mem_H hθM hθReg hWθ poset hPH ha hb
    refine ⟨F, hFH, (isForcesEqApprox_iff_pureDelta0 poset F).mp hApprox,
      apply F (ZFSet.pair a b), mem_ran.mpr ⟨_, pair_apply_mem hApprox.1 habF⟩,
      pair_apply_mem hApprox.1 habF, (hApprox.mem_apply_iff habF).mpr hFEq⟩

/-- `ZFFormula` realizing `ForcesMem poset p σ τ` in `H(θ)^M` using only
`poset.P ∈ H(θ)^M` (indices: `0=P, 1=le, 2=p, 3=σ, 4=τ`). -/
theorem exists_formula_forcesMem_H {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      poset.P ∈ heredCardLtIn M θ → poset.le ∈ heredCardLtIn M θ →
      ∀ {p σ τ : ZFSet.{u}}, p ∈ heredCardLtIn M θ → σ ∈ heredCardLtIn M θ →
      τ ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = σ → ρ 4 = τ →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesMem poset p σ τ) := by
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq_H (M := M)
  have hPF_eq : PureFormula (fun T ρ ↦ Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ ↦ Iff.rfl⟩
  let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
  have hPF : PureFormula (fun T ρ ↦
      ρ 2 ∈ ρ 0 ∧
      ∀ q ∈ ρ 0, ZFSet.pair q (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
          ∃ η t, ZFSet.pair η t ∈ ρ 4 ∧ t ∈ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1 ∧
            Realize T φEq (envCons t (envCons η (envCons r (envCons q ρ))) ∘ sh)) :=
    (PureDelta0.mem 2 0).toPureFormula.and
      (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
        (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
          (PureFormula.bex_pair_mem 6 ((PureDelta0.mem 0 4).toPureFormula.and
            ((PureDelta0.pair_mem 2 0 5).toPureFormula.and (hPF_eq.reindex sh))))))))
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPH hLeH {p σ τ} _ _ hτ ρ h0 h1 h2 h3 h4 hρH ↦ ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv ↦ hHTrans _ hu hv) ρ hρH]
  simp only [h0, h1, h2, h4]
  unfold ForcesMem
  refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
    and_congr_right fun _ ↦ exists_congr fun η ↦ exists_congr fun t ↦
    and_congr_right fun hηt ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  have hηH : η ∈ heredCardLtIn M θ :=
    hHTrans _ (hHTrans _ (hHTrans _ hτ hηt) (ZFSet.mem_pair.mpr (.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
  have hrH : r ∈ heredCardLtIn M θ := hHTrans _ hPH hr
  exact hφEq hθM hθReg hWθ poset hPH hLeH hrH (h3 ▸ hρH 3) hηH
    (envCons t (envCons η (envCons r (envCons q ρ))) ∘ sh) h0 h1 rfl h3 rfl fun i ↦ by
    rcases i with _ | _ | _ | _ | _
    · exact hρH 0
    · exact hρH 1
    · exact hrH
    · exact hρH 3
    · exact hηH

/-- `ZFFormula` encoding `ZFSet.pair (ρ x) (ρ y) ∈ ρ F`. -/
private def pairMemF (x y F : ℕ) : ZFFormula :=
  .ex (.and (isPair (x + 1) (y + 1) 0) (.mem 0 (F + 1)))

private theorem realize_pairMemF {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    {x y F : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hx : ρ x ∈ T) (hy : ρ y ∈ T) (hF : ρ F ∈ T)
    (hp : ZFSet.pair (ρ x) (ρ y) ∈ T) :
    Realize T (pairMemF x y F) ρ ↔ ZFSet.pair (ρ x) (ρ y) ∈ ρ F := by
  have _ := hx; have _ := hy; have _ := hF
  simp only [pairMemF, realize_ex, realize_and, realize_mem, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨p, hpT, he, hm⟩
    exact (realize_isPair hT hpT).mp he ▸ hm
  · intro hm
    exact ⟨ZFSet.pair (ρ x) (ρ y), hp, (realize_isPair hT hp).mpr rfl, hm⟩

/-- For every bounded formula `ψ : D0F`, there is a `ZFFormula` realizing
`ψ.Forces poset p ρ` in `H(θ)^M` using only `poset.P, poset.le ∈ H(θ)^M`
(environment: `0 = poset.P, 1 = poset.le, 2 = p, i + 3 = ρ i`). -/
theorem exists_formula_d0f_forces_H {M : Set ZFSet.{u}} [TransitiveModel M] (ψ : D0F) :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      poset.P ∈ heredCardLtIn M θ → poset.le ∈ heredCardLtIn M θ →
      ∀ (env : ℕ → ZFSet.{u}), env 0 = poset.P → env 1 = poset.le →
      (∀ i, env i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ env ↔
        ψ.Forces poset (env 2) (fun i ↦ env (i + 3))) := by
  induction ψ with
  | mem i j =>
    obtain ⟨φM, hφM⟩ := exists_formula_forcesMem_H (M := M)
    let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨φM.reindex sh, fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦ ?_⟩
    rw [realize_reindex]
    exact hφM hθM hθReg hWθ poset hPH hLeH (henv 2) (henv (i + 3)) (henv (j + 3))
      (env ∘ sh) h0 h1 rfl rfl rfl (fun k ↦ henv (sh k))
  | eq i j =>
    obtain ⟨φE, hφE⟩ := exists_formula_forcesEq_H (M := M)
    let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨φE.reindex sh, fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦ ?_⟩
    rw [realize_reindex]
    exact hφE hθM hθReg hWθ poset hPH hLeH (henv 2) (henv (i + 3)) (henv (j + 3))
      (env ∘ sh) h0 h1 rfl rfl rfl (fun k ↦ henv (sh k))
  | not ψ ih =>
    obtain ⟨φ, hφ⟩ := ih
    let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4
    refine ⟨.and (.mem 2 0) (.all (.imp (.mem 0 1)
      (.imp (pairMemF 0 3 2) (.not (φ.reindex sh))))),
      fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦ ?_⟩
    have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
    have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
      fun _ _ hu hv ↦ hHTrans _ hu hv
    simp only [realize_and, realize_mem, realize_all, realize_imp, realize_not,
      Set.mem_ofPred_eq, envCons_zero, envCons_succ, D0F.Forces]
    refine and_congr (by rw [h0]) (forall_congr' fun q ↦ ?_)
    constructor
    · intro h hqP hqp
      have hqH : q ∈ heredCardLtIn M θ := hHTrans _ hPH hqP
      have hpair : Realize { z | z ∈ heredCardLtIn M θ } (pairMemF 0 3 2) (envCons q env) :=
        (realize_pairMemF hT (x := 0) (y := 3) (F := 2) (ρ := envCons q env)
          hqH (henv 2) (henv 1) (pair_mem_heredCardLtIn hθM hθReg hWθ hqH (henv 2))).mpr
          (by simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hqp)
      have h1' := h hqH (h0.symm ▸ hqP) hpair
      rw [realize_reindex] at h1'
      exact fun hf ↦ h1' ((hφ hθM hθReg hWθ poset hPH hLeH (envCons q env ∘ sh) h0 h1
        (fun i ↦ by cases i with | zero => exact henv 0 | succ j =>
          cases j with | zero => exact henv 1 | succ k =>
          cases k with | zero => exact hqH | succ m => exact henv (m + 3))).mpr hf)
    · intro h hqH hqP hpair
      have hqp : poset.Le q (env 2) := by
        have hp := (realize_pairMemF hT (x := 0) (y := 3) (F := 2) (ρ := envCons q env)
          hqH (henv 2) (henv 1) (pair_mem_heredCardLtIn hθM hθReg hWθ hqH (henv 2))).mp hpair
        simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hp
      rw [realize_reindex]
      exact fun hf ↦ h (h0 ▸ hqP) hqp
        ((hφ hθM hθReg hWθ poset hPH hLeH (envCons q env ∘ sh) h0 h1
          (fun i ↦ by cases i with | zero => exact henv 0 | succ j =>
            cases j with | zero => exact henv 1 | succ k =>
            cases k with | zero => exact hqH | succ m => exact henv (m + 3))).mp hf)
  | and ψ₁ ψ₂ ih₁ ih₂ =>
    obtain ⟨φ₁, hφ₁⟩ := ih₁
    obtain ⟨φ₂, hφ₂⟩ := ih₂
    exact ⟨.and φ₁ φ₂, fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦
      and_congr (hφ₁ hθM hθReg hWθ poset hPH hLeH env h0 h1 henv)
        (hφ₂ hθM hθReg hWθ poset hPH hLeH env h0 h1 henv)⟩
  | bex k ψ ih =>
    obtain ⟨φ, hφ⟩ := ih
    let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 1 | n + 4 => n + 7
    refine ⟨.and (.mem 2 0) (.all (.imp (.mem 0 1)
      (.imp (pairMemF 0 3 2)
        (.ex (.and (.mem 0 2) (.and (pairMemF 0 1 3)
          (.ex (.ex (.and (.mem 0 4)
            (.and (pairMemF 1 0 (k + 7))
              (.and (pairMemF 2 0 5) (φ.reindex sh)))))))))))),
      fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦ ?_⟩
    have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
    have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
      fun _ _ hu hv ↦ hHTrans _ hu hv
    simp only [realize_and, realize_mem, realize_all, realize_imp, realize_ex,
      Set.mem_ofPred_eq, envCons_zero, envCons_succ, D0F.Forces]
    refine and_congr (by rw [h0]) (forall_congr' fun q ↦ ?_)
    constructor
    · intro h hqP hqp
      have hqH : q ∈ heredCardLtIn M θ := hHTrans _ hPH hqP
      have hpqp : Realize { z | z ∈ heredCardLtIn M θ } (pairMemF 0 3 2) (envCons q env) :=
        (realize_pairMemF hT (x := 0) (y := 3) (F := 2) (ρ := envCons q env)
          hqH (henv 2) (henv 1) (pair_mem_heredCardLtIn hθM hθReg hWθ hqH (henv 2))).mpr
          (by simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hqp)
      obtain ⟨r, hrH, hrP, hrq_p, σ, hσH, t, htH, htP, hst_p, hrt_p, hψ⟩ :=
        h hqH (h0.symm ▸ hqP) hpqp
      have hrP' : r ∈ poset.P := h0 ▸ hrP
      have htP' : t ∈ poset.P := h0 ▸ htP
      have hrq : poset.Le r q := by
        have hp := (realize_pairMemF hT (x := 0) (y := 1) (F := 3)
          (ρ := envCons r (envCons q env)) hrH hqH (henv 1)
          (pair_mem_heredCardLtIn hθM hθReg hWθ hrH hqH)).mp hrq_p
        simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hp
      have hst : ZFSet.pair σ t ∈ env (k + 3) := by
        have hp := (realize_pairMemF hT (x := 1) (y := 0) (F := k + 7)
          (ρ := envCons t (envCons σ (envCons r (envCons q env)))) hσH htH (henv (k + 3))
          (pair_mem_heredCardLtIn hθM hθReg hWθ hσH htH)).mp hst_p
        simpa [envCons_zero, envCons_succ] using hp
      have hrt : poset.Le r t := by
        have hp := (realize_pairMemF hT (x := 2) (y := 0) (F := 5)
          (ρ := envCons t (envCons σ (envCons r (envCons q env)))) hrH htH (henv 1)
          (pair_mem_heredCardLtIn hθM hθReg hWθ hrH htH)).mp hrt_p
        simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hp
      rw [realize_reindex] at hψ
      have hψ' := (hφ hθM hθReg hWθ poset hPH hLeH
        (envCons t (envCons σ (envCons r (envCons q env))) ∘ sh) h0 h1
        (fun i ↦ by rcases i with _ | _ | _ | _ | m <;>
          first | exact henv 0 | exact henv 1 | exact hrH | exact hσH | exact henv (m + 3))).mp hψ
      have heq_e : (fun i ↦ (envCons t (envCons σ (envCons r (envCons q env))) ∘ sh) (i + 3)) =
          envCons σ (fun i ↦ env (i + 3)) := by funext i; cases i <;> rfl
      rw [heq_e] at hψ'
      exact ⟨r, hrP', hrq, σ, mem_dom.mpr ⟨t, hst⟩, t, htP', hst, hrt, hψ'⟩
    · intro h hqH hqP hpqp
      have hqp : poset.Le q (env 2) := by
        have hp := (realize_pairMemF hT (x := 0) (y := 3) (F := 2) (ρ := envCons q env)
          hqH (henv 2) (henv 1) (pair_mem_heredCardLtIn hθM hθReg hWθ hqH (henv 2))).mp hpqp
        simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hp
      obtain ⟨r, hrP, hrq, σ, _, t, htP, hst, hrt, hψ'⟩ := h (h0 ▸ hqP) hqp
      have hrH : r ∈ heredCardLtIn M θ := hHTrans _ hPH hrP
      have htH : t ∈ heredCardLtIn M θ := hHTrans _ hPH htP
      have hσH : σ ∈ heredCardLtIn M θ :=
        hHTrans _ (hHTrans _ (hHTrans _ (henv (k + 3)) hst) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
      have heq_e : (fun i ↦ (envCons t (envCons σ (envCons r (envCons q env))) ∘ sh) (i + 3)) =
          envCons σ (fun i ↦ env (i + 3)) := by funext i; cases i <;> rfl
      refine ⟨r, hrH, h0.symm ▸ hrP,
        (realize_pairMemF hT (x := 0) (y := 1) (F := 3)
          (ρ := envCons r (envCons q env)) hrH hqH (henv 1)
          (pair_mem_heredCardLtIn hθM hθReg hWθ hrH hqH)).mpr
          (by simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hrq),
        σ, hσH, t, htH, h0.symm ▸ htP,
        (realize_pairMemF hT (x := 1) (y := 0) (F := k + 7)
          (ρ := envCons t (envCons σ (envCons r (envCons q env)))) hσH htH (henv (k + 3))
          (pair_mem_heredCardLtIn hθM hθReg hWθ hσH htH)).mpr
          (by simpa [envCons_zero, envCons_succ] using hst),
        (realize_pairMemF hT (x := 2) (y := 0) (F := 5)
          (ρ := envCons t (envCons σ (envCons r (envCons q env)))) hrH htH (henv 1)
          (pair_mem_heredCardLtIn hθM hθReg hWθ hrH htH)).mpr
          (by simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hrt), ?_⟩
      rw [realize_reindex]
      exact (hφ hθM hθReg hWθ poset hPH hLeH
        (envCons t (envCons σ (envCons r (envCons q env))) ∘ sh) h0 h1
        (fun i ↦ by rcases i with _ | _ | _ | _ | m <;>
          first | exact henv 0 | exact henv 1 | exact hrH | exact hσH | exact henv (m + 3))).mpr
        (heq_e.symm ▸ hψ')

end TopologyByExample.Forcing.CaptureWideModels
