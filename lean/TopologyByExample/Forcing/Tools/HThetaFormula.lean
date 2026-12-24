/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tools.BoundedForcing

/-!
# Compositional `H(θ)^M` formulas, terms, and `N ≺ H(θ)^M` reflection

Provides a lightweight, Capture-free framework for building first-order
formulas and terms realized inside `heredCardLtIn M θ` (for regular
uncountable `θ ∈ M`) and reflecting them to any elementary submodel
`N ≺ H(θ)^M`:

1. `HThetaFormula M θ P` and `HThetaTerm M θ t`, with bridges from
   `PureDelta0`, `PureFormula`, `D0F`, and `D0F.Forces` / `ForcesMem` /
   `ForcesEq` (via the `PureDelta0` poset guard `IsForcingPosetRel`, so
   `poset.P` and `poset.le` stay ordinary free variables in `ρ` and
   reflection works unconditionally without `powersetIn M poset.P ∈ H(θ)^M`).
2. Full logical combinators (`top`, `bot`, `mem`, `eq`, `ne`, `sub`, `not`,
   `and`, `or`, `imp`, `iff`, `bex`, `ball`, `ex`, `all`, `reindex`, `of_iff`,
   `app₁..app₄`, `spec`).
3. `HThetaTerm` instances: `var`, `empty`, `omega`, `zfNat`, `pair`, `insert`,
   `singleton`, `upair`, `union`, `inter`, `sdiff`, `sUnion`, `dom`, `ran`,
   `apply`, `restrict`, `prod`, `check`, and generic `normElemFn`
   (`fun one p ↦ if p = one then ∅ else {p}`).
4. Master `N ≺ H(θ)^M` reflection theorems:
   `elem_witness_of_HTheta`, `elem_sep_mem_of_HTheta`,
   `elem_sep_mem_of_HTheta_def`, and `elem_unique_mem_of_HTheta`.
5. Parallel `DefTerm` and `DefinablePred` helpers for `apply`, `pair`,
   `insert`, `singleton`, `union`, `inter`, `sdiff`, `sUnion`, `dom`, `ran`,
   `restrict`, `prod`, `check`, `normElemFn`, `D0F.Forces`, `ForcesMem`,
   `ForcesEq`, `P.Le`, and `P.Compat`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tools

open TransitiveModel ZFFormula

/-! ### 1. Basic `H(θ)^M` closure helpers -/

/-- `w ∈ H(θ)^M` whenever `ZFSet.pair x w ∈ H(θ)^M`. -/
theorem snd_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ x w : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hp : ZFSet.pair x w ∈ heredCardLtIn M θ) : w ∈ heredCardLtIn M θ :=
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  hHTrans _ (hHTrans _ hp (ZFSet.mem_pair.mpr (.inr rfl)))
    (ZFSet.mem_insert_of_mem x (ZFSet.mem_singleton.mpr rfl))

/-- `x ∈ H(θ)^M` whenever `ZFSet.pair x w ∈ H(θ)^M`. -/
theorem fst_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ x w : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hp : ZFSet.pair x w ∈ heredCardLtIn M θ) : x ∈ heredCardLtIn M θ :=
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  hHTrans _ (hHTrans _ hp (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)

/-- `ran x ∈ H(θ)^M` whenever `x ∈ H(θ)^M`. -/
theorem ran_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ x : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hx : x ∈ heredCardLtIn M θ) : ran x ∈ heredCardLtIn M θ := by
  have hxM := ((mem_heredCardLtIn hθM hθCard).mp hx).1
  refine subset_mem_heredCardLtIn_of_mem hθM hθCard (ran_mem hxM)
    (tc_mem_heredCardLtIn hθM hθCard hx) fun b hb ↦ ?_
  obtain ⟨a, hab⟩ := mem_ran.mp hb
  exact isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hab)
    (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_insert_of_mem a (ZFSet.mem_singleton.mpr rfl))

/-- `apply F x ∈ H(θ)^M` whenever `F ∈ H(θ)^M` and `x ∈ H(θ)^M`. -/
theorem apply_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ F x : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hF : F ∈ heredCardLtIn M θ) (hx : x ∈ heredCardLtIn M θ) :
    apply F x ∈ heredCardLtIn M θ := by
  have hFM := ((mem_heredCardLtIn hθM hθCard).mp hF).1
  have hxM := ((mem_heredCardLtIn hθM hθCard).mp hx).1
  refine subset_mem_heredCardLtIn_of_mem hθM hθCard (apply_mem hFM hxM)
    (tc_mem_heredCardLtIn hθM hθCard hF) fun z hz ↦ ?_
  obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
  have hxw := (ZFSet.mem_sep.mp hw).2
  have hwtc : w ∈ tc F :=
    isTransitive_tc F _ (isTransitive_tc F _ (subset_tc F hxw)
      (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_insert_of_mem x (ZFSet.mem_singleton.mpr rfl))
  exact isTransitive_tc F w hwtc hzw

/-- `restrict u δ ∈ H(θ)^M` whenever `u ∈ H(θ)^M` and `δ ∈ H(θ)^M`. -/
theorem restrict_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ u δ : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hu : u ∈ heredCardLtIn M θ) (hδ : δ ∈ heredCardLtIn M θ) :
    restrict u δ ∈ heredCardLtIn M θ :=
  subset_mem_heredCardLtIn_of_mem hθM hθCard
    (restrict_mem ((mem_heredCardLtIn hθM hθCard).mp hu).1
      ((mem_heredCardLtIn hθM hθCard).mp hδ).1)
    hu fun _ h ↦ (mem_restrict.mp h).1

/-- `a ∩ b ∈ H(θ)^M` whenever `a ∈ H(θ)^M` and `b ∈ H(θ)^M`. -/
theorem inter_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ a b : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (ha : a ∈ heredCardLtIn M θ) (hb : b ∈ heredCardLtIn M θ) :
    a ∩ b ∈ heredCardLtIn M θ :=
  subset_mem_heredCardLtIn_of_mem hθM hθCard
    (inter_mem ((mem_heredCardLtIn hθM hθCard).mp ha).1
      ((mem_heredCardLtIn hθM hθCard).mp hb).1)
    ha fun _ h ↦ (ZFSet.mem_inter.mp h).1

/-- `a \ b ∈ H(θ)^M` whenever `a ∈ H(θ)^M` and `b ∈ H(θ)^M`. -/
theorem sdiff_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ a b : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (ha : a ∈ heredCardLtIn M θ) (hb : b ∈ heredCardLtIn M θ) :
    a \ b ∈ heredCardLtIn M θ :=
  subset_mem_heredCardLtIn_of_mem hθM hθCard
    (sdiff_mem ((mem_heredCardLtIn hθM hθCard).mp ha).1
      ((mem_heredCardLtIn hθM hθCard).mp hb).1)
    ha fun _ h ↦ (ZFSet.mem_sdiff.mp h).1

/-- `zfNat n ∈ H(θ)^M` whenever `ω ∈ θ`. -/
theorem zfNat_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (n : ℕ) : zfNat.{u} n ∈ heredCardLtIn M θ := by
  induction n with
  | zero => exact empty_mem_heredCardLtIn hθM hθReg.1 hωθ
  | succ n ih => exact insert_mem_heredCardLtIn hθM hθReg hωθ ih ih

/-- Generic normalization map `p ↦ if p = one then ∅ else {p}`. -/
def normElemFn (one p : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (p = one)
  if p = one then ∅ else {p}

/-- `normElemFn one p ∈ H(θ)^M` whenever `p ∈ H(θ)^M`. -/
theorem normElemFn_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ one p : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hp : p ∈ heredCardLtIn M θ) :
    normElemFn one p ∈ heredCardLtIn M θ := by
  unfold normElemFn
  split_ifs
  · exact empty_mem_heredCardLtIn hθM hθReg.1 hωθ
  · exact singleton_mem_heredCardLtIn hθM hθReg hωθ hp

/-- `normElemFn one p ∈ M` whenever `p ∈ M`. -/
theorem normElemFn_mem_M {M : Set ZFSet.{u}} [TransitiveModel M]
    {one p : ZFSet.{u}} (hp : p ∈ M) : normElemFn one p ∈ M := by
  unfold normElemFn
  split_ifs
  · exact empty_mem M
  · exact singleton_mem hp

/-! ### 2. `IsForcingPosetRel` and `D0F` forcing congruence -/

/-- Bounded (`Δ₀`) predicate stating that `(P, le)` underlies a `ForcingPoset`. -/
def IsForcingPosetRel (P le : ZFSet.{u}) : Prop :=
  ∃ one ∈ P, le ⊆ ZFSet.prod P P ∧
    (∀ p ∈ P, ZFSet.pair p p ∈ le) ∧
    (∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ le → ZFSet.pair q r ∈ le →
      ZFSet.pair p r ∈ le) ∧
    (∀ p ∈ P, ZFSet.pair p one ∈ le)

/-- `IsForcingPosetRel` characterizes pairs `(poset.P, poset.le)` of `ForcingPoset M`. -/
theorem isForcingPosetRel_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {P le : ZFSet.{u}} (hPM : P ∈ M) (hLM : le ∈ M) :
    IsForcingPosetRel P le ↔
      ∃ poset : ForcingPoset M, poset.P = P ∧ poset.le = le := by
  constructor
  · rintro ⟨one, honeP, hsub, hrefl, htrans, hone⟩
    refine ⟨{
      P := P, le := le, one := one
      P_mem := hPM, le_mem := hLM
      one_mem := TransitiveModel.trans hPM honeP
      one_mem_P := honeP
      le_subset := hsub
      le_refl := hrefl
      le_trans := fun _ _ _ hpq hqr ↦ by
        obtain ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp (hsub hpq)
        obtain ⟨_, hr⟩ := ZFSet.pair_mem_prod.mp (hsub hqr)
        exact htrans _ hp _ hq _ hr hpq hqr
      le_one := hone
    }, rfl, rfl⟩
  · rintro ⟨poset, rfl, rfl⟩
    exact ⟨poset.one, poset.one_mem_P, poset.le_subset, poset.le_refl,
      fun _ _ _ _ _ _ hpq hqr ↦ poset.le_trans hpq hqr, poset.le_one⟩

/-- `IsForcingPosetRel` is `PureDelta0`. -/
theorem pureDelta0_isForcingPosetRel (iP iLe : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsForcingPosetRel (ρ iP) (ρ iLe)) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ρ iLe ⊆ ZFSet.prod (ρ iP) (ρ iP)) :=
    (PureDelta0.ball iLe (PureDelta0.bex (iP + 1) (PureDelta0.bex (iP + 2)
      (PureDelta0.isPair 1 0 2)))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      constructor
      · intro h z hz; obtain ⟨a, ha, b, hb, rfl⟩ := h z hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · intro h z hz; obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h hz)
        exact ⟨a, ha, b, hb, rfl⟩
  have hRefl : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ p ∈ ρ iP, ZFSet.pair p p ∈ ρ iLe) :=
    PureDelta0.ball iP (PureDelta0.pair_mem 0 0 (iLe + 1))
  have hTrans : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ p ∈ ρ iP, ∀ q ∈ ρ iP, ∀ r ∈ ρ iP,
        ZFSet.pair p q ∈ ρ iLe → ZFSet.pair q r ∈ ρ iLe →
          ZFSet.pair p r ∈ ρ iLe) :=
    PureDelta0.ball iP (PureDelta0.ball (iP + 1) (PureDelta0.ball (iP + 2)
      (PureDelta0.imp (PureDelta0.pair_mem 2 1 (iLe + 3))
        (PureDelta0.imp (PureDelta0.pair_mem 1 0 (iLe + 3))
          (PureDelta0.pair_mem 2 0 (iLe + 3))))))
  have hOne : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ p ∈ ρ (iP + 1), ZFSet.pair p (ρ 0) ∈ ρ (iLe + 1)) :=
    PureDelta0.ball (iP + 1) (PureDelta0.pair_mem 0 1 (iLe + 2))
  exact (PureDelta0.bex iP ((hSub.reindex (· + 1)).and
    ((hRefl.reindex (· + 1)).and ((hTrans.reindex (· + 1)).and hOne)))).of_iff fun _ ↦ by
    simp only [envCons_zero, envCons_succ, Function.comp_apply, IsForcingPosetRel]

/-- `ForcesEq` depends only on `poset.P` and `poset.le`. -/
theorem forcesEq_congr_poset {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₁ P₂ : ForcingPoset M} (hP : P₁.P = P₂.P) (hL : P₁.le = P₂.le)
    {p a b : ZFSet.{u}} : ForcesEq P₁ p a b ↔ ForcesEq P₂ p a b := by
  induction hr : a.rank using WellFoundedLT.induction generalizing p a b with
  | ind _ ih =>
    rw [forcesEq_iff P₁, forcesEq_iff P₂]
    have hle_eq : ∀ x y, P₁.Le x y ↔ P₂.Le x y := fun x y ↦ by
      unfold ForcingPoset.Le; rw [hL]
    simp only [hP, hle_eq]
    refine and_congr_right fun _ ↦ and_congr ?_ ?_
    · refine forall₂_congr fun π s ↦ imp_congr_right fun hπs ↦
        imp_congr_right fun _ ↦ forall₂_congr fun q _ ↦
        imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ exists_congr fun r ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun ρ ↦
        exists_congr fun t ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦
        ih π.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hπs⟩)) rfl
    · refine forall₂_congr fun ρ t ↦ imp_congr_right fun _ ↦
        imp_congr_right fun _ ↦ forall₂_congr fun q _ ↦
        imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ exists_congr fun r ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun π ↦
        exists_congr fun s ↦ and_congr_right fun hπs ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦
        ih π.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hπs⟩)) rfl

/-- `ForcesMem` depends only on `poset.P` and `poset.le`. -/
theorem forcesMem_congr_poset {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₁ P₂ : ForcingPoset M} (hP : P₁.P = P₂.P) (hL : P₁.le = P₂.le)
    {p σ τ : ZFSet.{u}} : ForcesMem P₁ p σ τ ↔ ForcesMem P₂ p σ τ := by
  have hle_eq : ∀ x y, P₁.Le x y ↔ P₂.Le x y := fun x y ↦ by
    unfold ForcingPoset.Le; rw [hL]
  unfold ForcesMem
  simp only [hP, hle_eq]
  refine and_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
    exists_congr fun r ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ exists_congr fun ρ ↦ exists_congr fun t ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forcesEq_congr_poset hP hL

/-- `D0F.Forces` depends only on `poset.P` and `poset.le`. -/
theorem D0F.forces_congr_poset {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₁ P₂ : ForcingPoset M} (hP : P₁.P = P₂.P) (hL : P₁.le = P₂.le)
    (φ : D0F) {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} :
    φ.Forces P₁ p ρ ↔ φ.Forces P₂ p ρ := by
  have hle_eq : ∀ x y, P₁.Le x y ↔ P₂.Le x y := fun x y ↦ by
    unfold ForcingPoset.Le; rw [hL]
  induction φ generalizing p ρ with
  | mem => exact forcesMem_congr_poset hP hL
  | eq => exact forcesEq_congr_poset hP hL
  | not _ ih =>
    simp only [D0F.Forces, hP, hle_eq]
    exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ not_congr ih
  | and _ _ ih₁ ih₂ => exact and_congr ih₁ ih₂
  | bex _ _ ih =>
    simp only [D0F.Forces, hP, hle_eq]
    exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ih

/-- Relational `ForcesEq` taking `(P, le)` as ordinary `ZFSet` arguments. -/
def ForcesEqRel (M : Set ZFSet.{u}) [TransitiveModel M] (P le p a b : ZFSet.{u}) : Prop :=
  ∃ poset : ForcingPoset M, poset.P = P ∧ poset.le = le ∧ ForcesEq poset p a b

/-- Relational `ForcesMem` taking `(P, le)` as ordinary `ZFSet` arguments. -/
def ForcesMemRel (M : Set ZFSet.{u}) [TransitiveModel M] (P le p σ τ : ZFSet.{u}) : Prop :=
  ∃ poset : ForcingPoset M, poset.P = P ∧ poset.le = le ∧ ForcesMem poset p σ τ

/-- Relational `D0F.Forces` taking `(P, le)` as ordinary `ZFSet` arguments. -/
def ForcesD0Rel (M : Set ZFSet.{u}) [TransitiveModel M] (φ : D0F)
    (P le p : ZFSet.{u}) (env : ℕ → ZFSet.{u}) : Prop :=
  ∃ poset : ForcingPoset M, poset.P = P ∧ poset.le = le ∧ φ.Forces poset p env

/-- Agreement between `ForcesEqRel` and `ForcesEq` for any `poset : ForcingPoset M`. -/
theorem forcesEqRel_iff {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {p a b : ZFSet.{u}} :
    ForcesEqRel M poset.P poset.le p a b ↔ ForcesEq poset p a b :=
  ⟨fun ⟨_, hP, hL, h⟩ ↦ (forcesEq_congr_poset hP hL).mp h, fun h ↦ ⟨poset, rfl, rfl, h⟩⟩

/-- Agreement between `ForcesMemRel` and `ForcesMem` for any `poset : ForcingPoset M`. -/
theorem forcesMemRel_iff {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {p σ τ : ZFSet.{u}} :
    ForcesMemRel M poset.P poset.le p σ τ ↔ ForcesMem poset p σ τ :=
  ⟨fun ⟨_, hP, hL, h⟩ ↦ (forcesMem_congr_poset hP hL).mp h, fun h ↦ ⟨poset, rfl, rfl, h⟩⟩

/-- Agreement between `ForcesD0Rel` and `D0F.Forces` for any `poset : ForcingPoset M`. -/
theorem forcesD0Rel_iff {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (φ : D0F) {p : ZFSet.{u}} {env : ℕ → ZFSet.{u}} :
    ForcesD0Rel M φ poset.P poset.le p env ↔ φ.Forces poset p env :=
  ⟨fun ⟨_, hP, hL, h⟩ ↦ (D0F.forces_congr_poset hP hL φ).mp h, fun h ↦ ⟨poset, rfl, rfl, h⟩⟩

/-! ### 3. `HThetaFormula` and `HThetaTerm` -/

/-- A predicate realized by a `ZFFormula` on `heredCardLtIn M θ` for all
assignments taking values in `heredCardLtIn M θ`. -/
structure HThetaFormula (M : Set ZFSet.{u}) [TransitiveModel M] (θ : ZFSet.{u})
    (P : (ℕ → ZFSet.{u}) → Prop) : Prop where
  /-- Backing first-order formula realized on `H(θ)^M`. -/
  exists_formula : ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u},
    (∀ i, ρ i ∈ heredCardLtIn M θ) →
    (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ P ρ)

/-- A term staying in `heredCardLtIn M θ` whose graph is an `HThetaFormula`. -/
structure HThetaTerm (M : Set ZFSet.{u}) [TransitiveModel M] (θ : ZFSet.{u})
    (t : (ℕ → ZFSet.{u}) → ZFSet.{u}) : Prop where
  /-- Closure in `H(θ)^M`. -/
  mem : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn M θ) →
    t ρ ∈ heredCardLtIn M θ
  /-- Definability of the graph `ρ 0 = t (fun i ↦ ρ (i + 1))`. -/
  graph : HThetaFormula M θ (fun ρ ↦ ρ 0 = t (fun i ↦ ρ (i + 1)))

section Combinators

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ : ZFSet.{u}}

/-- Lift a `PureFormula` to `HThetaFormula M θ`. -/
theorem htheta_of_pureFormula {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (h : PureFormula P) :
    HThetaFormula M θ (P { z | z ∈ heredCardLtIn M θ }) := by
  obtain ⟨φ, hφ⟩ := h
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  exact ⟨φ, fun ρ hρ ↦ hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv ↦ hHTrans _ hu hv) ρ hρ⟩

/-- Lift a `PureDelta0` predicate to `HThetaFormula M θ`. -/
theorem htheta_of_pureDelta0 {P : (ℕ → ZFSet.{u}) → Prop}
    (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (h : PureDelta0 P) :
    HThetaFormula M θ P :=
  htheta_of_pureFormula hθM hθCard h.toPureFormula

/-- Lift a `PureFormula` to `HThetaFormula M θ` (alias matching requested API). -/
theorem PureFormula.toHThetaFormula {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (h : PureFormula P) :
    HThetaFormula M θ (P { z | z ∈ heredCardLtIn M θ }) :=
  htheta_of_pureFormula hθM hθCard h

/-- Lift a `PureDelta0` predicate to `HThetaFormula M θ` (alias matching requested API). -/
theorem PureDelta0.toHThetaFormula {P : (ℕ → ZFSet.{u}) → Prop}
    (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (h : PureDelta0 P) :
    HThetaFormula M θ P :=
  htheta_of_pureDelta0 hθM hθCard h

/-- Lift a `D0F` formula to `HThetaFormula M θ`. -/
theorem D0F.toHThetaFormula (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (φ : D0F) :
    HThetaFormula M θ (fun ρ ↦ φ.eval ρ) :=
  htheta_of_pureDelta0 hθM hθCard φ.toPureDelta0

/-- `HThetaFormula` is preserved by equivalence on `H(θ)^M`. -/
theorem HThetaFormula.of_iff {P Q : (ℕ → ZFSet.{u}) → Prop}
    (h : HThetaFormula M θ P)
    (he : ∀ ρ, (∀ i, ρ i ∈ heredCardLtIn M θ) → (P ρ ↔ Q ρ)) :
    HThetaFormula M θ Q := by
  obtain ⟨φ, hφ⟩ := h
  exact ⟨φ, fun ρ hρ ↦ (hφ ρ hρ).trans (he ρ hρ)⟩

/-- Logical truth. -/
theorem HThetaFormula.top : HThetaFormula M θ (fun _ ↦ True) :=
  ⟨.top, fun _ _ ↦ by simp [realize_top]⟩

/-- Logical falsehood. -/
theorem HThetaFormula.bot : HThetaFormula M θ (fun _ ↦ False) :=
  ⟨.bot, fun _ _ ↦ by simp [realize_bot]⟩

/-- Negation. -/
theorem HThetaFormula.not {P : (ℕ → ZFSet.{u}) → Prop}
    (h : HThetaFormula M θ P) : HThetaFormula M θ (fun ρ ↦ ¬ P ρ) := by
  obtain ⟨φ, hφ⟩ := h
  exact ⟨.not φ, fun ρ hρ ↦ not_congr (hφ ρ hρ)⟩

/-- Conjunction. -/
theorem HThetaFormula.and {P Q : (ℕ → ZFSet.{u}) → Prop}
    (hP : HThetaFormula M θ P) (hQ : HThetaFormula M θ Q) :
    HThetaFormula M θ (fun ρ ↦ P ρ ∧ Q ρ) := by
  obtain ⟨φ, hφ⟩ := hP; obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨.and φ ψ, fun ρ hρ ↦ and_congr (hφ ρ hρ) (hψ ρ hρ)⟩

/-- Disjunction. -/
theorem HThetaFormula.or {P Q : (ℕ → ZFSet.{u}) → Prop}
    (hP : HThetaFormula M θ P) (hQ : HThetaFormula M θ Q) :
    HThetaFormula M θ (fun ρ ↦ P ρ ∨ Q ρ) := by
  obtain ⟨φ, hφ⟩ := hP; obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨φ.or ψ, fun ρ hρ ↦ by rw [realize_or, hφ ρ hρ, hψ ρ hρ]⟩

/-- Implication. -/
theorem HThetaFormula.imp {P Q : (ℕ → ZFSet.{u}) → Prop}
    (hP : HThetaFormula M θ P) (hQ : HThetaFormula M θ Q) :
    HThetaFormula M θ (fun ρ ↦ P ρ → Q ρ) := by
  obtain ⟨φ, hφ⟩ := hP; obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨φ.imp ψ, fun ρ hρ ↦ by rw [realize_imp, hφ ρ hρ, hψ ρ hρ]⟩

/-- Biconditional. -/
theorem HThetaFormula.iff {P Q : (ℕ → ZFSet.{u}) → Prop}
    (hP : HThetaFormula M θ P) (hQ : HThetaFormula M θ Q) :
    HThetaFormula M θ (fun ρ ↦ P ρ ↔ Q ρ) := by
  obtain ⟨φ, hφ⟩ := hP; obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨φ.iff ψ, fun ρ hρ ↦ by rw [realize_iff, hφ ρ hρ, hψ ρ hρ]⟩

/-- Variable reindexing. -/
theorem HThetaFormula.reindex {P : (ℕ → ZFSet.{u}) → Prop}
    (h : HThetaFormula M θ P) (f : ℕ → ℕ) :
    HThetaFormula M θ (fun ρ ↦ P (ρ ∘ f)) := by
  obtain ⟨φ, hφ⟩ := h
  exact ⟨φ.reindex f, fun ρ hρ ↦ by
    rw [realize_reindex]; exact hφ (ρ ∘ f) fun i ↦ hρ (f i)⟩

/-- Shift all free variables up by `n`. -/
theorem HThetaFormula.shiftN {P : (ℕ → ZFSet.{u}) → Prop}
    (h : HThetaFormula M θ P) (n : ℕ) :
    HThetaFormula M θ (fun ρ ↦ P (fun i ↦ ρ (i + n))) :=
  h.reindex (· + n)

/-- Unbounded existential quantifier over `H(θ)^M`. -/
theorem HThetaFormula.ex {P : (ℕ → ZFSet.{u}) → Prop}
    (h : HThetaFormula M θ P) :
    HThetaFormula M θ (fun ρ ↦ ∃ x ∈ heredCardLtIn M θ, P (envCons x ρ)) := by
  obtain ⟨φ, hφ⟩ := h
  refine ⟨.ex φ, fun ρ hρ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦ hφ (envCons x ρ) ?_⟩
  intro i; cases i with | zero => exact hx | succ j => exact hρ j

/-- Unbounded universal quantifier over `H(θ)^M`. -/
theorem HThetaFormula.all {P : (ℕ → ZFSet.{u}) → Prop}
    (h : HThetaFormula M θ P) :
    HThetaFormula M θ (fun ρ ↦ ∀ x ∈ heredCardLtIn M θ, P (envCons x ρ)) := by
  obtain ⟨φ, hφ⟩ := h
  refine ⟨.all φ, fun ρ hρ ↦ ?_⟩
  rw [realize_all]
  refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ hφ (envCons x ρ) ?_
  intro i; cases i with | zero => exact hx | succ j => exact hρ j

/-- Bounded existential quantifier `∃ x ∈ ρ k, P (envCons x ρ)`. -/
theorem HThetaFormula.bex (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (h : HThetaFormula M θ P) :
    HThetaFormula M θ (fun ρ ↦ ∃ x ∈ ρ k, P (envCons x ρ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } := fun _ _ hu hv ↦ hHTrans _ hu hv
  obtain ⟨φ, hφ⟩ := h
  refine ⟨ZFFormula.bex k φ, fun ρ hρ ↦ ?_⟩
  rw [realize_bex_of_transitive hT (hρ k)]
  refine exists_congr fun x ↦ and_congr_right fun hx ↦ hφ (envCons x ρ) ?_
  intro i; cases i with | zero => exact hHTrans _ (hρ k) hx | succ j => exact hρ j

/-- Bounded universal quantifier `∀ x ∈ ρ k, P (envCons x ρ)`. -/
theorem HThetaFormula.ball (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (k : ℕ)
    {P : (ℕ → ZFSet.{u}) → Prop} (h : HThetaFormula M θ P) :
    HThetaFormula M θ (fun ρ ↦ ∀ x ∈ ρ k, P (envCons x ρ)) :=
  (HThetaFormula.bex hθM hθCard k h.not).not.of_iff fun _ _ ↦ by push Not; rfl

/-- Atomic membership `ρ i ∈ ρ j`. -/
theorem HThetaFormula.memVar (i j : ℕ) :
    HThetaFormula M θ (fun ρ ↦ ρ i ∈ ρ j) :=
  ⟨.mem i j, fun _ _ ↦ Iff.rfl⟩

/-- Atomic equality `ρ i = ρ j`. -/
theorem HThetaFormula.eqVar (i j : ℕ) :
    HThetaFormula M θ (fun ρ ↦ ρ i = ρ j) :=
  ⟨.eq i j, fun _ _ ↦ Iff.rfl⟩

/-- Atomic disequality `ρ i ≠ ρ j`. -/
theorem HThetaFormula.neVar (i j : ℕ) :
    HThetaFormula M θ (fun ρ ↦ ρ i ≠ ρ j) :=
  (HThetaFormula.eqVar i j).not

/-- Atomic subset `ρ i ⊆ ρ j`. -/
theorem HThetaFormula.subVar (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ) (i j : ℕ) :
    HThetaFormula M θ (fun ρ ↦ ρ i ⊆ ρ j) :=
  htheta_of_pureDelta0 hθM hθCard (Forcing.PureDelta0.subset i j)

/-! ### 4. `HThetaTerm` combinators and `app₁..app₄` -/

/-- Rewrite an `HThetaTerm` along a pointwise equality on `H(θ)^M`. -/
theorem HThetaTerm.of_eq {t₁ t₂ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : HThetaTerm M θ t₁)
    (he : ∀ ρ, (∀ i, ρ i ∈ heredCardLtIn M θ) → t₁ ρ = t₂ ρ) :
    HThetaTerm M θ t₂ :=
  ⟨fun ρ hρ ↦ he ρ hρ ▸ h.mem ρ hρ,
    h.graph.of_iff fun ρ hρ ↦ by rw [he (fun i ↦ ρ (i + 1)) fun i ↦ hρ (i + 1)]⟩

/-- Reindex an `HThetaTerm`. -/
theorem HThetaTerm.reindex {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : HThetaTerm M θ t) (f : ℕ → ℕ) :
    HThetaTerm M θ (fun ρ ↦ t (ρ ∘ f)) :=
  ⟨fun ρ hρ ↦ h.mem (ρ ∘ f) fun i ↦ hρ (f i),
    (h.graph.reindex (liftMap f)).of_iff fun ρ _ ↦ by
      have hc : (ρ ∘ liftMap f) 0 = ρ 0 := rfl
      have hs : (fun i ↦ (ρ ∘ liftMap f) (i + 1)) = (fun i ↦ ρ (i + 1)) ∘ f := rfl
      rw [hc, hs]⟩

/-- Shift an `HThetaTerm` across one bound variable. -/
theorem HThetaTerm.shift {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : HThetaTerm M θ t) : HThetaTerm M θ (fun ρ ↦ t (fun i ↦ ρ (i + 1))) :=
  h.reindex (· + 1)

/-- Shift an `HThetaTerm` across `n` bound variables. -/
theorem HThetaTerm.shiftN {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : HThetaTerm M θ t) (n : ℕ) :
    HThetaTerm M θ (fun ρ ↦ t (fun i ↦ ρ (i + n))) :=
  h.reindex (· + n)

/-- Variable term `ρ i`. -/
theorem HThetaTerm.var (i : ℕ) : HThetaTerm M θ (fun ρ ↦ ρ i) :=
  ⟨fun _ hρ ↦ hρ i, HThetaFormula.eqVar 0 (i + 1)⟩

/-- Substitute one `HThetaTerm` into a unary `HThetaFormula`. -/
theorem HThetaFormula.app₁ {R : ZFSet.{u} → Prop}
    {t₁ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : HThetaFormula M θ (fun ρ ↦ R (ρ 0))) (h₁ : HThetaTerm M θ t₁) :
    HThetaFormula M θ (fun ρ ↦ R (t₁ ρ)) :=
  (HThetaFormula.ex (h₁.graph.and h)).of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, e₁, hr⟩ ↦ e₁ ▸ hr, fun hr ↦ ⟨_, h₁.mem ρ hρ, rfl, hr⟩⟩

/-- Substitute two `HThetaTerm`s into a binary `HThetaFormula`. -/
theorem HThetaFormula.app₂ {R : ZFSet.{u} → ZFSet.{u} → Prop}
    {t₁ t₂ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : HThetaFormula M θ (fun ρ ↦ R (ρ 0) (ρ 1)))
    (h₁ : HThetaTerm M θ t₁) (h₂ : HThetaTerm M θ t₂) :
    HThetaFormula M θ (fun ρ ↦ R (t₁ ρ) (t₂ ρ)) := by
  have q₁ := HThetaFormula.ex (h₂.shift.graph.and
    (h.reindex fun | 0 => 1 | _ => 0))
  exact (HThetaFormula.ex (h₁.graph.and q₁)).of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, e₁, _, _, e₂, hr⟩ ↦ e₁ ▸ e₂ ▸ hr,
     fun hr ↦ ⟨_, h₁.mem ρ hρ, rfl, _, h₂.mem ρ hρ, rfl, hr⟩⟩

/-- Substitute three `HThetaTerm`s into a 3-ary `HThetaFormula`. -/
theorem HThetaFormula.app₃ {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {t₁ t₂ t₃ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : HThetaFormula M θ (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2)))
    (h₁ : HThetaTerm M θ t₁) (h₂ : HThetaTerm M θ t₂) (h₃ : HThetaTerm M θ t₃) :
    HThetaFormula M θ (fun ρ ↦ R (t₁ ρ) (t₂ ρ) (t₃ ρ)) := by
  have q₂ := HThetaFormula.ex ((h₃.shiftN 2).graph.and
    (h.reindex fun | 0 => 2 | 1 => 1 | _ => 0))
  have q₁ := HThetaFormula.ex (h₂.shift.graph.and q₂)
  exact (HThetaFormula.ex (h₁.graph.and q₁)).of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, e₁, _, _, e₂, _, _, e₃, hr⟩ ↦ e₁ ▸ e₂ ▸ e₃ ▸ hr,
     fun hr ↦ ⟨_, h₁.mem ρ hρ, rfl, _, h₂.mem ρ hρ, rfl,
       _, h₃.mem ρ hρ, rfl, hr⟩⟩

/-- Substitute four `HThetaTerm`s into a 4-ary `HThetaFormula`. -/
theorem HThetaFormula.app₄ {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {t₁ t₂ t₃ t₄ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h : HThetaFormula M θ (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (h₁ : HThetaTerm M θ t₁) (h₂ : HThetaTerm M θ t₂)
    (h₃ : HThetaTerm M θ t₃) (h₄ : HThetaTerm M θ t₄) :
    HThetaFormula M θ (fun ρ ↦ R (t₁ ρ) (t₂ ρ) (t₃ ρ) (t₄ ρ)) := by
  have q₃ := HThetaFormula.ex ((h₄.shiftN 3).graph.and
    (h.reindex fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0))
  have q₂ := HThetaFormula.ex ((h₃.shiftN 2).graph.and q₃)
  have q₁ := HThetaFormula.ex (h₂.shift.graph.and q₂)
  exact (HThetaFormula.ex (h₁.graph.and q₁)).of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, e₁, _, _, e₂, _, _, e₃, _, _, e₄, hr⟩ ↦ e₁ ▸ e₂ ▸ e₃ ▸ e₄ ▸ hr,
     fun hr ↦ ⟨_, h₁.mem ρ hρ, rfl, _, h₂.mem ρ hρ, rfl,
       _, h₃.mem ρ hρ, rfl, _, h₄.mem ρ hρ, rfl, hr⟩⟩

/-- Membership between two `HThetaTerm`s. -/
theorem HThetaFormula.mem {t₁ t₂ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : HThetaTerm M θ t₁) (h₂ : HThetaTerm M θ t₂) :
    HThetaFormula M θ (fun ρ ↦ t₁ ρ ∈ t₂ ρ) :=
  HThetaFormula.app₂ (R := (· ∈ ·)) (HThetaFormula.memVar 0 1) h₁ h₂

/-- Equality between two `HThetaTerm`s. -/
theorem HThetaFormula.eq {t₁ t₂ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : HThetaTerm M θ t₁) (h₂ : HThetaTerm M θ t₂) :
    HThetaFormula M θ (fun ρ ↦ t₁ ρ = t₂ ρ) :=
  HThetaFormula.app₂ (R := (· = ·)) (HThetaFormula.eqVar 0 1) h₁ h₂

/-- Disequality between two `HThetaTerm`s. -/
theorem HThetaFormula.ne {t₁ t₂ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : HThetaTerm M θ t₁) (h₂ : HThetaTerm M θ t₂) :
    HThetaFormula M θ (fun ρ ↦ t₁ ρ ≠ t₂ ρ) :=
  (HThetaFormula.eq h₁ h₂).not

/-- Subset between two `HThetaTerm`s. -/
theorem HThetaFormula.sub (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {t₁ t₂ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : HThetaTerm M θ t₁) (h₂ : HThetaTerm M θ t₂) :
    HThetaFormula M θ (fun ρ ↦ t₁ ρ ⊆ t₂ ρ) :=
  HThetaFormula.app₂ (R := (· ⊆ ·)) (HThetaFormula.subVar hθM hθCard 0 1) h₁ h₂

/-- Bounded existential over an `HThetaTerm`. -/
theorem HThetaFormula.bexTerm (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ht : HThetaTerm M θ t) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ (fun ρ ↦ ∃ x ∈ t ρ, P (envCons x ρ)) :=
  (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) ht.shift).and hP)).of_iff fun ρ hρ ↦ by
    have hHTrans := heredCardLtIn_isTransitive hθM hθCard
    exact ⟨fun ⟨x, _, hx, hp⟩ ↦ ⟨x, hx, hp⟩,
      fun ⟨x, hx, hp⟩ ↦ ⟨x, hHTrans _ (ht.mem ρ hρ) hx, hx, hp⟩⟩

/-- Bounded universal over an `HThetaTerm`. -/
theorem HThetaFormula.ballTerm (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ht : HThetaTerm M θ t) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ (fun ρ ↦ ∀ x ∈ t ρ, P (envCons x ρ)) :=
  (HThetaFormula.bexTerm hθM hθCard ht hP.not).not.of_iff fun _ _ ↦ by push Not; rfl

/-! ### 5. `HThetaTerm` instances -/

/-- Empty set term `∅`. -/
theorem HThetaTerm.empty (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) : HThetaTerm M θ (fun _ ↦ (∅ : ZFSet.{u})) :=
  ⟨fun _ _ ↦ empty_mem_heredCardLtIn hθM hθCard hωθ,
    htheta_of_pureDelta0 hθM hθCard (Forcing.PureDelta0.isEmpty 0)⟩

/-- `ω` term. -/
theorem HThetaTerm.omega (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) : HThetaTerm M θ (fun _ ↦ ZFSet.omega.{u}) :=
  ⟨fun _ _ ↦ omega_mem_heredCardLtIn hθM hθCard hωθ,
    htheta_of_pureDelta0 hθM hθCard (Forcing.PureDelta0.isOmega 0)⟩

/-- Finite ordinal term `zfNat n`. -/
theorem HThetaTerm.zfNat (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (n : ℕ) : HThetaTerm M θ (fun _ ↦ zfNat.{u} n) :=
  ⟨fun _ _ ↦ zfNat_mem_heredCardLtIn_h hθM hθReg hωθ n,
    htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isNat n 0)⟩

/-- Ordered pair term `ZFSet.pair t s`. -/
theorem HThetaTerm.pair (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) (hs : HThetaTerm M θ s) :
    HThetaTerm M θ (fun ρ ↦ ZFSet.pair (t ρ) (s ρ)) :=
  ⟨fun ρ hρ ↦ pair_mem_heredCardLtIn hθM hθReg hωθ (ht.mem ρ hρ) (hs.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y a b ↦ y = ZFSet.pair a b)
      (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isPair 1 2 0))
      (HThetaTerm.var 0) ht.shift hs.shift⟩

/-- Insertion term `insert t s`. -/
theorem HThetaTerm.insert (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) (hs : HThetaTerm M θ s) :
    HThetaTerm M θ (fun ρ ↦ insert (t ρ) (s ρ)) :=
  ⟨fun ρ hρ ↦ insert_mem_heredCardLtIn hθM hθReg hωθ (ht.mem ρ hρ) (hs.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y a b ↦ y = Insert.insert a b)
      (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isInsert 1 2 0))
      (HThetaTerm.var 0) ht.shift hs.shift⟩

/-- Singleton term `{t}`. -/
theorem HThetaTerm.singleton (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) : HThetaTerm M θ (fun ρ ↦ ({t ρ} : ZFSet.{u})) :=
  (HThetaTerm.insert hθM hθReg hωθ ht (HThetaTerm.empty hθM hθReg.1 hωθ)).of_eq
    fun _ _ ↦ by ext z; simp [ZFSet.mem_singleton]

/-- Unordered pair term `{t, s}`. -/
theorem HThetaTerm.upair (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) (hs : HThetaTerm M θ s) :
    HThetaTerm M θ (fun ρ ↦ ({t ρ, s ρ} : ZFSet.{u})) :=
  HThetaTerm.insert hθM hθReg hωθ ht (HThetaTerm.singleton hθM hθReg hωθ hs)

/-- Union term `t ∪ s`. -/
theorem HThetaTerm.union (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) (hs : HThetaTerm M θ s) :
    HThetaTerm M θ (fun ρ ↦ t ρ ∪ s ρ) :=
  ⟨fun ρ hρ ↦ union_mem_heredCardLtIn hθM hθReg hωθ (ht.mem ρ hρ) (hs.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y a b ↦ y = a ∪ b)
      (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isUnion 1 2 0))
      (HThetaTerm.var 0) ht.shift hs.shift⟩

/-- Intersection term `t ∩ s`. -/
theorem HThetaTerm.inter (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) (hs : HThetaTerm M θ s) :
    HThetaTerm M θ (fun ρ ↦ t ρ ∩ s ρ) := by
  have hd : Forcing.PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ρ 1 ∩ ρ 2) :=
    ((Forcing.PureDelta0.ball 0 ((Forcing.PureDelta0.mem 0 2).and
        (Forcing.PureDelta0.mem 0 3))).and
      (Forcing.PureDelta0.ball 1 ((Forcing.PureDelta0.mem 0 3).imp
        (Forcing.PureDelta0.mem 0 1)))).of_iff fun _ ↦ by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_inter]
        exact ⟨h1 z, fun ⟨ha, hb⟩ ↦ h2 z ha hb⟩
      · intro he; rw [he]
        exact ⟨fun _ hz ↦ ZFSet.mem_inter.mp hz,
          fun _ ha hb ↦ ZFSet.mem_inter.mpr ⟨ha, hb⟩⟩
  exact ⟨fun ρ hρ ↦ inter_mem_heredCardLtIn_h hθM hθCard (ht.mem ρ hρ) (hs.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y a b ↦ y = a ∩ b)
      (htheta_of_pureDelta0 hθM hθCard hd) (HThetaTerm.var 0) ht.shift hs.shift⟩

/-- Set difference term `t \ s`. -/
theorem HThetaTerm.sdiff (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) (hs : HThetaTerm M θ s) :
    HThetaTerm M θ (fun ρ ↦ t ρ \ s ρ) := by
  have hd : Forcing.PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ρ 1 \ ρ 2) :=
    ((Forcing.PureDelta0.ball 0 ((Forcing.PureDelta0.mem 0 2).and
        (Forcing.PureDelta0.mem 0 3).not)).and
      (Forcing.PureDelta0.ball 1 ((Forcing.PureDelta0.mem 0 3).not.imp
        (Forcing.PureDelta0.mem 0 1)))).of_iff fun _ ↦ by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sdiff]
        exact ⟨h1 z, fun ⟨ha, hb⟩ ↦ h2 z ha hb⟩
      · intro he; rw [he]
        exact ⟨fun _ hz ↦ ZFSet.mem_sdiff.mp hz,
          fun _ ha hb ↦ ZFSet.mem_sdiff.mpr ⟨ha, hb⟩⟩
  exact ⟨fun ρ hρ ↦ sdiff_mem_heredCardLtIn_h hθM hθCard (ht.mem ρ hρ) (hs.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y a b ↦ y = a \ b)
      (htheta_of_pureDelta0 hθM hθCard hd) (HThetaTerm.var 0) ht.shift hs.shift⟩

/-- Arbitrary union term `⋃₀ t`. -/
theorem HThetaTerm.sUnion (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) : HThetaTerm M θ (fun ρ ↦ ZFSet.sUnion (t ρ)) :=
  ⟨fun ρ hρ ↦ sUnion_mem_heredCardLtIn hθM hθReg hωθ (ht.mem ρ hρ),
    HThetaFormula.app₂ (R := fun y a ↦ y = ZFSet.sUnion a)
      (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isSUnion 1 0))
      (HThetaTerm.var 0) ht.shift⟩

/-- Domain term `dom t`. -/
theorem HThetaTerm.dom (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : HThetaTerm M θ t) :
    HThetaTerm M θ (fun ρ ↦ Forcing.dom (t ρ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  have hrel : HThetaFormula M θ (fun ρ ↦ ρ 0 = Forcing.dom (ρ 1)) := by
    have hf : HThetaFormula M θ (fun ρ ↦
        ∀ z ∈ heredCardLtIn M θ, z ∈ ρ 0 ↔
          ∃ p ∈ ρ 1, ∃ y ∈ heredCardLtIn M θ, p = ZFSet.pair z y) :=
      HThetaFormula.all ((HThetaFormula.memVar 0 1).iff
        (HThetaFormula.bex hθM hθCard 2
          (HThetaFormula.ex (htheta_of_pureDelta0 hθM hθCard (Forcing.PureDelta0.isPair 2 0 1)))))
    exact hf.of_iff fun ρ hρ ↦ by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ heredCardLtIn M θ
        · rw [h z hz, mem_dom]
          exact ⟨fun ⟨p, hp, y, _, he⟩ ↦ ⟨y, he ▸ hp⟩,
            fun ⟨y, hy⟩ ↦ ⟨ZFSet.pair z y, hy, y,
              snd_mem_heredCardLtIn_h hθM hθCard (hHTrans _ (hρ 1) hy), rfl⟩⟩
        · exact ⟨fun hm ↦ (hz (hHTrans _ (hρ 0) hm)).elim,
            fun hm ↦ (hz (hHTrans _ (dom_mem_heredCardLtIn_h hθM hθCard (hρ 1)) hm)).elim⟩
      · intro he z _; rw [he, mem_dom]
        exact ⟨fun ⟨y, hy⟩ ↦ ⟨ZFSet.pair z y, hy, y,
            snd_mem_heredCardLtIn_h hθM hθCard (hHTrans _ (hρ 1) hy), rfl⟩,
          fun ⟨p, hp, y, _, he'⟩ ↦ ⟨y, he' ▸ hp⟩⟩
  exact ⟨fun ρ hρ ↦ dom_mem_heredCardLtIn_h hθM hθCard (ht.mem ρ hρ),
    HThetaFormula.app₂ (R := fun y a ↦ y = Forcing.dom a) hrel (HThetaTerm.var 0) ht.shift⟩

/-- Range term `ran t`. -/
theorem HThetaTerm.ran (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : HThetaTerm M θ t) :
    HThetaTerm M θ (fun ρ ↦ Forcing.ran (t ρ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  have hrel : HThetaFormula M θ (fun ρ ↦ ρ 0 = Forcing.ran (ρ 1)) := by
    have hf : HThetaFormula M θ (fun ρ ↦
        ∀ z ∈ heredCardLtIn M θ, z ∈ ρ 0 ↔
          ∃ p ∈ ρ 1, ∃ x ∈ heredCardLtIn M θ, p = ZFSet.pair x z) :=
      HThetaFormula.all ((HThetaFormula.memVar 0 1).iff
        (HThetaFormula.bex hθM hθCard 2
          (HThetaFormula.ex (htheta_of_pureDelta0 hθM hθCard (Forcing.PureDelta0.isPair 0 2 1)))))
    exact hf.of_iff fun ρ hρ ↦ by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ heredCardLtIn M θ
        · rw [h z hz, mem_ran]
          exact ⟨fun ⟨p, hp, x, _, he⟩ ↦ ⟨x, he ▸ hp⟩,
            fun ⟨x, hx⟩ ↦ ⟨ZFSet.pair x z, hx, x,
              fst_mem_heredCardLtIn_h hθM hθCard (hHTrans _ (hρ 1) hx), rfl⟩⟩
        · exact ⟨fun hm ↦ (hz (hHTrans _ (hρ 0) hm)).elim,
            fun hm ↦ (hz (hHTrans _ (ran_mem_heredCardLtIn_h hθM hθCard (hρ 1)) hm)).elim⟩
      · intro he z _; rw [he, mem_ran]
        exact ⟨fun ⟨x, hx⟩ ↦ ⟨ZFSet.pair x z, hx, x,
            fst_mem_heredCardLtIn_h hθM hθCard (hHTrans _ (hρ 1) hx), rfl⟩,
          fun ⟨p, hp, x, _, he'⟩ ↦ ⟨x, he' ▸ hp⟩⟩
  exact ⟨fun ρ hρ ↦ ran_mem_heredCardLtIn_h hθM hθCard (ht.mem ρ hρ),
    HThetaFormula.app₂ (R := fun y a ↦ y = Forcing.ran a) hrel (HThetaTerm.var 0) ht.shift⟩

/-- Function application term `apply t s`. -/
theorem HThetaTerm.apply (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) (hs : HThetaTerm M θ s) :
    HThetaTerm M θ (fun ρ ↦ Forcing.apply (t ρ) (s ρ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  have hrel : HThetaFormula M θ (fun ρ ↦ ρ 0 = Forcing.apply (ρ 1) (ρ 2)) := by
    have hf : HThetaFormula M θ (fun ρ ↦
        ∀ z ∈ heredCardLtIn M θ, z ∈ ρ 0 ↔
          ∃ p ∈ ρ 1, ∃ w ∈ heredCardLtIn M θ, p = ZFSet.pair (ρ 2) w ∧ z ∈ w) :=
      HThetaFormula.all ((HThetaFormula.memVar 0 1).iff
        (HThetaFormula.bex hθM hθCard 2
          (HThetaFormula.ex
            ((htheta_of_pureDelta0 hθM hθCard (Forcing.PureDelta0.isPair 5 0 1)).and
              (HThetaFormula.memVar 2 0)))))
    exact hf.of_iff fun ρ hρ ↦ by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ heredCardLtIn M θ
        · rw [h z hz, Forcing.apply, ZFSet.mem_sUnion]
          constructor
          · rintro ⟨p, hp, w, _, he, hzw⟩
            have hpw : ZFSet.pair (ρ 2) w ∈ ρ 1 := he ▸ hp
            exact ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hpw⟩, hpw⟩, hzw⟩
          · rintro ⟨w, hw, hzw⟩
            have hpw := (ZFSet.mem_sep.mp hw).2
            exact ⟨ZFSet.pair (ρ 2) w, hpw, w,
              snd_mem_heredCardLtIn_h hθM hθCard (hHTrans _ (hρ 1) hpw), rfl, hzw⟩
        · exact ⟨fun hm ↦ (hz (hHTrans _ (hρ 0) hm)).elim,
            fun hm ↦ (hz (hHTrans _
              (apply_mem_heredCardLtIn_h hθM hθCard (hρ 1) (hρ 2)) hm)).elim⟩
      · intro he z _; rw [he, Forcing.apply, ZFSet.mem_sUnion]
        constructor
        · rintro ⟨w, hw, hzw⟩
          have hpw := (ZFSet.mem_sep.mp hw).2
          exact ⟨ZFSet.pair (ρ 2) w, hpw, w,
            snd_mem_heredCardLtIn_h hθM hθCard (hHTrans _ (hρ 1) hpw), rfl, hzw⟩
        · rintro ⟨p, hp, w, _, he', hzw⟩
          have hpw : ZFSet.pair (ρ 2) w ∈ ρ 1 := he' ▸ hp
          exact ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hpw⟩, hpw⟩, hzw⟩
  exact ⟨fun ρ hρ ↦ apply_mem_heredCardLtIn_h hθM hθCard (ht.mem ρ hρ) (hs.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y a b ↦ y = Forcing.apply a b) hrel
      (HThetaTerm.var 0) ht.shift hs.shift⟩

/-- Restriction term `restrict t s`. -/
theorem HThetaTerm.restrict (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) (hs : HThetaTerm M θ s) :
    HThetaTerm M θ (fun ρ ↦ Forcing.restrict (t ρ) (s ρ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  have hrel : HThetaFormula M θ (fun ρ ↦ ρ 0 = Forcing.restrict (ρ 1) (ρ 2)) := by
    have hf : HThetaFormula M θ (fun ρ ↦
        ∀ z ∈ heredCardLtIn M θ, z ∈ ρ 0 ↔
          z ∈ ρ 1 ∧ ∃ a ∈ ρ 2, ∃ b ∈ heredCardLtIn M θ, z = ZFSet.pair a b) :=
      HThetaFormula.all ((HThetaFormula.memVar 0 1).iff
        ((HThetaFormula.memVar 0 2).and
          (HThetaFormula.bex hθM hθCard 3
            (HThetaFormula.ex
              (htheta_of_pureDelta0 hθM hθCard (Forcing.PureDelta0.isPair 1 0 2))))))
    exact hf.of_iff fun ρ hρ ↦ by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ heredCardLtIn M θ
        · rw [h z hz, mem_restrict]
          exact and_congr_right fun hz1 ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
            ⟨fun ⟨b, _, he⟩ ↦ ⟨b, he⟩, fun ⟨b, he⟩ ↦
              ⟨b, snd_mem_heredCardLtIn_h hθM hθCard (he ▸ hHTrans _ (hρ 1) hz1), he⟩⟩
        · exact ⟨fun hm ↦ (hz (hHTrans _ (hρ 0) hm)).elim,
            fun hm ↦ (hz (hHTrans _
              (restrict_mem_heredCardLtIn_h hθM hθCard (hρ 1) (hρ 2)) hm)).elim⟩
      · intro he z hz; rw [he, mem_restrict]
        exact and_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
          ⟨fun ⟨b, he'⟩ ↦ ⟨b, snd_mem_heredCardLtIn_h hθM hθCard (he' ▸ hz), he'⟩,
           fun ⟨b, _, he'⟩ ↦ ⟨b, he'⟩⟩
  exact ⟨fun ρ hρ ↦ restrict_mem_heredCardLtIn_h hθM hθCard (ht.mem ρ hρ) (hs.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y a b ↦ y = Forcing.restrict a b) hrel
      (HThetaTerm.var 0) ht.shift hs.shift⟩

/-- Cartesian product term `ZFSet.prod t s`. -/
theorem HThetaTerm.prod (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ t) (hs : HThetaTerm M θ s) :
    HThetaTerm M θ (fun ρ ↦ ZFSet.prod (t ρ) (s ρ)) := by
  have hd : Forcing.PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ZFSet.prod (ρ 1) (ρ 2)) :=
    ((Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.bex 2 (Forcing.PureDelta0.bex 4
      (Forcing.PureDelta0.isPair 1 0 2)))).and
      (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 3 (Forcing.PureDelta0.bex 2
        (Forcing.PureDelta0.isPair 2 1 0))))).of_iff fun _ ↦ by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_prod]
        exact ⟨h1 z, fun ⟨a, ha, b, hb, hz⟩ ↦ let ⟨w, hw, he⟩ := h2 a ha b hb; hz ▸ he ▸ hw⟩
      · intro he; rw [he]
        exact ⟨fun _ hz ↦ by
            obtain ⟨a, ha, b, hb, h⟩ := ZFSet.mem_prod.mp hz; exact ⟨a, ha, b, hb, h⟩,
          fun a ha b hb ↦ ⟨ZFSet.pair a b, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, rfl⟩⟩
  exact ⟨fun ρ hρ ↦ prod_mem_heredCardLtIn hθM hθReg hωθ (ht.mem ρ hρ) (hs.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y a b ↦ y = ZFSet.prod a b)
      (htheta_of_pureDelta0 hθM hθReg.1 hd) (HThetaTerm.var 0) ht.shift hs.shift⟩

/-- Canonical check-name term `check t_one t_x`. -/
theorem HThetaTerm.check (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {tone tx : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht1 : HThetaTerm M θ tone) (htx : HThetaTerm M θ tx) :
    HThetaTerm M θ (fun ρ ↦ Forcing.check (tone ρ) (tx ρ)) := by
  have hrel : HThetaFormula M θ (fun ρ ↦ ρ 0 = Forcing.check (ρ 1) (ρ 2)) := by
    obtain ⟨φ, hφ⟩ := exists_formula_check_H (M := M)
    refine ⟨φ.reindex fun | 0 => 1 | 1 => 2 | _ => 0, fun ρ hρ ↦ ?_⟩
    rw [realize_reindex]
    exact hφ hθM hθReg hωθ (hρ 1) (hρ 2) (hρ 0) _ rfl rfl rfl
      fun i ↦ by rcases i with _ | _ | _ <;> first | exact hρ 1 | exact hρ 2 | exact hρ 0
  exact ⟨fun ρ hρ ↦ check_mem_heredCardLtIn hθM hθReg hωθ (ht1.mem ρ hρ) (htx.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y o x ↦ y = Forcing.check o x) hrel
      (HThetaTerm.var 0) ht1.shift htx.shift⟩

/-- Generic normalization term `normElemFn t_one t_p`. -/
theorem HThetaTerm.normElemFn (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {tone tp : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht1 : HThetaTerm M θ tone) (htp : HThetaTerm M θ tp) :
    HThetaTerm M θ (fun ρ ↦ Tools.normElemFn (tone ρ) (tp ρ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hrel : HThetaFormula M θ (fun ρ ↦ ρ 0 = Tools.normElemFn (ρ 1) (ρ 2)) := by
    have hf : HThetaFormula M θ (fun ρ ↦
        (ρ 2 = ρ 1 ∧ ρ 0 = ∅) ∨
        (ρ 2 ≠ ρ 1 ∧ ∀ z ∈ heredCardLtIn M θ, z ∈ ρ 0 ↔ z = ρ 2)) :=
      ((HThetaFormula.eqVar 2 1).and
        (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isEmpty 0))).or
      ((HThetaFormula.neVar 2 1).and
        (HThetaFormula.all ((HThetaFormula.memVar 0 1).iff (HThetaFormula.eqVar 0 3))))
    exact hf.of_iff fun ρ hρ ↦ by
      have hs : (∀ z ∈ heredCardLtIn M θ, z ∈ ρ 0 ↔ z = ρ 2) ↔ ρ 0 = {ρ 2} := by
        constructor
        · intro h; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ heredCardLtIn M θ
          · rw [ZFSet.mem_singleton]; exact h z hz
          · exact ⟨fun hm ↦ (hz (hHTrans _ (hρ 0) hm)).elim,
              fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 2)).elim⟩
        · intro he z _; rw [he, ZFSet.mem_singleton]
      rw [hs]
      unfold Tools.normElemFn
      split_ifs with h <;> simp [h]
  exact ⟨fun ρ hρ ↦ normElemFn_mem_heredCardLtIn_h hθM hθReg hωθ (htp.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y o p ↦ y = Tools.normElemFn o p) hrel
      (HThetaTerm.var 0) ht1.shift htp.shift⟩

/-! ### 6. Bridges from `ForcesEqRel`, `ForcesMemRel`, `ForcesD0Rel`, `Le`, `Compat` -/

/-- `HThetaFormula` for `ForcesEqRel M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)`. -/
theorem HThetaFormula.forcesEqRel (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) :
    HThetaFormula M θ (fun ρ ↦ ForcesEqRel M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq_H (M := M)
  obtain ⟨φP, hφP⟩ := htheta_of_pureDelta0 hθM hθReg.1 (pureDelta0_isForcingPosetRel 0 1)
  refine ⟨.and φP φEq, fun ρ hρ ↦ ?_⟩
  rw [realize_and, hφP ρ hρ]
  have h0M := ((mem_heredCardLtIn hθM hθReg.1).mp (hρ 0)).1
  have h1M := ((mem_heredCardLtIn hθM hθReg.1).mp (hρ 1)).1
  constructor
  · rintro ⟨hpos, heq⟩
    obtain ⟨poset, hP, hL⟩ := (isForcingPosetRel_iff h0M h1M).mp hpos
    exact ⟨poset, hP, hL,
      (hφEq hθM hθReg hωθ poset (hP.symm ▸ hρ 0) (hL.symm ▸ hρ 1)
        (hρ 2) (hρ 3) (hρ 4) ρ hP.symm hL.symm rfl rfl rfl hρ).mp heq⟩
  · rintro ⟨poset, hP, hL, heq⟩
    exact ⟨(isForcingPosetRel_iff h0M h1M).mpr ⟨poset, hP, hL⟩,
      (hφEq hθM hθReg hωθ poset (hP.symm ▸ hρ 0) (hL.symm ▸ hρ 1)
        (hρ 2) (hρ 3) (hρ 4) ρ hP.symm hL.symm rfl rfl rfl hρ).mpr heq⟩

/-- `HThetaFormula` for `ForcesMemRel M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)`. -/
theorem HThetaFormula.forcesMemRel (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) :
    HThetaFormula M θ (fun ρ ↦ ForcesMemRel M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  obtain ⟨φM, hφM⟩ := exists_formula_forcesMem_H (M := M)
  obtain ⟨φP, hφP⟩ := htheta_of_pureDelta0 hθM hθReg.1 (pureDelta0_isForcingPosetRel 0 1)
  refine ⟨.and φP φM, fun ρ hρ ↦ ?_⟩
  rw [realize_and, hφP ρ hρ]
  have h0M := ((mem_heredCardLtIn hθM hθReg.1).mp (hρ 0)).1
  have h1M := ((mem_heredCardLtIn hθM hθReg.1).mp (hρ 1)).1
  constructor
  · rintro ⟨hpos, hm⟩
    obtain ⟨poset, hP, hL⟩ := (isForcingPosetRel_iff h0M h1M).mp hpos
    exact ⟨poset, hP, hL,
      (hφM hθM hθReg hωθ poset (hP.symm ▸ hρ 0) (hL.symm ▸ hρ 1)
        (hρ 2) (hρ 3) (hρ 4) ρ hP.symm hL.symm rfl rfl rfl hρ).mp hm⟩
  · rintro ⟨poset, hP, hL, hm⟩
    exact ⟨(isForcingPosetRel_iff h0M h1M).mpr ⟨poset, hP, hL⟩,
      (hφM hθM hθReg hωθ poset (hP.symm ▸ hρ 0) (hL.symm ▸ hρ 1)
        (hρ 2) (hρ 3) (hρ 4) ρ hP.symm hL.symm rfl rfl rfl hρ).mpr hm⟩

/-- `HThetaFormula` for `ForcesD0Rel M ψ (ρ 0) (ρ 1) (ρ 2) (fun i ↦ ρ (i + 3))`. -/
theorem HThetaFormula.of_d0f_forces (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (ψ : D0F) :
    HThetaFormula M θ (fun ρ ↦
      ForcesD0Rel M ψ (ρ 0) (ρ 1) (ρ 2) (fun i ↦ ρ (i + 3))) := by
  obtain ⟨φF, hφF⟩ := exists_formula_d0f_forces_H (M := M) ψ
  obtain ⟨φP, hφP⟩ := htheta_of_pureDelta0 hθM hθReg.1 (pureDelta0_isForcingPosetRel 0 1)
  refine ⟨.and φP φF, fun ρ hρ ↦ ?_⟩
  rw [realize_and, hφP ρ hρ]
  have h0M := ((mem_heredCardLtIn hθM hθReg.1).mp (hρ 0)).1
  have h1M := ((mem_heredCardLtIn hθM hθReg.1).mp (hρ 1)).1
  constructor
  · rintro ⟨hpos, hf⟩
    obtain ⟨poset, hP, hL⟩ := (isForcingPosetRel_iff h0M h1M).mp hpos
    exact ⟨poset, hP, hL,
      (hφF hθM hθReg hωθ poset (hP.symm ▸ hρ 0) (hL.symm ▸ hρ 1)
        ρ hP.symm hL.symm hρ).mp hf⟩
  · rintro ⟨poset, hP, hL, hf⟩
    exact ⟨(isForcingPosetRel_iff h0M h1M).mpr ⟨poset, hP, hL⟩,
      (hφF hθM hθReg hωθ poset (hP.symm ▸ hρ 0) (hL.symm ▸ hρ 1)
        ρ hP.symm hL.symm hρ).mpr hf⟩

/-- `HThetaFormula` for `ForcesMemRel` applied to arbitrary `HThetaTerm`s. -/
theorem HThetaFormula.of_forcesMem (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    {tP tLe tp tσ tτ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htP : HThetaTerm M θ tP) (htLe : HThetaTerm M θ tLe)
    (htp : HThetaTerm M θ tp) (htσ : HThetaTerm M θ tσ) (htτ : HThetaTerm M θ tτ) :
    HThetaFormula M θ (fun ρ ↦
      ForcesMemRel M (tP ρ) (tLe ρ) (tp ρ) (tσ ρ) (tτ ρ)) := by
  have h := HThetaFormula.forcesMemRel (M := M) hθM hθReg hωθ
  have q₄ := HThetaFormula.ex ((htτ.shiftN 4).graph.and
    (h.reindex fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0))
  have q₃ := HThetaFormula.ex ((htσ.shiftN 3).graph.and q₄)
  have q₂ := HThetaFormula.ex ((htp.shiftN 2).graph.and q₃)
  have q₁ := HThetaFormula.ex (htLe.shift.graph.and q₂)
  exact (HThetaFormula.ex (htP.graph.and q₁)).of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, e0, _, _, e1, _, _, e2, _, _, e3, _, _, e4, hf⟩ ↦
      e0 ▸ e1 ▸ e2 ▸ e3 ▸ e4 ▸ hf,
     fun hf ↦ ⟨_, htP.mem ρ hρ, rfl, _, htLe.mem ρ hρ, rfl,
       _, htp.mem ρ hρ, rfl, _, htσ.mem ρ hρ, rfl, _, htτ.mem ρ hρ, rfl, hf⟩⟩

/-- `HThetaFormula` for `ForcesEqRel` applied to arbitrary `HThetaTerm`s. -/
theorem HThetaFormula.of_forcesEq (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    {tP tLe tp ta tb : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htP : HThetaTerm M θ tP) (htLe : HThetaTerm M θ tLe)
    (htp : HThetaTerm M θ tp) (hta : HThetaTerm M θ ta) (htb : HThetaTerm M θ tb) :
    HThetaFormula M θ (fun ρ ↦
      ForcesEqRel M (tP ρ) (tLe ρ) (tp ρ) (ta ρ) (tb ρ)) := by
  have h := HThetaFormula.forcesEqRel (M := M) hθM hθReg hωθ
  have q₄ := HThetaFormula.ex ((htb.shiftN 4).graph.and
    (h.reindex fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0))
  have q₃ := HThetaFormula.ex ((hta.shiftN 3).graph.and q₄)
  have q₂ := HThetaFormula.ex ((htp.shiftN 2).graph.and q₃)
  have q₁ := HThetaFormula.ex (htLe.shift.graph.and q₂)
  exact (HThetaFormula.ex (htP.graph.and q₁)).of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, e0, _, _, e1, _, _, e2, _, _, e3, _, _, e4, hf⟩ ↦
      e0 ▸ e1 ▸ e2 ▸ e3 ▸ e4 ▸ hf,
     fun hf ↦ ⟨_, htP.mem ρ hρ, rfl, _, htLe.mem ρ hρ, rfl,
       _, htp.mem ρ hρ, rfl, _, hta.mem ρ hρ, rfl, _, htb.mem ρ hρ, rfl, hf⟩⟩

/-- `HThetaFormula` for `ZFSet.pair q p ∈ le`. -/
theorem HThetaFormula.of_poset_le (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {tLe tq tp : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htLe : HThetaTerm M θ tLe) (htq : HThetaTerm M θ tq) (htp : HThetaTerm M θ tp) :
    HThetaFormula M θ (fun ρ ↦ ZFSet.pair (tq ρ) (tp ρ) ∈ tLe ρ) :=
  HThetaFormula.app₃ (R := fun le q p ↦ ZFSet.pair q p ∈ le)
    (htheta_of_pureDelta0 hθM hθCard (Forcing.PureDelta0.pair_mem 1 2 0)) htLe htq htp

/-- `HThetaFormula` for `∃ w ∈ P, ZFSet.pair w p ∈ le ∧ ZFSet.pair w q ∈ le`. -/
theorem HThetaFormula.of_poset_compat (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    {tP tLe tp tq : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htP : HThetaTerm M θ tP) (htLe : HThetaTerm M θ tLe)
    (htp : HThetaTerm M θ tp) (htq : HThetaTerm M θ tq) :
    HThetaFormula M θ (fun ρ ↦
      ∃ w ∈ tP ρ, ZFSet.pair w (tp ρ) ∈ tLe ρ ∧ ZFSet.pair w (tq ρ) ∈ tLe ρ) :=
  HThetaFormula.bexTerm hθM hθCard htP
    ((HThetaFormula.of_poset_le hθM hθCard htLe.shift (HThetaTerm.var 0) htp.shift).and
      (HThetaFormula.of_poset_le hθM hθCard htLe.shift (HThetaTerm.var 0) htq.shift))

/-! ### 7. Master `N ≺ H(θ)^M` reflection theorems -/

/-- Helper: `envOfList l i ∈ N` whenever `∀ x ∈ l, x ∈ N` and `∅ ∈ N`. -/
theorem envOfList_mem_N {N : ZFSet.{u}} (h0N : (∅ : ZFSet.{u}) ∈ N)
    {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ N) (i : ℕ) :
    envOfList l i ∈ N := by
  unfold envOfList
  by_cases hi : i < l.length
  · simp only [List.getD, hi, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hi)]
  · simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_lt hi), Option.getD_none]
      using h0N

/-- Witness reflection in `N ≺ H(θ)^M` from an `HThetaFormula`. -/
theorem elem_witness_of_HTheta {θ N : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : HThetaFormula M θ R)
    {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ N)
    (hNne : ∃ a, a ∈ N)
    (hex : ∃ x ∈ heredCardLtIn M θ, R (envCons x (envOfList l))) :
    ∃ x ∈ N, R (envCons x (envOfList l)) := by
  obtain ⟨φ, hφ⟩ := hR
  have h0N := elemSubmodel_empty_mem hθM hθReg hωθ hEl hNne
  have hρN : ∀ i, envOfList l i ∈ N := envOfList_mem_N h0N hl
  have hρH : ∀ i, envOfList l i ∈ heredCardLtIn M θ := fun i ↦ hEl.1 (hρN i)
  obtain ⟨x, hxH, hxR⟩ := hex
  have hxF : Realize { z | z ∈ heredCardLtIn M θ } φ (envCons x (envOfList l)) :=
    (hφ _ fun i ↦ by cases i with | zero => exact hxH | succ j => exact hρH j).mpr hxR
  obtain ⟨y, hyN, hyF⟩ := elemSubmodel_witness hEl (φ := φ) hρN ⟨x, hxH, hxF⟩
  exact ⟨y, hyN,
    (hφ _ fun i ↦ by cases i with | zero => exact hEl.1 hyN | succ j => exact hρH j).mp hyF⟩

/-- Separation reflection in `N ≺ H(θ)^M` from an `HThetaFormula` and ambient
membership `ZFSet.sep P A ∈ M`. -/
theorem elem_sep_mem_of_HTheta {θ N A : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hA : A ∈ N) {P : ZFSet.{u} → Prop}
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : HThetaFormula M θ R)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ N)
    (hsepM : ZFSet.sep P A ∈ M)
    (he : ∀ x ∈ A, R (envCons x (envOfList l)) ↔ P x) :
    ZFSet.sep P A ∈ N := by
  obtain ⟨φ, hφ⟩ := hR
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h0N := elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨A, hA⟩
  have hρN : ∀ i, envOfList l i ∈ N := envOfList_mem_N h0N hl
  have hρH : ∀ i, envOfList l i ∈ heredCardLtIn M θ := fun i ↦ hEl.1 (hρN i)
  have hsepH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hsepM (hEl.1 hA) ZFSet.sep_subset
  refine elemSubmodel_sep_mem hEl hHTrans (φ := φ) hρN hA hsepH ZFSet.sep_subset fun x hx ↦ ?_
  rw [hφ _ fun i ↦ by cases i with | zero => exact hHTrans _ (hEl.1 hA) hx | succ j => exact hρH j]
  rw [ZFSet.mem_sep, he x hx, and_iff_right hx]

/-- Separation reflection in `N ≺ H(θ)^M` combining an `HThetaFormula` with a
`Definable1 M P` proof (discharging `ZFSet.sep P A ∈ M` automatically). -/
theorem elem_sep_mem_of_HTheta_def {θ N A : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hA : A ∈ N) {P : ZFSet.{u} → Prop}
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : HThetaFormula M θ R)
    (hdef : Definable1 M P)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ N)
    (he : ∀ x ∈ A, R (envCons x (envOfList l)) ↔ P x) :
    ZFSet.sep P A ∈ N :=
  elem_sep_mem_of_HTheta hθM hθReg hωθ hEl hA hR l hl
    (sep_mem_of_definable hdef ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hA)).1) he

/-- Unique-definition reflection in `N ≺ H(θ)^M` from an `HThetaFormula`. -/
theorem elem_unique_mem_of_HTheta {θ N y : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : HThetaFormula M θ R)
    {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ N)
    (hNne : ∃ a, a ∈ N) (hyH : y ∈ heredCardLtIn M θ)
    (huniq : ∀ x ∈ heredCardLtIn M θ, R (envCons x (envOfList l)) ↔ x = y) :
    y ∈ N := by
  obtain ⟨x, hxN, hxR⟩ :=
    elem_witness_of_HTheta hθM hθReg hωθ hEl hR hl hNne ⟨y, hyH, (huniq y hyH).mpr rfl⟩
  exact ((huniq x (hEl.1 hxN)).mp hxR) ▸ hxN

/-! ### 8. Parallel `DefTerm` and `DefinablePred` helpers for `zfdef_auto` -/

/-- `DefTerm` for `apply t s`. -/
theorem defTerm_apply {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M (fun ρ ↦ apply (t ρ) (s ρ)) :=
  DefTerm.app2 (by
    have hd : Definable3 M fun y f x ↦
        ∀ z ∈ M, z ∈ y ↔ ∃ w ∈ M, ZFSet.pair x w ∈ f ∧ z ∈ w := by zfdef
    exact hd.of_iff fun ρ hρ ↦ by
      have hm := apply_mem (hρ 1) (hρ 2)
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M
        · rw [h z hz, apply, ZFSet.mem_sUnion]
          exact ⟨fun ⟨w, _, hpw, hzw⟩ ↦
              ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hpw⟩, hpw⟩, hzw⟩,
            fun ⟨w, hw, hzw⟩ ↦ ⟨w, TransitiveModel.trans (ran_mem (hρ 1))
              (mem_ran.mpr ⟨_, (ZFSet.mem_sep.mp hw).2⟩), (ZFSet.mem_sep.mp hw).2, hzw⟩⟩
        · exact ⟨fun h' ↦ (hz (TransitiveModel.trans (hρ 0) h')).elim,
            fun h' ↦ (hz (TransitiveModel.trans hm h')).elim⟩
      · intro he z _; rw [he, apply, ZFSet.mem_sUnion]
        exact ⟨fun ⟨w, hw, hzw⟩ ↦ ⟨w, TransitiveModel.trans (ran_mem (hρ 1))
            (mem_ran.mpr ⟨_, (ZFSet.mem_sep.mp hw).2⟩), (ZFSet.mem_sep.mp hw).2, hzw⟩,
          fun ⟨w, _, hpw, hzw⟩ ↦
            ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hpw⟩, hpw⟩, hzw⟩⟩)
    (fun _ hf _ hx ↦ apply_mem hf hx) ht hs

/-- `DefTerm` for `insert t s`. -/
theorem defTerm_insert {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M (fun ρ ↦ insert (t ρ) (s ρ)) :=
  DefTerm.app2 ((PureDelta0.isInsert 1 2 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    (fun _ ha _ hb ↦ insert_mem ha hb) ht hs

/-- `DefTerm` for `singleton t`. -/
theorem defTerm_singleton {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M t) : DefTerm M (fun ρ ↦ ({t ρ} : ZFSet.{u})) := by
  have h := defTerm_insert ht (DefTerm.const (empty_mem M))
  have he : ∀ ρ, insert (t ρ) ∅ = ({t ρ} : ZFSet.{u}) := fun _ ↦ by
    ext z; simp [ZFSet.mem_singleton]
  exact ⟨fun ρ hρ ↦ he ρ ▸ h.mem ρ hρ,
    h.graph.of_iff fun ρ _ ↦ by rw [he]⟩

/-- `DefTerm` for `t ∪ s`. -/
theorem defTerm_union {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M (fun ρ ↦ t ρ ∪ s ρ) :=
  DefTerm.app2 ((PureDelta0.isUnion 1 2 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    (fun _ ha _ hb ↦ union_mem ha hb) ht hs

/-- `DefTerm` for `t ∩ s`. -/
theorem defTerm_inter {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M (fun ρ ↦ t ρ ∩ s ρ) :=
  DefTerm.app2 (by
    have hd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ρ 1 ∩ ρ 2) :=
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 3))).and
        (PureDelta0.ball 1 ((PureDelta0.mem 0 3).imp (PureDelta0.mem 0 1)))).of_iff fun _ ↦ by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_inter]
          exact ⟨h1 z, fun ⟨ha, hb⟩ ↦ h2 z ha hb⟩
        · intro he; rw [he]
          exact ⟨fun _ hz ↦ ZFSet.mem_inter.mp hz,
            fun _ ha hb ↦ ZFSet.mem_inter.mpr ⟨ha, hb⟩⟩
    exact hd.toDefinablePred)
    (fun _ ha _ hb ↦ inter_mem ha hb) ht hs

/-- `DefTerm` for `t \ s`. -/
theorem defTerm_sdiff {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M (fun ρ ↦ t ρ \ s ρ) :=
  DefTerm.app2 (by
    have hd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ρ 1 \ ρ 2) :=
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 3).not)).and
        (PureDelta0.ball 1 ((PureDelta0.mem 0 3).not.imp (PureDelta0.mem 0 1)))).of_iff fun _ ↦ by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sdiff]
          exact ⟨h1 z, fun ⟨ha, hb⟩ ↦ h2 z ha hb⟩
        · intro he; rw [he]
          exact ⟨fun _ hz ↦ ZFSet.mem_sdiff.mp hz,
            fun _ ha hb ↦ ZFSet.mem_sdiff.mpr ⟨ha, hb⟩⟩
    exact hd.toDefinablePred)
    (fun _ ha _ hb ↦ sdiff_mem ha hb) ht hs

/-- `DefTerm` for `⋃₀ t`. -/
theorem defTerm_sUnion {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M t) : DefTerm M (fun ρ ↦ ZFSet.sUnion (t ρ)) :=
  DefTerm.app1 ((PureDelta0.isSUnion 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    (fun _ ha ↦ sUnion_mem ha) ht

/-- `DefTerm` for `ran t`. -/
theorem defTerm_ran {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M t) : DefTerm M (fun ρ ↦ ran (t ρ)) :=
  DefTerm.app1 (by
    have hd : Definable2 M fun y x ↦ ∀ z ∈ M, z ∈ y ↔ ∃ a ∈ M, ZFSet.pair a z ∈ x := by zfdef
    exact hd.of_iff fun ρ hρ ↦ by
      have hm := ran_mem (hρ 1)
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M
        · rw [h z hz, mem_ran]
          exact ⟨fun ⟨a, _, ha⟩ ↦ ⟨a, ha⟩,
            fun ⟨a, ha⟩ ↦ ⟨a, TransitiveModel.trans (dom_mem (hρ 1)) (mem_dom.mpr ⟨z, ha⟩), ha⟩⟩
        · exact ⟨fun h' ↦ (hz (TransitiveModel.trans (hρ 0) h')).elim,
            fun h' ↦ (hz (TransitiveModel.trans hm h')).elim⟩
      · intro he z _; rw [he, mem_ran]
        exact ⟨fun ⟨a, ha⟩ ↦ ⟨a, TransitiveModel.trans (dom_mem (hρ 1)) (mem_dom.mpr ⟨z, ha⟩), ha⟩,
          fun ⟨a, _, ha⟩ ↦ ⟨a, ha⟩⟩)
    (fun _ ha ↦ ran_mem ha) ht

/-- `DefTerm` for `ZFSet.prod t s`. -/
theorem defTerm_prod {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M (fun ρ ↦ ZFSet.prod (t ρ) (s ρ)) :=
  DefTerm.app2 (by
    have hd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ZFSet.prod (ρ 1) (ρ 2)) :=
      ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4
        (PureDelta0.isPair 1 0 2)))).and
        (PureDelta0.ball 1 (PureDelta0.ball 3 (PureDelta0.bex 2
          (PureDelta0.isPair 2 1 0))))).of_iff fun _ ↦ by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_prod]
          exact ⟨h1 z, fun ⟨a, ha, b, hb, hz⟩ ↦ let ⟨w, hw, he⟩ := h2 a ha b hb; hz ▸ he ▸ hw⟩
        · intro he; rw [he]
          exact ⟨fun _ hz ↦ by
              obtain ⟨a, ha, b, hb, h⟩ := ZFSet.mem_prod.mp hz; exact ⟨a, ha, b, hb, h⟩,
            fun a ha b hb ↦ ⟨ZFSet.pair a b, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, rfl⟩⟩
    exact hd.toDefinablePred)
    (fun _ ha _ hb ↦ prod_mem ha hb) ht hs

/-- `DefTerm` for `check one t` (fixed `one ∈ M`). -/
theorem defTerm_check {one : ZFSet.{u}} (hone : one ∈ M)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) :
    DefTerm M (fun ρ ↦ check one (t ρ)) :=
  DefTerm.app1 ((definable2_check (M := M) hone).reindex fun | 0 => 1 | 1 => 0 | n => n)
    (fun _ hx ↦ check_mem hone hx) ht

/-- `DefTerm` for `normElemFn one t` (fixed `one ∈ M`). -/
theorem defTerm_normElemFn {one : ZFSet.{u}} (hone : one ∈ M)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) :
    DefTerm M (fun ρ ↦ normElemFn one (t ρ)) :=
  DefTerm.app1 (by
    have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
    have hsing : Definable2 M fun y x ↦ ∀ z ∈ M, z ∈ y ↔ z = x := by zfdef
    have hd : Definable2 M fun y x ↦
        (x = one ∧ y = ∅) ∨ (x ≠ one ∧ ∀ z ∈ M, z ∈ y ↔ z = x) := by zfdef [hsing]
    exact hd.of_iff fun ρ hρ ↦ by
      have hs : (∀ z ∈ M, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
        constructor
        · intro h; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M
          · rw [ZFSet.mem_singleton]; exact h z hz
          · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
              fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
        · intro he z _; rw [he, ZFSet.mem_singleton]
      dsimp only; rw [hs]; unfold normElemFn; split_ifs with h <;> simp [h])
    (fun _ hp ↦ normElemFn_mem_M hp) ht

/-- `Definable2 M poset.Le`. -/
theorem definable2_poset_le (poset : ForcingPoset M) : Definable2 M poset.Le :=
  (poset.delta0_le 0 1).toDefinable

/-- `Definable2 M poset.Compat`. -/
theorem definable2_poset_compat (poset : ForcingPoset M) : Definable2 M poset.Compat :=
  DefinablePred.bex_const TransitiveModel.trans poset.P_mem
    ((poset.delta0_le 0 1).toDefinable.and (poset.delta0_le 0 2).toDefinable)

/-- `Definable3 M (ForcesMem poset)`. -/
theorem definable3_forcesMem_tool (poset : ForcingPoset M) :
    Definable3 M (fun p σ τ ↦ ForcesMem poset p σ τ) :=
  definable3_forcesMem poset

/-- `Definable3 M (ForcesEq poset)`. -/
theorem definable3_forcesEq_tool (poset : ForcingPoset M) :
    Definable3 M (fun p a b ↦ ForcesEq poset p a b) :=
  definable3_forcesEq poset

/-- `DefinablePred M` for `D0F.Forces poset`. -/
theorem definable_d0f_forces_tool (poset : ForcingPoset M) (φ : D0F) :
    DefinablePred M (fun ρ ↦ φ.Forces poset (ρ 0) (fun i ↦ ρ (i + 1))) :=
  D0F.definable_forces poset poset.P_mem poset.le_mem poset.one_mem φ

/-- Build a de Bruijn environment `ℕ → ZFSet.{u}` from a finite list of head values
and a constant tail value (matches `envCons h₀ (... (fun _ ↦ tail))` pointwise). -/
def envFromList : List ZFSet.{u} → ZFSet.{u} → ℕ → ZFSet.{u}
  | [], tail, _ => tail
  | h :: _, _, 0 => h
  | _ :: t, tail, i + 1 => envFromList t tail i

@[simp] theorem envFromList_nil (tail : ZFSet.{u}) :
    envFromList [] tail = fun _ ↦ tail := rfl

@[simp] theorem envFromList_cons (h : ZFSet.{u}) (t : List ZFSet.{u}) (tail : ZFSet.{u}) :
    envFromList (h :: t) tail = envCons h (envFromList t tail) := by
  funext i; cases i <;> rfl

private theorem HThetaFormula.appEnvListAux_len {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : HThetaFormula M θ R) (n : ℕ) :
    ∀ (k : ℕ) (ts : List ((ℕ → ZFSet.{u}) → ZFSet.{u})), ts.length = k →
    (∀ t ∈ ts, HThetaTerm M θ t) →
    ∀ {tail : (ℕ → ZFSet.{u}) → ZFSet.{u}}, HThetaTerm M θ tail →
    HThetaFormula M θ (fun ρ ↦
      R (fun i ↦ if i < n then ρ i else envFromList (ts.map (· ρ)) (tail ρ) (i - n))) := by
  intro k
  induction k generalizing R n with
  | zero =>
    intro ts hlen _ tail htail
    match ts, hlen with
    | [], _ =>
      have hre := hR.reindex (fun i ↦ if i < n then i + 1 else 0)
      exact (HThetaFormula.ex (htail.graph.and hre)).of_iff fun ρ hρ ↦ by
        simp only [List.map_nil, envFromList_nil]
        constructor
        · rintro ⟨y, _, hy, hr⟩
          have he : (envCons y ρ ∘ fun i ↦ if i < n then i + 1 else 0) =
              (fun i ↦ if i < n then ρ i else tail ρ) := by
            funext i; by_cases hi : i < n <;> simp [hi, hy]
          rwa [he] at hr
        · intro hr
          refine ⟨tail ρ, htail.mem ρ hρ, rfl, ?_⟩
          have he : (envCons (tail ρ) ρ ∘ fun i ↦ if i < n then i + 1 else 0) =
              (fun i ↦ if i < n then ρ i else tail ρ) := by
            funext i; by_cases hi : i < n <;> simp [hi]
          rwa [he]
  | succ k ih =>
    intro ts hlen hts tail htail
    match ts, hlen with
    | t :: ts, hlen =>
      have ht : HThetaTerm M θ t := hts t (List.mem_cons_self)
      have hts' : ∀ s ∈ ts, HThetaTerm M θ s := fun s hs ↦ hts s (List.mem_cons_of_mem _ hs)
      have hR' : HThetaFormula M θ (fun η ↦
          R (fun i ↦ if i < n then η (i + 1) else if i = n then η 0 else η i)) :=
        (hR.reindex fun i ↦ if i < n then i + 1 else if i = n then 0 else i).of_iff
          fun _ _ ↦ iff_of_eq (congrArg R (funext fun i ↦ by
            simp only [Function.comp_apply]; split_ifs <;> rfl))
      have hstep := ih hR' (n + 1) (ts.map fun s η ↦ s (fun i ↦ η (i + 1)))
        (by simp [Nat.succ.inj hlen])
        (fun s hs ↦ by
          obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hs
          exact (hts' u hu).shift)
        htail.shift
      exact (HThetaFormula.ex (ht.graph.and hstep)).of_iff fun ρ hρ ↦ by
        have hmap : ∀ x, ((ts.map fun s η ↦ s (fun i ↦ η (i + 1))).map (· (envCons x ρ))) =
            ts.map (· ρ) := fun _ ↦ by
          rw [List.map_map]; congr 1
        constructor
        · rintro ⟨x, _, hx, hr⟩
          rw [hmap x] at hr
          have he : (fun i ↦ if i < n then
              (fun j ↦ if j < n + 1 then envCons x ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) (i + 1)
            else if i = n then
              (fun j ↦ if j < n + 1 then envCons x ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) 0
            else
              (fun j ↦ if j < n + 1 then envCons x ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) i) =
            (fun i ↦ if i < n then ρ i
              else envFromList ((t ρ) :: ts.map (· ρ)) (tail ρ) (i - n)) := by
            funext i
            by_cases h1 : i < n
            · have h2 : i + 1 < n + 1 := by omega
              simp [h1, h2]
            · by_cases h2 : i = n
              · subst h2; simp [hx]
              · have h3 : ¬ (i < n + 1) := by omega
                have hk : i - n = (i - (n + 1)) + 1 := by omega
                simp [h1, h2, h3, hk]
          simp only [List.map_cons]
          exact he ▸ hr
        · intro hr
          refine ⟨t ρ, ht.mem ρ hρ, rfl, ?_⟩
          rw [hmap (t ρ)]
          have he : (fun i ↦ if i < n then
              (fun j ↦ if j < n + 1 then envCons (t ρ) ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) (i + 1)
            else if i = n then
              (fun j ↦ if j < n + 1 then envCons (t ρ) ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) 0
            else
              (fun j ↦ if j < n + 1 then envCons (t ρ) ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) i) =
            (fun i ↦ if i < n then ρ i
              else envFromList ((t ρ) :: ts.map (· ρ)) (tail ρ) (i - n)) := by
            funext i
            by_cases h1 : i < n
            · have h2 : i + 1 < n + 1 := by omega
              simp [h1, h2]
            · by_cases h2 : i = n
              · subst h2; simp
              · have h3 : ¬ (i < n + 1) := by omega
                have hk : i - n = (i - (n + 1)) + 1 := by omega
                simp [h1, h2, h3, hk]
          simp only [List.map_cons] at hr
          exact he.symm ▸ hr

/-- Helper: substitute `ts` and `tail` into slots `≥ n` of an `HThetaFormula` while
keeping slots `< n` bound to `ρ 0, ..., ρ (n - 1)`. -/
private theorem HThetaFormula.appEnvListAux {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : HThetaFormula M θ R) (n : ℕ)
    (ts : List ((ℕ → ZFSet.{u}) → ZFSet.{u}))
    (hts : ∀ t ∈ ts, HThetaTerm M θ t)
    {tail : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htail : HThetaTerm M θ tail) :
    HThetaFormula M θ (fun ρ ↦
      R (fun i ↦ if i < n then ρ i else envFromList (ts.map (· ρ)) (tail ρ) (i - n))) :=
  HThetaFormula.appEnvListAux_len hR n ts.length ts rfl hts htail

/-- Substitute a list of `HThetaTerm`s (plus constant tail `HThetaTerm`) into an
`HThetaFormula`. -/
theorem HThetaFormula.appEnvList {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : HThetaFormula M θ R)
    (ts : List ((ℕ → ZFSet.{u}) → ZFSet.{u}))
    (hts : ∀ t ∈ ts, HThetaTerm M θ t)
    {tail : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htail : HThetaTerm M θ tail) :
    HThetaFormula M θ (fun ρ ↦
      R (envFromList (ts.map (· ρ)) (tail ρ))) :=
  (HThetaFormula.appEnvListAux hR 0 ts hts htail).of_iff fun _ _ ↦ by
    simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]

/-- `HThetaFormula` for `ForcesD0Rel` applied to arbitrary `HThetaTerm`s and an
`envFromList` environment. -/
theorem HThetaFormula.of_d0f_forces_list (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (ψ : D0F)
    {tP tLe tp : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htP : HThetaTerm M θ tP) (htLe : HThetaTerm M θ tLe) (htp : HThetaTerm M θ tp)
    (ts : List ((ℕ → ZFSet.{u}) → ZFSet.{u}))
    (hts : ∀ t ∈ ts, HThetaTerm M θ t)
    {tail : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htail : HThetaTerm M θ tail) :
    HThetaFormula M θ (fun ρ ↦
      ForcesD0Rel M ψ (tP ρ) (tLe ρ) (tp ρ) (envFromList (ts.map (· ρ)) (tail ρ))) := by
  have h := HThetaFormula.of_d0f_forces (M := M) hθM hθReg hωθ ψ
  have hts_all : ∀ t ∈ (tP :: tLe :: tp :: ts), HThetaTerm M θ t := fun t ht ↦ by
    simp only [List.mem_cons] at ht
    rcases ht with rfl | rfl | rfl | hmem
    · exact htP
    · exact htLe
    · exact htp
    · exact hts t hmem
  exact (HThetaFormula.appEnvList h (tP :: tLe :: tp :: ts) hts_all htail).of_iff
    fun _ _ ↦ by simp only [List.map_cons, envFromList_cons, envCons_zero, envCons_succ]

omit [TransitiveModel M] in
private theorem DefinablePred.appEnvListAux_len {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : DefinablePred M R) (n : ℕ) :
    ∀ (k : ℕ) (ts : List ((ℕ → ZFSet.{u}) → ZFSet.{u})), ts.length = k →
    (∀ t ∈ ts, DefTerm M t) →
    ∀ {tail : (ℕ → ZFSet.{u}) → ZFSet.{u}}, DefTerm M tail →
    DefinablePred M (fun ρ ↦
      R (fun i ↦ if i < n then ρ i else envFromList (ts.map (· ρ)) (tail ρ) (i - n))) := by
  intro k
  induction k generalizing R n with
  | zero =>
    intro ts hlen _ tail htail
    match ts, hlen with
    | [], _ =>
      have hre := hR.reindex (fun i ↦ if i < n then i + 1 else 0)
      exact (DefinablePred.ex (htail.graph.and hre)).of_iff fun ρ hρ ↦ by
        simp only [List.map_nil, envFromList_nil]
        constructor
        · rintro ⟨y, _, hy, hr⟩
          have he : (envCons y ρ ∘ fun i ↦ if i < n then i + 1 else 0) =
              (fun i ↦ if i < n then ρ i else tail ρ) := by
            funext i; by_cases hi : i < n <;> simp [hi, hy]
          rwa [he] at hr
        · intro hr
          refine ⟨tail ρ, htail.mem ρ hρ, rfl, ?_⟩
          have he : (envCons (tail ρ) ρ ∘ fun i ↦ if i < n then i + 1 else 0) =
              (fun i ↦ if i < n then ρ i else tail ρ) := by
            funext i; by_cases hi : i < n <;> simp [hi]
          rwa [he]
  | succ k ih =>
    intro ts hlen hts tail htail
    match ts, hlen with
    | t :: ts, hlen =>
      have ht : DefTerm M t := hts t (List.mem_cons_self)
      have hts' : ∀ s ∈ ts, DefTerm M s := fun s hs ↦ hts s (List.mem_cons_of_mem _ hs)
      have hR' : DefinablePred M (fun η ↦
          R (fun i ↦ if i < n then η (i + 1) else if i = n then η 0 else η i)) :=
        (hR.reindex fun i ↦ if i < n then i + 1 else if i = n then 0 else i).of_iff
          fun _ _ ↦ iff_of_eq (congrArg R (funext fun i ↦ by
            simp only [Function.comp_apply]; split_ifs <;> rfl))
      have hstep := ih hR' (n + 1) (ts.map fun s η ↦ s (fun i ↦ η (i + 1)))
        (by simp [Nat.succ.inj hlen])
        (fun s hs ↦ by
          obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hs
          exact (hts' u hu).shift)
        htail.shift
      exact (DefinablePred.ex (ht.graph.and hstep)).of_iff fun ρ hρ ↦ by
        have hmap : ∀ x, ((ts.map fun s η ↦ s (fun i ↦ η (i + 1))).map (· (envCons x ρ))) =
            ts.map (· ρ) := fun _ ↦ by
          rw [List.map_map]; congr 1
        constructor
        · rintro ⟨x, _, hx, hr⟩
          rw [hmap x] at hr
          have he : (fun i ↦ if i < n then
              (fun j ↦ if j < n + 1 then envCons x ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) (i + 1)
            else if i = n then
              (fun j ↦ if j < n + 1 then envCons x ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) 0
            else
              (fun j ↦ if j < n + 1 then envCons x ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) i) =
            (fun i ↦ if i < n then ρ i
              else envFromList ((t ρ) :: ts.map (· ρ)) (tail ρ) (i - n)) := by
            funext i
            by_cases h1 : i < n
            · have h2 : i + 1 < n + 1 := by omega
              simp [h1, h2]
            · by_cases h2 : i = n
              · subst h2; simp [hx]
              · have h3 : ¬ (i < n + 1) := by omega
                have hk : i - n = (i - (n + 1)) + 1 := by omega
                simp [h1, h2, h3, hk]
          simp only [List.map_cons]
          exact he ▸ hr
        · intro hr
          refine ⟨t ρ, ht.mem ρ hρ, rfl, ?_⟩
          rw [hmap (t ρ)]
          have he : (fun i ↦ if i < n then
              (fun j ↦ if j < n + 1 then envCons (t ρ) ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) (i + 1)
            else if i = n then
              (fun j ↦ if j < n + 1 then envCons (t ρ) ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) 0
            else
              (fun j ↦ if j < n + 1 then envCons (t ρ) ρ j
                else envFromList (ts.map (· ρ)) (tail ρ) (j - (n + 1))) i) =
            (fun i ↦ if i < n then ρ i
              else envFromList ((t ρ) :: ts.map (· ρ)) (tail ρ) (i - n)) := by
            funext i
            by_cases h1 : i < n
            · have h2 : i + 1 < n + 1 := by omega
              simp [h1, h2]
            · by_cases h2 : i = n
              · subst h2; simp
              · have h3 : ¬ (i < n + 1) := by omega
                have hk : i - n = (i - (n + 1)) + 1 := by omega
                simp [h1, h2, h3, hk]
          simp only [List.map_cons] at hr
          exact he.symm ▸ hr

omit [TransitiveModel M] in
/-- Helper: substitute `DefTerm`s into slots `≥ n` of a `DefinablePred`. -/
private theorem DefinablePred.appEnvListAux {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : DefinablePred M R) (n : ℕ)
    (ts : List ((ℕ → ZFSet.{u}) → ZFSet.{u}))
    (hts : ∀ t ∈ ts, DefTerm M t)
    {tail : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htail : DefTerm M tail) :
    DefinablePred M (fun ρ ↦
      R (fun i ↦ if i < n then ρ i else envFromList (ts.map (· ρ)) (tail ρ) (i - n))) :=
  DefinablePred.appEnvListAux_len hR n ts.length ts rfl hts htail

omit [TransitiveModel M] in
/-- Substitute a list of `DefTerm`s (plus constant tail `DefTerm`) into a
`DefinablePred`. -/
theorem DefinablePred.appEnvList {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : DefinablePred M R)
    (ts : List ((ℕ → ZFSet.{u}) → ZFSet.{u}))
    (hts : ∀ t ∈ ts, DefTerm M t)
    {tail : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htail : DefTerm M tail) :
    DefinablePred M (fun ρ ↦
      R (envFromList (ts.map (· ρ)) (tail ρ))) :=
  (DefinablePred.appEnvListAux hR 0 ts hts htail).of_iff fun _ _ ↦ by
    simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]

/-- `DefinablePred M` for `D0F.Forces poset` applied to arbitrary `DefTerm`s and
an `envFromList` environment. -/
theorem definable_d0f_forces_list (poset : ForcingPoset M) (ψ : D0F)
    {tp : (ℕ → ZFSet.{u}) → ZFSet.{u}} (htp : DefTerm M tp)
    (ts : List ((ℕ → ZFSet.{u}) → ZFSet.{u}))
    (hts : ∀ t ∈ ts, DefTerm M t)
    {tail : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htail : DefTerm M tail) :
    DefinablePred M (fun ρ ↦
      ψ.Forces poset (tp ρ) (envFromList (ts.map (· ρ)) (tail ρ))) := by
  have h := definable_d0f_forces_tool poset ψ
  have hts_all : ∀ t ∈ (tp :: ts), DefTerm M t := fun t ht ↦ by
    simp only [List.mem_cons] at ht
    rcases ht with rfl | hmem
    · exact htp
    · exact hts t hmem
  exact (DefinablePred.appEnvList h (tp :: ts) hts_all htail).of_iff
    fun _ _ ↦ by simp only [List.map_cons, envFromList_cons, envCons_zero, envCons_succ]

end Combinators

end TopologyByExample.Forcing.Tools
