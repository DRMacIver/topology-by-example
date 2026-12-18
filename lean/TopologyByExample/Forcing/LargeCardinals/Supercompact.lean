/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.HTheta
public import TopologyByExample.Forcing.AxiomConsistency

/-!
# Supercompact Cardinals, Internal Ultrapowers, and Laver's 1978 Diamond Theorem

This file develops the large-cardinal foundation for Baumgartner's Proper Forcing Axiom (PFA)
consistency proof inside any transitive model `[TransitiveModel M]` of ZFC:

1. **Ordinal Collapse & Bijection Infrastructure** (`ordCollapse`, `ordType`,
   `exists_ordinal_hasBijectionIn`, `exists_mem_hasInjectionIn_of_not_hasInjectionIn`).
2. **Internal Supercompactness & Strong Inaccessibility** (`pKappaLambdaIn`,
   `IsNormalFineKappaCompleteUltrafilterIn`, `IsSupercompactIn`,
   `isStronglyInaccessibleIn_of_isSupercompactIn`).
3. **First-Order Sentence** (`existsSupercompactSentence`, `isSentence_existsSupercompactSentence`,
   `satisfies_existsSupercompactSentence`).
4. **Internal Ultrapower & Mostowski Collapse** (`UltrapowerModel`, Łoś's Theorem, well-foundedness
   via internal peeling recursion `ultCollapseOn`, extensionality, `TransitiveModel` and `CTM`
   instances for `N_U`, elementary embedding `j_U : M ≺ N_U`, `crit(j_U) = κ`, `j_U κ > λ`,
   `λ`-closure `ultrapower_lambda_closed`, and `ultrapower_factor_restriction`).
5. **Laver's 1978 Diamond Theorem** (`IsLaverFunctionIn`, `exists_laverFunction_of_supercompact`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ## Section 1: Ordinal Collapse of Subsets of Ordinals & Bijections -/

section OrdCollapse

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Collapse step relative to a set `S`: sends `(x, r)` to `ran (restrict r S)`. -/
def ordCollapseStep (S : ZFSet.{u}) (_x r : ZFSet.{u}) : ZFSet.{u} :=
  ran (restrict r S)

/-- The Mostowski collapse of `x` relative to a set `S`:
`ordCollapse S x = { ordCollapse S y | y ∈ x ∧ y ∈ S }`. -/
def ordCollapse (S x : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (ordCollapseStep S) x

theorem mem_ordCollapse {S x z : ZFSet.{u}} :
    z ∈ ordCollapse S x ↔ ∃ y ∈ x, y ∈ S ∧ ordCollapse S y = z := by
  unfold ordCollapse
  rw [wfRec_eq, ordCollapseStep, mem_ran]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨hyg, hyS⟩ := pair_mem_restrict.mp hy
    obtain ⟨y', hy'x, hp⟩ := mem_wfRecGraph.mp hyg
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨y, hy'x, hyS, rfl⟩
  · rintro ⟨y, hyx, hyS, rfl⟩
    exact ⟨y, pair_mem_restrict.mpr ⟨mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩, hyS⟩⟩

private theorem definable3_ordCollapseStep {S : ZFSet.{u}} (hSM : S ∈ M) :
    Definable3 M (fun x r y => y = ordCollapseStep S x r) := by
  have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ z ∈ ρ 2, ∃ a ∈ ρ 3, ZFSet.pair a z ∈ ρ 1) :=
    PureDelta0.ball 2 (PureDelta0.bex 4 (PureDelta0.pair_mem 0 1 3))
  have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 1, ∀ a b, p = ZFSet.pair a b → a ∈ ρ 3 → b ∈ ρ 2) :=
    PureDelta0.ball 1 (PureDelta0.ball_pair 0 ((PureDelta0.mem 1 6).imp (PureDelta0.mem 0 5)))
  have hD : DefinablePred M (fun ρ =>
      (∀ z ∈ ρ 2, ∃ a ∈ S, ZFSet.pair a z ∈ ρ 1) ∧
      (∀ p ∈ ρ 1, ∀ a b, p = ZFSet.pair a b → a ∈ S → b ∈ ρ 2)) := by
    have h1 := ((hRaw1.toDefinablePred (M := M)).reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | n => n)).spec hSM
    have h2 := ((hRaw2.toDefinablePred (M := M)).reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | n => n)).spec hSM
    exact (h1.and h2).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hD.of_iff fun ρ _ => ?_
  unfold ordCollapseStep
  constructor
  · rintro ⟨h1, h2⟩
    ext z; rw [mem_ran]
    constructor
    · intro hz
      obtain ⟨a, haS, haz⟩ := h1 z hz
      exact ⟨a, pair_mem_restrict.mpr ⟨haz, haS⟩⟩
    · rintro ⟨a, ha⟩
      obtain ⟨haz, haS⟩ := pair_mem_restrict.mp ha
      exact h2 (ZFSet.pair a z) haz a z rfl haS
  · intro heq; rw [heq]
    refine ⟨fun z hz => ?_, fun p hp a b hpeq haS => ?_⟩
    · obtain ⟨a, ha⟩ := mem_ran.mp hz
      obtain ⟨haz, haS⟩ := pair_mem_restrict.mp ha
      exact ⟨a, haS, haz⟩
    · exact mem_ran.mpr ⟨a, pair_mem_restrict.mpr ⟨hpeq ▸ hp, haS⟩⟩

theorem ordCollapse_mem {S x : ZFSet.{u}} (hSM : S ∈ M) (hxM : x ∈ M) :
    ordCollapse S x ∈ M :=
  wfRec_mem (fun _ _ _ hr => ran_mem (restrict_mem hr hSM)) (definable3_ordCollapseStep hSM) hxM

theorem definable2_ordCollapse {S : ZFSet.{u}} (hSM : S ∈ M) :
    Definable2 M (fun x y => y = ordCollapse S x) :=
  wfRec_definable (fun _ _ _ hr => ran_mem (restrict_mem hr hSM)) (definable3_ordCollapseStep hSM)

/-- For any set `S` of ordinals, `ordCollapse S x` is an ordinal for every ordinal `x`. -/
theorem isOrdinal_ordCollapse {S : ZFSet.{u}} (_hS : ∀ y ∈ S, ZFSet.IsOrdinal y)
    {x : ZFSet.{u}} (hx : ZFSet.IsOrdinal x) : ZFSet.IsOrdinal (ordCollapse S x) := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun z hz w hwz => ?_, fun z hz => ?_⟩
    · obtain ⟨y, hyx, hyS, rfl⟩ := mem_ordCollapse.mp hz
      obtain ⟨u, huy, huS, rfl⟩ := mem_ordCollapse.mp hwz
      exact mem_ordCollapse.mpr ⟨u, hx.isTransitive.mem_trans huy hyx, huS, rfl⟩
    · obtain ⟨y, hyx, _, rfl⟩ := mem_ordCollapse.mp hz
      exact ih y hyx (hx.mem hyx)

/-- On a set `S` of ordinals, `ordCollapse S` is strictly `∈`-order-preserving. -/
theorem ordCollapse_mem_iff_of_ordinals {S : ZFSet.{u}} (hS : ∀ y ∈ S, ZFSet.IsOrdinal y)
    {x y : ZFSet.{u}} (hx : x ∈ S) (hy : y ∈ S) :
    ordCollapse S x ∈ ordCollapse S y ↔ x ∈ y := by
  constructor
  · intro hmem
    rcases ZFSet.IsOrdinal.mem_trichotomous (hS x hx) (hS y hy) with hlt | rfl | hgt
    · exact hlt
    · exact (ZFSet.mem_irrefl _ hmem).elim
    · have hyx : ordCollapse S y ∈ ordCollapse S x := mem_ordCollapse.mpr ⟨y, hgt, hy, rfl⟩
      exact (ZFSet.mem_irrefl _ ((isOrdinal_ordCollapse hS (hS y hy)).isTransitive.mem_trans
        hyx hmem)).elim
  · intro hxy
    exact mem_ordCollapse.mpr ⟨x, hxy, hx, rfl⟩

/-- On a set `S` of ordinals, `ordCollapse S` is injective. -/
theorem ordCollapse_inj_of_ordinals {S : ZFSet.{u}} (hS : ∀ y ∈ S, ZFSet.IsOrdinal y)
    {x y : ZFSet.{u}} (hx : x ∈ S) (hy : y ∈ S)
    (heq : ordCollapse S x = ordCollapse S y) : x = y := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (hS x hx) (hS y hy) with hlt | h | hgt
  · exact (ZFSet.mem_irrefl _ (heq ▸ (ordCollapse_mem_iff_of_ordinals hS hx hy).mpr hlt)).elim
  · exact h
  · exact (ZFSet.mem_irrefl _ (heq.symm ▸ (ordCollapse_mem_iff_of_ordinals hS hy hx).mpr hgt)).elim

/-- The order-type `ordType S` of a set `S` of ordinals: `{ ordCollapse S x | x ∈ S }`. -/
def ordType (S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun x : S => ordCollapse S x.val)

theorem mem_ordType {S z : ZFSet.{u}} : z ∈ ordType S ↔ ∃ x ∈ S, ordCollapse S x = z := by
  unfold ordType
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨x, hx⟩, h⟩ => ⟨x, hx, h⟩, fun ⟨x, hx, h⟩ => ⟨⟨x, hx⟩, h⟩⟩

theorem isOrdinal_ordType {S : ZFSet.{u}} (hS : ∀ y ∈ S, ZFSet.IsOrdinal y) :
    ZFSet.IsOrdinal (ordType S) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun z hz w hwz => ?_, fun z hz => ?_⟩
  · obtain ⟨x, hxS, rfl⟩ := mem_ordType.mp hz
    obtain ⟨y, _, hyS, rfl⟩ := mem_ordCollapse.mp hwz
    exact mem_ordType.mpr ⟨y, hyS, rfl⟩
  · obtain ⟨x, hxS, rfl⟩ := mem_ordType.mp hz
    exact isOrdinal_ordCollapse hS (hS x hxS)

/-- The graph of `ordCollapse S` on `S`, giving a bijection `S ↔ ordType S` inside `M`. -/
theorem ordCollapse_graph_mem {S : ZFSet.{u}} (hSM : S ∈ M)
    (hS : ∀ y ∈ S, ZFSet.IsOrdinal y) :
    ordType S ∈ M ∧ ∃ f ∈ M, IsBijection S (ordType S) f ∧
      ∀ x ∈ S, apply f x = ordCollapse S x := by
  obtain ⟨f, hfM, hfFn, hfDom, hfApp⟩ := mkFuncIn_mem (M := M) hSM
    (fun x hx => ordCollapse_mem hSM (TransitiveModel.trans hSM hx))
    (definable2_ordCollapse hSM)
  have hRanEq : ran f = ordType S := by
    ext z; rw [mem_ran, mem_ordType]
    constructor
    · rintro ⟨x, hxz⟩
      have hxS : x ∈ S := hfDom ▸ mem_dom.mpr ⟨z, hxz⟩
      exact ⟨x, hxS, (hfApp x hxS).symm.trans (apply_eq_of_mem hfFn hxz)⟩
    · rintro ⟨x, hxS, rfl⟩
      exact ⟨x, hfApp x hxS ▸ pair_apply_mem hfFn (hfDom.symm ▸ hxS)⟩
  have hOTM : ordType S ∈ M := hRanEq ▸ ran_mem hfM
  have hfFunc : ZFSet.IsFunc S (ordType S) f := by
    rw [← hRanEq, ← hfDom]
    exact hfFn.isFunc_dom_ran
  have hfInj : IsInjection S (ordType S) f :=
    isInjection_of_apply_inj hfFunc fun x₁ hx₁ x₂ hx₂ heq =>
      ordCollapse_inj_of_ordinals hS hx₁ hx₂ ((hfApp x₁ hx₁).symm.trans (heq.trans (hfApp x₂ hx₂)))
  have hfSurj : IsSurjection S (ordType S) f := by
    refine ⟨hfFunc, fun z hz => ?_⟩
    obtain ⟨x, hxS, rfl⟩ := mem_ordType.mp hz
    exact ⟨x, hxS, hfApp x hxS ▸ pair_apply_mem hfFn (hfDom.symm ▸ hxS)⟩
  exact ⟨hOTM, f, hfM, ⟨hfInj, hfSurj⟩, hfApp⟩

/-- Every set `a ∈ M` is in bijection with some ordinal `γ ∈ M` inside `M`. -/
theorem exists_ordinal_hasBijectionIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ∃ γ ∈ M, ZFSet.IsOrdinal γ ∧ HasBijectionIn M γ a := by
  obtain ⟨α, hαM, hαOrd, f, hfM, hfFunc, hfSurj⟩ := TransitiveModel.choice ha
  let S := ZFSet.sep (fun ξ =>
    ∀ η ∈ ξ, ∀ y ∈ a, ZFSet.pair η y ∈ f → ZFSet.pair ξ y ∉ f) α
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ η ∈ ρ 0, ∀ y ∈ ρ 1, ZFSet.pair η y ∈ ρ 2 → ZFSet.pair (ρ 0) y ∉ ρ 2) :=
      PureDelta0.ball 0 (PureDelta0.ball 2
        ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.pair_mem 2 0 4).not))
    have hD1 := hRaw.toDefinable1 (M := M) [a, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hαM
  have hSOrd : ∀ ξ ∈ S, ZFSet.IsOrdinal ξ := fun ξ hξ => hαOrd.mem (ZFSet.mem_sep.mp hξ).1
  have hBijSa : HasBijectionIn M S a := by
    let g := restrict f S
    have hgM : g ∈ M := restrict_mem hfM hSM
    have hgFunc : ZFSet.IsFunc S a g := by
      refine ⟨fun p hp => ?_, fun ξ hξ => ?_⟩
      · obtain ⟨hpf, ξ, hξS, y, rfl⟩ := mem_restrict.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hξS, (ZFSet.pair_mem_prod.mp (hfFunc.1 hpf)).2⟩
      · have hξα : ξ ∈ α := (ZFSet.mem_sep.mp hξ).1
        obtain ⟨y, hξy, hyu⟩ := hfFunc.2 ξ hξα
        exact ⟨y, pair_mem_restrict.mpr ⟨hξy, hξ⟩,
        fun y' hy' => hyu y' (pair_mem_restrict.mp hy').1⟩
    have hgInj : IsInjection S a g := by
      refine ⟨hgFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ y hya h1 h2 => ?_⟩
      have h1f := (pair_mem_restrict.mp h1).1
      have h2f := (pair_mem_restrict.mp h2).1
      rcases ZFSet.IsOrdinal.mem_trichotomous (hSOrd ξ₁ hξ₁) (hSOrd ξ₂ hξ₂) with hlt | heq | hgt
      · exact ((ZFSet.mem_sep.mp hξ₂).2 ξ₁ hlt y hya h1f h2f).elim
      · exact heq
      · exact ((ZFSet.mem_sep.mp hξ₁).2 ξ₂ hgt y hya h2f h1f).elim
    have hgSurj : IsSurjection S a g := by
      refine ⟨hgFunc, fun y hya => ?_⟩
      let E : Set Ordinal.{u} := { r | ∃ ξ ∈ α, r = ξ.rank ∧ ZFSet.pair ξ y ∈ f }
      obtain ⟨ξ₀, hξ₀α, hξ₀y⟩ := hfSurj y hya
      obtain ⟨ξ, hξα, hξr, hξy⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) E ⟨ξ₀.rank, ξ₀, hξ₀α, rfl, hξ₀y⟩
      have hξS : ξ ∈ S := ZFSet.mem_sep.mpr ⟨hξα, fun η hη y' _ hηy' hξy' => by
        have hyEq : y' = y := (isFunction_of_isFunc hfFunc).2 ξ y' y hξy' hξy
        subst hyEq
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) E
          ⟨η, hαOrd.isTransitive.mem_trans hη hξα, rfl, hηy'⟩ (hξr ▸ ZFSet.rank_lt_of_mem hη)⟩
      exact ⟨ξ, hξS, pair_mem_restrict.mpr ⟨hξy, hξS⟩⟩
    exact ⟨g, hgM, hgInj, hgSurj⟩
  obtain ⟨hOTM, c, hcM, hcBij, _⟩ := ordCollapse_graph_mem (M := M) hSM hSOrd
  exact ⟨ordType S, hOTM, isOrdinal_ordType hSOrd,
    hasBijectionIn_trans hOTM hSM ha (hasBijectionIn_symm hSM hOTM ⟨c, hcM, hcBij⟩) hBijSa⟩

/-- If an ordinal `κ ∈ M` does not inject into `a ∈ M`, then `a` injects into some `γ ∈ κ`. -/
theorem exists_mem_hasInjectionIn_of_not_hasInjectionIn {κ a : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (ha : a ∈ M)
    (hno : ¬ HasInjectionIn M κ a) :
    ∃ γ ∈ κ, HasInjectionIn M a γ := by
  obtain ⟨γ, hγM, hγOrd, hbij⟩ := exists_ordinal_hasBijectionIn (M := M) ha
  have hγa : HasInjectionIn M γ a := ⟨hbij.choose, hbij.choose_spec.1, hbij.choose_spec.2.1⟩
  have haγ : HasInjectionIn M a γ :=
    let hsym := hasBijectionIn_symm hγM ha hbij
    ⟨hsym.choose, hsym.choose_spec.1, hsym.choose_spec.2.1⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous hγOrd hκOrd with hlt | rfl | hgt
  · exact ⟨γ, hlt, haγ⟩
  · exact (hno hγa).elim
  · exact (hno (hasInjectionIn_trans hκM hγM ha
      (hasInjectionIn_of_subset hκM (hγOrd.isTransitive _ hgt)) hγa)).elim

/-- Every `a ∈ M` injects into `cardSuccIn M a`. -/
theorem hasInjectionIn_self_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn M a (cardSuccIn M a) := by
  obtain ⟨γ, hγ, hinj⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn
    (cardSuccIn_mem ha) (isOrdinal_cardSuccIn ha) ha (not_hasInjectionIn_cardSuccIn ha)
  exact hasInjectionIn_trans ha (TransitiveModel.trans (cardSuccIn_mem ha) hγ) (cardSuccIn_mem ha)
    hinj (hasInjectionIn_of_subset (TransitiveModel.trans (cardSuccIn_mem ha) hγ)
      ((isOrdinal_cardSuccIn (M := M) ha).isTransitive _ hγ))

end OrdCollapse

/-! ## Section 2: Internal Supercompactness and Strong Inaccessibility -/

section Supercompactness

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set `P_κ(λ)^M = { x ∈ 𝒫^M(λ) | ∃ γ ∈ κ, HasInjectionIn M x γ }` inside `M`. -/
def pKappaLambdaIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∃ γ ∈ κ, HasInjectionIn M x γ) (TransitiveModel.powersetIn M lam)

theorem pKappaLambdaIn_mem {κ lam : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M) :
    pKappaLambdaIn M κ lam ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun x => ∃ γ ∈ κ, ∃ f ∈ M, IsInjection x γ f) :=
    DefinablePred.bex_const hTrans hκM
      (DefinablePred.ex (Delta0Pred.isInjection hTrans hNe 2 1 0).toDefinable)
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.powersetIn_mem hlamM)

theorem mem_pKappaLambdaIn {κ lam x : ZFSet.{u}} (hlamM : lam ∈ M) :
    x ∈ pKappaLambdaIn M κ lam ↔ x ∈ M ∧ x ⊆ lam ∧ ∃ γ ∈ κ, HasInjectionIn M x γ := by
  unfold pKappaLambdaIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hlamM, and_assoc]

theorem empty_mem_pKappaLambdaIn {κ lam : ZFSet.{u}} (hlamM : lam ∈ M)
    (h0κ : (∅ : ZFSet.{u}) ∈ κ) :
    (∅ : ZFSet.{u}) ∈ pKappaLambdaIn M κ lam :=
  (mem_pKappaLambdaIn hlamM).mpr ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _,
    ∅, h0κ, hasInjectionIn_refl (TransitiveModel.empty_mem M)⟩

theorem singleton_mem_pKappaLambdaIn {κ lam α : ZFSet.{u}}
    (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M) (hα : α ∈ lam) :
    ({α} : ZFSet.{u}) ∈ pKappaLambdaIn M κ lam := by
  have hαM := TransitiveModel.trans hlamM hα
  refine (mem_pKappaLambdaIn hlamM).mpr ⟨TransitiveModel.singleton_mem hαM,
    fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hα, ZFSet.omega, hWκ, ?_⟩
  have hpair : ({α, α} : ZFSet.{u}) = {α} := by ext z; simp only [ZFSet.pair_eq_singleton,
      ZFSet.mem_singleton]
  rw [← hpair]
  exact isCountableIn_upair hαM hαM

/-- `U` is a normal, fine, `κ`-complete ultrafilter on `P_κ(λ)^M` inside `M`. -/
structure IsNormalFineKappaCompleteUltrafilterIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ lam U : ZFSet.{u}) : Prop where
  /-- `U ∈ M`. -/
  mem : U ∈ M
  /-- `U ⊆ 𝒫^M(P_κ(λ)^M)`. -/
  subset_powerset : U ⊆ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam)
  /-- `∅ ∉ U`. -/
  empty_notMem : (∅ : ZFSet.{u}) ∉ U
  /-- `P_κ(λ)^M ∈ U`. -/
  top_mem : pKappaLambdaIn M κ lam ∈ U
  /-- Upward closure in `𝒫^M(P_κ(λ)^M)`. -/
  upward : ∀ A ∈ U, ∀ B ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam), A ⊆ B → B ∈ U
  /-- Closure under binary intersection. -/
  inter_mem : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  /-- Ultrafilter property in `𝒫^M(P_κ(λ)^M)`. -/
  ultra : ∀ A ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam),
    A ∈ U ∨ pKappaLambdaIn M κ lam \ A ∈ U
  /-- Fineness: for every `α ∈ λ`, `{ x ∈ P_κ(λ)^M | α ∈ x } ∈ U`. -/
  fine : ∀ α ∈ lam, ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M κ lam) ∈ U
  /-- `κ`-completeness: for every `γ ∈ κ` and `g : γ → U` in `M`,
  `{ x ∈ P_κ(λ)^M | ∀ ξ ∈ γ, x ∈ apply g ξ } ∈ U`. -/
  kappa_complete : ∀ γ ∈ κ, ∀ g ∈ M, ZFSet.IsFunc γ U g →
    ZFSet.sep (fun x => ∀ ξ ∈ γ, x ∈ apply g ξ) (pKappaLambdaIn M κ lam) ∈ U
  /-- Normality (Fodor's property): every regressive `g : A → λ` (`A ∈ U`) in `M` is constant on
  some set in `U`. -/
  normal : ∀ A ∈ U, ∀ g ∈ M, ZFSet.IsFunc A lam g → (∀ x ∈ A, apply g x ∈ x) →
    ∃ α ∈ lam, ZFSet.sep (fun x => apply g x = α) A ∈ U

namespace IsNormalFineKappaCompleteUltrafilterIn

variable {κ lam U : ZFSet.{u}}

theorem mem_subset_pKappaLambda (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {A : ZFSet.{u}} (hA : A ∈ U) :
    A ∈ M ∧ A ⊆ pKappaLambdaIn M κ lam :=
  (TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (hU.subset_powerset hA)

theorem nonempty_of_mem (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {A : ZFSet.{u}} (hA : A ∈ U) : ∃ x, x ∈ A := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | hne
  · exact (hU.empty_notMem hA).elim
  · exact hne

theorem sdiff_notMem_of_mem (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {A : ZFSet.{u}} (hA : A ∈ U) : pKappaLambdaIn M κ lam \ A ∉ U := by
  intro hC
  have hinter : A ∩ (pKappaLambdaIn M κ lam \ A) ∈ U := hU.inter_mem A hA _ hC
  have hempty : A ∩ (pKappaLambdaIn M κ lam \ A) = ∅ := by
    ext x; simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.notMem_empty, iff_false]
    tauto
  exact hU.empty_notMem (hempty ▸ hinter)

theorem sdiff_mem_iff (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {A : ZFSet.{u}}
    (hAM : A ∈ M) (hAsub : A ⊆ pKappaLambdaIn M κ lam) :
    pKappaLambdaIn M κ lam \ A ∈ U ↔ A ∉ U := by
  refine ⟨fun hC hA => hU.sdiff_notMem_of_mem hA hC, fun hnot => ?_⟩
  rcases hU.ultra A ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mpr
      ⟨hAM, hAsub⟩) with hA | hC
  · exact (hnot hA).elim
  · exact hC

theorem mem_of_superset (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {A B : ZFSet.{u}}
    (hA : A ∈ U) (hBM : B ∈ M) (hBsub : B ⊆ pKappaLambdaIn M κ lam) (hAB : A ⊆ B) : B ∈ U :=
  hU.upward A hA B ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mpr
    ⟨hBM, hBsub⟩) hAB

/-- Partition / union form of `κ`-completeness: if `γ ∈ κ` and `g : γ → 𝒫^M(P_κ(λ)^M)` in `M`
covers a set in `U`, then `apply g ξ ∈ U` for some `ξ ∈ γ`. -/
theorem exists_mem_of_sUnion_mem (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {γ g : ZFSet.{u}} (hγκ : γ ∈ κ) (hgM : g ∈ M)
    (hgFunc : ZFSet.IsFunc γ (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam)) g)
    (hcov : ZFSet.sep (fun x => ∃ ξ ∈ γ, x ∈ apply g ξ) (pKappaLambdaIn M κ lam) ∈ U) :
    ∃ ξ ∈ γ, apply g ξ ∈ U := by
  by_contra hnone
  push Not at hnone
  have hPM : pKappaLambdaIn M κ lam ∈ M := pKappaLambdaIn_mem hκM hlamM
  have hγM : γ ∈ M := TransitiveModel.trans hκM hγκ
  -- Build the complement function `c : γ → U` sending `ξ ↦ P \ apply g ξ`.
  let P := pKappaLambdaIn M κ lam
  let c := ZFSet.sep (fun p => ∃ ξ ∈ γ, ∃ B ∈ U,
      p = ZFSet.pair ξ B ∧ ∀ x ∈ P, x ∈ B ↔ x ∉ apply g ξ) (ZFSet.prod γ U)
  have hcM : c ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=γ, 2=U, 3=P, 4=g`
        ∃ ξ ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair ξ B ∧
          ∀ x ∈ ρ 3, (x ∈ B ↔ ∀ A ∈ ran (ρ 4), ZFSet.pair ξ A ∈ ρ 4 → x ∉ A)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.ball 5
            ((PureDelta0.mem 0 1).iff
              (PureDelta0.ball_ran 7
                ((PureDelta0.pair_mem 3 0 8).imp (PureDelta0.mem 1 0).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [γ, U, P, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hγM
      · exact hU.mem
      · exact hPM
      · exact hgM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hγM hU.mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun hξ =>
      exists_congr fun B => and_congr_right fun _ =>
      and_congr_right fun _ => forall_congr' fun x => imp_congr_right fun _ =>
      iff_congr Iff.rfl ?_
    have hfn := isFunction_of_isFunc hgFunc
    have hdom := dom_eq_of_isFunc hgFunc
    constructor
    · intro h hx
      exact h (apply g ξ) (mem_ran.mpr ⟨ξ, pair_apply_mem hfn (hdom.symm ▸ hξ)⟩)
        (pair_apply_mem hfn (hdom.symm ▸ hξ)) hx
    · intro h A _ hξA hxA
      exact h ((apply_eq_of_mem hfn hξA) ▸ hxA)
  have hcFunc : ZFSet.IsFunc γ U c := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hA := (TransitiveModel.mem_powersetIn hPM).mp (apply_mem_codomain hgFunc hξ)
    have hCU : P \ apply g ξ ∈ U := (hU.sdiff_mem_iff hκM hlamM hA.1 hA.2).mpr (hnone ξ hξ)
    refine ⟨P \ apply g ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hCU⟩,
      ξ, hξ, P \ apply g ξ, hCU, rfl, fun x hxP => by simp only [ZFSet.mem_sdiff, hxP, true_and]⟩,
      fun B' hB' => ?_⟩
    obtain ⟨_, ξ', _, B'', hB''U, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hBsub := (hU.mem_subset_pKappaLambda hκM hlamM hB''U).2
    ext x
    rw [ZFSet.mem_sdiff]
    exact ⟨fun hx => ⟨hBsub hx, (hiff x (hBsub hx)).mp hx⟩,
      fun ⟨hxP, hnot⟩ => (hiff x hxP).mpr hnot⟩
  have hInterU := hU.kappa_complete γ hγκ c hcM hcFunc
  have hBothU := hU.inter_mem _ hcov _ hInterU
  obtain ⟨x, hx⟩ := hU.nonempty_of_mem hBothU
  obtain ⟨hx1, hx2⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨hxP, ξ, hξ, hxA⟩ := ZFSet.mem_sep.mp hx1
  have hxC : x ∈ apply c ξ := (ZFSet.mem_sep.mp hx2).2 ξ hξ
  have hpC : ZFSet.pair ξ (apply c ξ) ∈ c :=
    pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
  obtain ⟨_, ξ', _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpC
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact (hiff x hxP).mp hxC hxA

end IsNormalFineKappaCompleteUltrafilterIn

/-- A cardinal `κ` is **supercompact** inside `M` if `κ ∈ M` is a regular uncountable cardinal
in `M` such that for every ordinal `λ ∈ M` with `κ ⊆ λ`, there exists a normal, fine,
`κ`-complete ultrafilter on `P_κ(λ)^M` in `M`. -/
def IsSupercompactIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : Prop :=
  κ ∈ M ∧ ZFSet.omega.{u} ∈ κ ∧ IsRegularCardinalIn M κ ∧
  ∀ lam ∈ M, ZFSet.IsOrdinal lam → κ ⊆ lam →
    ∃ U ∈ M, IsNormalFineKappaCompleteUltrafilterIn M κ lam U

/-- Every element of `P_κ(κ)^M` has `⋃₀ x ∈ κ` when `κ` is a regular uncountable cardinal. -/
theorem sUnion_mem_of_mem_pKappaKappa {κ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκReg : IsRegularCardinalIn M κ)
    (hx : x ∈ pKappaLambdaIn M κ κ) :
    ZFSet.sUnion x ∈ κ := by
  obtain ⟨hxM, hxSub, γ, hγκ, hxInj⟩ := (mem_pKappaLambdaIn hκM).mp hx
  have hUOrd : ZFSet.IsOrdinal (ZFSet.sUnion x) :=
    isOrdinal_sUnion fun α hα => hκReg.1.1.mem (hxSub hα)
  have hUM : ZFSet.sUnion x ∈ M := TransitiveModel.sUnion_mem hxM
  rcases ZFSet.eq_empty_or_nonempty x with rfl | ⟨α₀, hα₀⟩
  · rw [ZFSet.sUnion_empty]
    exact hκReg.1.1.isTransitive.mem_trans ZFSet.omega_zero hWκ
  · have hγM : γ ∈ M := TransitiveModel.trans hκM hγκ
    obtain ⟨g, hgM, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hxM hγM hα₀ hxInj
    have hgFuncκ : ZFSet.IsFunc γ κ g := by
      refine ⟨fun p hp => ?_, hgFunc.2⟩
      obtain ⟨ξ, hξ, α, hα, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hxSub hα⟩
    obtain ⟨β, hβκ, hβBd⟩ := hκReg.2.2 γ hγκ g hgM hgFuncκ
    have hSubβ : ZFSet.sUnion x ⊆ β := by
      intro z hz
      obtain ⟨α, hαx, hzα⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨ξ, hξγ, hξα⟩ := hgSurj α hαx
      have hαβ : α ∈ β := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξα) ▸ hβBd ξ hξγ
      exact (hκReg.1.1.mem hβκ).isTransitive.mem_trans hzα hαβ
    rcases ZFSet.IsOrdinal.mem_trichotomous hUOrd (hκReg.1.1.mem hβκ) with hlt | rfl | hgt
    · exact hκReg.1.1.isTransitive.mem_trans hlt hβκ
    · exact hβκ
    · exact (ZFSet.mem_irrefl β (hSubβ hgt)).elim

/-- Every supercompact cardinal `κ` in `M` is a strong limit cardinal: for every `μ ∈ κ`,
`𝒫^M(μ)` injects into some `γ ∈ κ` inside `M`. -/
theorem exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn {κ μ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) (hμκ : μ ∈ κ) :
    ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.powersetIn M μ) γ := by
  obtain ⟨hκM, hWκ, hκReg, hUlt⟩ := hSC
  have hμM : μ ∈ M := TransitiveModel.trans hκM hμκ
  have hPowM : TransitiveModel.powersetIn M μ ∈ M := TransitiveModel.powersetIn_mem hμM
  refine exists_mem_hasInjectionIn_of_not_hasInjectionIn hκM hκReg.1.1 hPowM ?_
  rintro ⟨f, hfM, hfInj⟩
  obtain ⟨U, _, hU⟩ := hUlt κ hκM hκReg.1.1 (fun _ h => h)
  let P := pKappaLambdaIn M κ κ
  have hPM : P ∈ M := pKappaLambdaIn_mem hκM hκM
  -- Helper: `sUnion x ∈ κ` for all `x ∈ P`.
  have hSU : ∀ x ∈ P, ZFSet.sUnion x ∈ κ := fun x hx =>
    sUnion_mem_of_mem_pKappaKappa hκM hWκ hκReg hx
  -- For each `ξ ∈ μ`, decide whether `{ x ∈ P | ξ ∈ apply f (sUnion x) } ∈ U`.
  let A_of (ξ : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun x => ξ ∈ apply f (ZFSet.sUnion x)) P
  have hA_mem : ∀ ξ ∈ μ, A_of ξ ∈ M := fun ξ hξ => by
    have hξM := TransitiveModel.trans hμM hξ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=x, 1=ξ, 2=f, 3=P`
        ∃ p ∈ ρ 2, ∀ a b, p = ZFSet.pair a b →
          ((∀ z ∈ a, ∃ t ∈ ρ 0, z ∈ t) ∧ (∀ t ∈ ρ 0, t ⊆ a)) ∧ ρ 1 ∈ b) :=
      PureDelta0.bex 2 (PureDelta0.ball_pair 0
        (((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.mem 1 0))).and
          (PureDelta0.ball 3 (PureDelta0.subset 0 2))).and (PureDelta0.mem 4 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ξ, f, P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hPM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hfn := isFunction_of_isFunc hfInj.1
    constructor
    · rintro ⟨p, hpf, hp⟩
      obtain ⟨a, b, rfl⟩ := hfn.1 p hpf
      obtain ⟨⟨h1, h2⟩, hξb⟩ := hp a b rfl
      have haEq : a = ZFSet.sUnion (ρ 0) := by
        ext z; rw [ZFSet.mem_sUnion]
        exact ⟨h1 z, fun ⟨t, ht, hzt⟩ => h2 t ht hzt⟩
      rw [← haEq, apply_eq_of_mem hfn hpf]
      exact hξb
    · intro hξapp
      have hdom : ZFSet.sUnion (ρ 0) ∈ dom f := by
        by_contra hnd
        rw [apply_eq_empty_of_notMem_dom hnd] at hξapp
        exact ZFSet.notMem_empty _ hξapp
      refine ⟨ZFSet.pair (ZFSet.sUnion (ρ 0)) (apply f (ZFSet.sUnion (ρ 0))),
        pair_apply_mem hfn hdom, fun a b heq => ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨⟨fun z hz => ZFSet.mem_sUnion.mp hz,
        fun t ht z hzt => ZFSet.mem_sUnion.mpr ⟨t, ht, hzt⟩⟩, hξapp⟩
  let S := ZFSet.sep (fun ξ => A_of ξ ∈ U) μ
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=ξ, 1=U, 2=P, 3=f`
        ∃ A ∈ ρ 1, ∀ x ∈ ρ 2,
          (x ∈ A ↔ ∃ p ∈ ρ 3, ∀ a b, p = ZFSet.pair a b →
            ((∀ z ∈ a, ∃ t ∈ x, z ∈ t) ∧ (∀ t ∈ x, t ⊆ a)) ∧ ρ 0 ∈ b)) :=
      PureDelta0.bex 1 (PureDelta0.ball 3
        ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 5 (PureDelta0.ball_pair 0
            (((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.mem 1 0))).and
              (PureDelta0.ball 3 (PureDelta0.subset 0 2))).and (PureDelta0.mem 5 0))))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, P, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hμM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hfn := isFunction_of_isFunc hfInj.1
    have hChar : ∀ x ∈ P, (∃ p ∈ f, ∀ a b, p = ZFSet.pair a b →
        ((∀ z ∈ a, ∃ t ∈ x, z ∈ t) ∧ (∀ t ∈ x, t ⊆ a)) ∧ ρ 0 ∈ b) ↔
        ρ 0 ∈ apply f (ZFSet.sUnion x) := fun x hx => by
      constructor
      · rintro ⟨p, hpf, hp⟩
        obtain ⟨a, b, rfl⟩ := hfn.1 p hpf
        obtain ⟨⟨h1, h2⟩, hξb⟩ := hp a b rfl
        have haEq : a = ZFSet.sUnion x := by
          ext z; rw [ZFSet.mem_sUnion]
          exact ⟨h1 z, fun ⟨t, ht, hzt⟩ => h2 t ht hzt⟩
        rwa [← haEq, apply_eq_of_mem hfn hpf]
      · intro hξapp
        have hdom : ZFSet.sUnion x ∈ dom f := (dom_eq_of_isFunc hfInj.1).symm ▸ hSU x hx
        refine ⟨ZFSet.pair (ZFSet.sUnion x) (apply f (ZFSet.sUnion x)),
          pair_apply_mem hfn hdom, fun a b heq => ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact ⟨⟨fun z hz => ZFSet.mem_sUnion.mp hz,
          fun t ht z hzt => ZFSet.mem_sUnion.mpr ⟨t, ht, hzt⟩⟩, hξapp⟩
    constructor
    · rintro ⟨A, hAU, hAiff⟩
      have hAEq : A = A_of (ρ 0) := by
        have hAsub := (hU.mem_subset_pKappaLambda hκM hκM hAU).2
        ext x; rw [ZFSet.mem_sep]
        exact ⟨fun hxA => ⟨hAsub hxA, (hChar x (hAsub hxA)).mp ((hAiff x (hAsub hxA)).mp hxA)⟩,
          fun ⟨hxP, hxApp⟩ => (hAiff x hxP).mpr ((hChar x hxP).mpr hxApp)⟩
      exact hAEq ▸ hAU
    · intro hAU
      exact ⟨A_of (ρ 0), hAU, fun x hxP => by
        rw [ZFSet.mem_sep, and_iff_right hxP, hChar x hxP]⟩
  -- Build `g : μ → U` sending `ξ ↦ A_of ξ` if `ξ ∈ S` else `P \ A_of ξ`.
  let g := ZFSet.sep (fun p => ∃ ξ ∈ μ, ∃ B ∈ U, p = ZFSet.pair ξ B ∧
      ∀ x ∈ P, x ∈ B ↔ (ξ ∈ S ↔ ξ ∈ apply f (ZFSet.sUnion x))) (ZFSet.prod μ U)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=μ, 2=U, 3=P, 4=S, 5=f`
        ∃ ξ ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair ξ B ∧
          ∀ x ∈ ρ 3, (x ∈ B ↔ (ξ ∈ ρ 4 ↔
            ∃ q ∈ ρ 5, ∀ a b, q = ZFSet.pair a b →
              ((∀ z ∈ a, ∃ t ∈ x, z ∈ t) ∧ (∀ t ∈ x, t ⊆ a)) ∧ ξ ∈ b))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.ball 5
            ((PureDelta0.mem 0 1).iff
              ((PureDelta0.mem 2 7).iff
                (PureDelta0.bex 8 (PureDelta0.ball_pair 0
                  (((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.mem 1 0))).and
                    (PureDelta0.ball 3 (PureDelta0.subset 0 2))).and (PureDelta0.mem 5 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [μ, U, P, S, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hμM hU.mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hfn := isFunction_of_isFunc hfInj.1
    refine exists_congr fun ξ => and_congr_right fun _ =>
      exists_congr fun B => and_congr_right fun _ =>
      and_congr_right fun _ => forall_congr' fun x => imp_congr_right fun hx =>
      iff_congr Iff.rfl (iff_congr Iff.rfl ?_)
    constructor
    · rintro ⟨q, hqf, hq⟩
      obtain ⟨a, b, rfl⟩ := hfn.1 q hqf
      obtain ⟨⟨h1, h2⟩, hξb⟩ := hq a b rfl
      have haEq : a = ZFSet.sUnion x := by
        ext z; rw [ZFSet.mem_sUnion]
        exact ⟨h1 z, fun ⟨t, ht, hzt⟩ => h2 t ht hzt⟩
      rwa [← haEq, apply_eq_of_mem hfn hqf]
    · intro hξapp
      have hdom : ZFSet.sUnion x ∈ dom f := (dom_eq_of_isFunc hfInj.1).symm ▸ hSU x hx
      refine ⟨ZFSet.pair (ZFSet.sUnion x) (apply f (ZFSet.sUnion x)),
        pair_apply_mem hfn hdom, fun a b heq => ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨⟨fun z hz => ZFSet.mem_sUnion.mp hz,
        fun t ht z hzt => ZFSet.mem_sUnion.mpr ⟨t, ht, hzt⟩⟩, hξapp⟩
  have hgFunc : ZFSet.IsFunc μ U g := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hξS : ξ ∈ S
    · have hAU : A_of ξ ∈ U := (ZFSet.mem_sep.mp hξS).2
      refine ⟨A_of ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hAU⟩,
        ξ, hξ, A_of ξ, hAU, rfl, fun x hxP => by
          simp only [A_of, ZFSet.mem_sep, hxP, true_and, hξS, true_iff]⟩, fun B' hB' => ?_⟩
      obtain ⟨_, ξ', _, B'', hB''U, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hBsub := (hU.mem_subset_pKappaLambda hκM hκM hB''U).2
      ext x; rw [ZFSet.mem_sep]
      exact ⟨fun hx => ⟨hBsub hx, ((hiff x (hBsub hx)).mp hx).mp hξS⟩,
        fun ⟨hxP, hxApp⟩ => (hiff x hxP).mpr (by simp only [hξS, hxApp])⟩
    · have hAnotU : A_of ξ ∉ U := fun h => hξS (ZFSet.mem_sep.mpr ⟨hξ, h⟩)
      have hCU : P \ A_of ξ ∈ U :=
        (hU.sdiff_mem_iff hκM hκM (hA_mem ξ hξ) ZFSet.sep_subset).mpr hAnotU
      refine ⟨P \ A_of ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hCU⟩,
        ξ, hξ, P \ A_of ξ, hCU, rfl, fun x hxP => by
          simp only [A_of, ZFSet.mem_sdiff, ZFSet.mem_sep, hxP, true_and, hξS, false_iff]⟩,
        fun B' hB' => ?_⟩
      obtain ⟨_, ξ', _, B'', hB''U, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hBsub := (hU.mem_subset_pKappaLambda hκM hκM hB''U).2
      ext x; rw [ZFSet.mem_sdiff, ZFSet.mem_sep]
      exact ⟨fun hx => ⟨hBsub hx, fun ⟨_, hxApp⟩ => hξS (((hiff x (hBsub hx)).mp hx).mpr hxApp)⟩,
        fun ⟨hxP, hnot⟩ => (hiff x hxP).mpr ⟨fun h => (hξS h).elim, fun h => (hnot ⟨hxP, h⟩).elim⟩⟩
  let B := ZFSet.sep (fun x => ∀ ξ ∈ μ, x ∈ apply g ξ) P
  have hBU : B ∈ U := hU.kappa_complete μ hμκ g hgM hgFunc
  have hBconst : ∀ x ∈ B, apply f (ZFSet.sUnion x) = S := fun x hxB => by
    obtain ⟨hxP, hxAll⟩ := ZFSet.mem_sep.mp hxB
    have hfxSub : apply f (ZFSet.sUnion x) ⊆ μ :=
      ((TransitiveModel.mem_powersetIn hμM).mp (apply_mem_codomain hfInj.1 (hSU x hxP))).2
    ext ξ
    constructor
    · intro hξf
      have hξμ : ξ ∈ μ := hfxSub hξf
      have hpg : ZFSet.pair ξ (apply g ξ) ∈ g :=
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξμ)
      obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpg
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ((hiff x hxP).mp (hxAll ξ hξμ)).mpr hξf
    · intro hξS
      have hξμ : ξ ∈ μ := (ZFSet.mem_sep.mp hξS).1
      have hpg : ZFSet.pair ξ (apply g ξ) ∈ g :=
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξμ)
      obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpg
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ((hiff x hxP).mp (hxAll ξ hξμ)).mp hξS
  obtain ⟨x₀, hx₀B⟩ := hU.nonempty_of_mem hBU
  let β₀ := ZFSet.sUnion x₀
  have hβ₀κ : β₀ ∈ κ := hSU x₀ (ZFSet.mem_sep.mp hx₀B).1
  have hκLim : IsLimitOrdinal κ := isLimitOrdinal_of_isCardinalIn hκM hκReg.1 hκReg.2.1
  let α := insert β₀ β₀
  have hακ : α ∈ κ := hκLim.2.2 β₀ hβ₀κ
  have hCU : ZFSet.sep (fun x => α ∈ x) P ∈ U := hU.fine α hακ
  obtain ⟨x₁, hx₁⟩ := hU.nonempty_of_mem (hU.inter_mem B hBU _ hCU)
  obtain ⟨hx₁B, hx₁C⟩ := ZFSet.mem_inter.mp hx₁
  have hEq : ZFSet.sUnion x₁ = β₀ :=
    hfInj.apply_inj (hSU x₁ (ZFSet.mem_sep.mp hx₁B).1) hβ₀κ
      ((hBconst x₁ hx₁B).trans (hBconst x₀ hx₀B).symm)
  have hαx₁ : α ∈ x₁ := (ZFSet.mem_sep.mp hx₁C).2
  have hβ₀mem : β₀ ∈ ZFSet.sUnion x₁ := ZFSet.mem_sUnion.mpr ⟨α, hαx₁, ZFSet.mem_insert β₀ β₀⟩
  exact ZFSet.mem_irrefl β₀ (hEq ▸ hβ₀mem)

theorem hasInjectionIn_powersetIn_of_isSupercompactIn {κ μ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) (hμκ : μ ∈ κ) :
    HasInjectionIn M (TransitiveModel.powersetIn M μ) κ := by
  obtain ⟨γ, hγκ, hinj⟩ := exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn hSC hμκ
  have hμM := TransitiveModel.trans hSC.1 hμκ
  have hγM := TransitiveModel.trans hSC.1 hγκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hμM) hγM hSC.1 hinj
    (hasInjectionIn_of_subset hγM (hSC.2.2.1.1.1.isTransitive _ hγκ))

/-- For a supercompact cardinal `κ` in `M` and `α, μ ∈ κ`, `funsIn M α μ` has cardinality `< κ`. -/
theorem exists_lt_hasInjectionIn_funsIn_of_isSupercompactIn {κ α μ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) (hακ : α ∈ κ) (hμκ : μ ∈ κ) :
    ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.funsIn M α μ) γ := by
  have ⟨hκM, hWκ, hκReg, _⟩ := hSC
  have hαM := TransitiveModel.trans hκM hακ
  have hμM := TransitiveModel.trans hκM hμκ
  let θ := ZFSet.omega.{u} ∪ α ∪ μ
  have hθκ : θ ∈ κ :=
    union_mem_of_isOrdinal hκReg.1.1 (union_mem_of_isOrdinal hκReg.1.1 hWκ hακ) hμκ
  have hθM := TransitiveModel.trans hκM hθκ
  have hθOrd : ZFSet.IsOrdinal θ :=
    isOrdinal_union (isOrdinal_union isOrdinal_omega (hκReg.1.1.mem hακ)) (hκReg.1.1.mem hμκ)
  let ν := cardIn M θ
  have hνM := cardIn_mem (M := M) hθM
  have hνCard := isCardinalIn_cardIn (M := M) hθM
  have hνSubθ : ν ⊆ θ := cardIn_le_of_hasInjectionIn hθM hθM hθOrd (hasInjectionIn_refl hθM)
  have hνκ : ν ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hνCard.1 hθOrd with hlt | heq | hgt
    · exact hκReg.1.1.isTransitive.mem_trans hlt hθκ
    · change cardIn M θ ∈ κ; rw [heq]; exact hθκ
    · exact (ZFSet.mem_irrefl _ (hνSubθ hgt)).elim
  have hWν : ZFSet.omega.{u} ⊆ ν := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hνCard.1 with hlt | heq | hgt
    · exact hνCard.1.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exfalso
      exact (isCardinalIn_alephNatIn 0).2 ν hgt
        (hasInjectionIn_trans TransitiveModel.omega_mem hθM hνM
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun z hz =>
            ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz))))
          (hasInjectionIn_cardIn hθM))
  have hαν : HasInjectionIn M α ν :=
    hasInjectionIn_trans hαM hθM hνM
      (hasInjectionIn_of_subset hαM fun z hz =>
        ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))
      (hasInjectionIn_cardIn hθM)
  have hμν : HasInjectionIn M μ ν :=
    hasInjectionIn_trans hμM hθM hνM
      (hasInjectionIn_of_subset hμM fun z hz => ZFSet.mem_union.mpr (Or.inr hz))
      (hasInjectionIn_cardIn hθM)
  have hProdν : HasInjectionIn M (ZFSet.prod α μ) ν :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hαM hμM) (TransitiveModel.prod_mem hνM hνM) hνM
      (hasInjectionIn_prod_map hαM hμM hνM hνM hαν hμν)
      (hasInjectionIn_card_prod_self hνM hνCard hWν)
  -- `funsIn M α μ ⊆ powersetIn M (α × μ) ↪ powersetIn M ν`!
  obtain ⟨e, heM, heInj⟩ := hProdν
  let mapPow := ZFSet.sep (fun p => ∃ f ∈ TransitiveModel.funsIn M α μ,
      ∃ B ∈ TransitiveModel.powersetIn M ν, p = ZFSet.pair f B ∧
      ∀ y ∈ ν, y ∈ B ↔ ∃ x ∈ f, ZFSet.pair x y ∈ e)
    (ZFSet.prod (TransitiveModel.funsIn M α μ) (TransitiveModel.powersetIn M ν))
  have hFM : TransitiveModel.funsIn M α μ ∈ M := TransitiveModel.funsIn_mem hαM hμM
  have hPνM : TransitiveModel.powersetIn M ν ∈ M := TransitiveModel.powersetIn_mem hνM
  have hMapM : mapPow ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair f B ∧
          ∀ y ∈ ρ 3, (y ∈ B ↔ ∃ x ∈ f, ZFSet.pair x y ∈ ρ 4)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.ball 5
            ((PureDelta0.mem 0 1).iff (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 8))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M α μ, TransitiveModel.powersetIn M ν, ν, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFM hPνM)
  have hInjPow :
      HasInjectionIn M (TransitiveModel.funsIn M α μ) (TransitiveModel.powersetIn M ν) := by
    refine ⟨mapPow, hMapM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩,
      fun f₁ hf₁ f₂ hf₂ B _ h1 h2 => ?_⟩
    · have hfM := TransitiveModel.trans hFM hf
      let img := ZFSet.sep (fun y => ∃ x ∈ f, ZFSet.pair x y ∈ e) ν
      have hImgM : img ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD1 := hRaw.toDefinable1 (M := M) [f, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hνM
      have hImgP : img ∈ TransitiveModel.powersetIn M ν :=
        (TransitiveModel.mem_powersetIn hνM).mpr ⟨hImgM, ZFSet.sep_subset⟩
      refine ⟨img, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hImgP⟩,
        f, hf, img, hImgP, rfl, fun y hy => by simp [img, hy]⟩, fun B' hB' => ?_⟩
      obtain ⟨_, _, _, B'', hB''P, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hBsub := ((TransitiveModel.mem_powersetIn hνM).mp hB''P).2
      ext y; rw [ZFSet.mem_sep]
      exact ⟨fun hy => ⟨hBsub hy, (hiff y (hBsub hy)).mp hy⟩,
        fun ⟨hyν, hex⟩ => (hiff y hyν).mpr hex⟩
    · obtain ⟨_, _, _, _, _, hp1, hiff1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, hiff2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hf₁Sub := ((TransitiveModel.mem_funsIn hαM hμM).mp hf₁).2.1
      have hf₂Sub := ((TransitiveModel.mem_funsIn hαM hμM).mp hf₂).2.1
      ext x
      constructor
      · intro hx1
        have hxProd := hf₁Sub hx1
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x hxProd
        have hyν := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        have hyB : y ∈ B := (hiff1 y hyν).mpr ⟨x, hx1, hxy⟩
        obtain ⟨x', hx'2, hx'y⟩ := (hiff2 y hyν).mp hyB
        have hxEq : x = x' := heInj.2 x hxProd x' (hf₂Sub hx'2) y hyν hxy hx'y
        exact hxEq ▸ hx'2
      · intro hx2
        have hxProd := hf₂Sub hx2
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x hxProd
        have hyν := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        have hyB : y ∈ B := (hiff2 y hyν).mpr ⟨x, hx2, hxy⟩
        obtain ⟨x', hx'1, hx'y⟩ := (hiff1 y hyν).mp hyB
        have hxEq : x = x' := heInj.2 x hxProd x' (hf₁Sub hx'1) y hyν hxy hx'y
        exact hxEq ▸ hx'1
  obtain ⟨γ, hγκ, hPνγ⟩ := exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn hSC hνκ
  exact ⟨γ, hγκ, hasInjectionIn_trans hFM hPνM (TransitiveModel.trans hκM hγκ) hInjPow hPνγ⟩

/-- `P = powersetIn M V` is definable in `(V, P)` inside `M`. -/
theorem definable2_powersetIn :
    Definable2 M (fun V P => P = TransitiveModel.powersetIn M V) := by
  have h1 : DefinablePred M (fun ρ =>
      (∀ y ∈ ρ 1, y ⊆ ρ 0) ∧ ∀ y ∈ M, y ⊆ ρ 0 → y ∈ ρ 1) :=
    (Delta0Pred.ball TransitiveModel.trans 1
      (Delta0Pred.subset TransitiveModel.trans
        TransitiveModel.nonempty 0 1)).toDefinable.and
      (DefinablePred.all ((Delta0Pred.subset TransitiveModel.trans
        TransitiveModel.nonempty 0 1).toDefinable.imp
        (Delta0Pred.mem TransitiveModel.nonempty 0 2).toDefinable))
  refine h1.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨hsub, hsup⟩
    ext y; rw [TransitiveModel.mem_powersetIn (hρ 0)]
    exact ⟨fun hy => ⟨TransitiveModel.trans (hρ 1) hy, hsub y hy⟩,
      fun ⟨hyM, hySub⟩ => hsup y hyM hySub⟩
  · intro heq; rw [heq]
    exact ⟨fun y hy => ((TransitiveModel.mem_powersetIn (hρ 0)).mp hy).2,
      fun y hyM hySub => (TransitiveModel.mem_powersetIn (hρ 0)).mpr ⟨hyM, hySub⟩⟩

/-- For every `α ∈ κ` with `κ` supercompact in `M`, `V_α^M` has cardinality `< κ`. -/
theorem exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn {κ α : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) (hακ : α ∈ κ) :
    ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ := by
  have ⟨hκM, hWκ, hκReg, _⟩ := hSC
  have hVDef : Definable2 M (fun β V => V = vStageIn M β) :=
    wfRec_definable (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep
  have hPowDef := definable2_powersetIn (M := M)
  induction α using ZFSet.inductionOn with
  | h α ih =>
    have hαM := TransitiveModel.trans hκM hακ
    have hαOrd := hκReg.1.1.mem hακ
    let F := ZFSet.range (fun β : α => TransitiveModel.powersetIn M (vStageIn M β.val))
    have hFM : F ∈ M := by
      have hQDef : Definable2 M (fun β P => ∃ V ∈ M, V = vStageIn M β ∧
          P = TransitiveModel.powersetIn M V) :=
        (DefinablePred.ex ((hVDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (hPowDef.reindex (fun | 0 => 0 | 1 => 2 | n => n)))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hfun : ∀ β ∈ α, ∃! P, P ∈ M ∧ ∃ V ∈ M, V = vStageIn M β ∧
          P = TransitiveModel.powersetIn M V := fun β hβ => by
        have hβM := TransitiveModel.trans hαM hβ
        refine ⟨TransitiveModel.powersetIn M (vStageIn M β),
          ⟨TransitiveModel.powersetIn_mem (vStageIn_mem hβM),
            vStageIn M β, vStageIn_mem hβM, rfl, rfl⟩, ?_⟩
        rintro P ⟨_, V, _, rfl, rfl⟩; rfl
      obtain ⟨B, hBM, hB⟩ := TransitiveModel.replacement_of_definable hQDef hαM hfun
      have hFEq : F = B := by
        ext P; rw [ZFSet.mem_range, hB]
        constructor
        · rintro ⟨⟨β, hβ⟩, rfl⟩
          have hβM := TransitiveModel.trans hαM hβ
          exact ⟨TransitiveModel.powersetIn_mem (vStageIn_mem hβM),
            β, hβ, vStageIn M β, vStageIn_mem hβM, rfl, rfl⟩
        · rintro ⟨_, β, hβ, V, _, rfl, rfl⟩
          exact ⟨⟨β, hβ⟩, rfl⟩
      exact hFEq ▸ hBM
    have hVSub : vStageIn M α ⊆ ZFSet.sUnion F := by
      intro y hy
      obtain ⟨hyM, hyrk⟩ := (mem_vStageIn_iff hαM hαOrd).mp hy
      let β := y.rank.toZFSet
      have hβα : β ∈ α := by
        rw [← hαOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨y.rank, hyrk, rfl⟩
      have hβM := TransitiveModel.trans hαM hβα
      refine ZFSet.mem_sUnion.mpr ⟨TransitiveModel.powersetIn M (vStageIn M β),
        ZFSet.mem_range.mpr ⟨⟨β, hβα⟩, rfl⟩, (TransitiveModel.mem_powersetIn (vStageIn_mem hβM)).mpr
          ⟨hyM, fun z hzy => (mem_vStageIn_iff hβM (hαOrd.mem hβα)).mpr
            ⟨TransitiveModel.trans hyM hzy, by
              rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hzy⟩⟩⟩
    have hFLt : ∃ γ ∈ κ, HasInjectionIn M F γ := by
      let surj := ZFSet.sep (fun p => ∃ β ∈ α, ∃ P ∈ F,
          p = ZFSet.pair β P ∧ P = TransitiveModel.powersetIn M (vStageIn M β)) (ZFSet.prod α F)
      have hSurjM : surj ∈ M := by
        have hP : Definable1 M (fun p => ∃ β ∈ α, ∃ P ∈ F,
            p = ZFSet.pair β P ∧ ∃ V ∈ M, V = vStageIn M β ∧
            P = TransitiveModel.powersetIn M V) :=
          (DefinablePred.bex_const TransitiveModel.trans hαM
            (DefinablePred.bex_const TransitiveModel.trans hFM
              ((Delta0Pred.isPair TransitiveModel.trans
                TransitiveModel.nonempty 1 0 2).toDefinable.and
                (DefinablePred.ex ((hVDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                  (hPowDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))))))).of_iff fun _ _ => by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
        refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ => ?_)
          (TransitiveModel.prod_mem hαM hFM)
        refine exists_congr fun β => and_congr_right fun hβ =>
          exists_congr fun P => and_congr_right fun _ => and_congr_right fun _ => ?_
        have hβM := TransitiveModel.trans hαM hβ
        exact ⟨fun ⟨V, _, hV, hP⟩ => hV ▸ hP, fun hP => ⟨vStageIn M β, vStageIn_mem hβM, rfl, hP⟩⟩
      have hSurj : HasSurjectionIn M α F := by
        refine ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun β hβ => ?_⟩, fun P hP => ?_⟩
        · have hPF : TransitiveModel.powersetIn M (vStageIn M β) ∈ F :=
            ZFSet.mem_range.mpr ⟨⟨β, hβ⟩, rfl⟩
          refine ⟨TransitiveModel.powersetIn M (vStageIn M β),
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hPF⟩,
              β, hβ, _, hPF, rfl, rfl⟩, fun P' hP' => ?_⟩
          obtain ⟨_, β', _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hP'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rfl
        · obtain ⟨⟨β, hβ⟩, rfl⟩ := ZFSet.mem_range.mp hP
          exact ⟨β, hβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hP⟩,
            β, hβ, _, hP, rfl, rfl⟩⟩
      exact ⟨α, hακ, hasInjectionIn_of_hasSurjectionIn hFM hαM hSurj⟩
    have hFmemLt : ∀ P ∈ F, ∃ γ ∈ κ, HasInjectionIn M P γ := by
      intro P hPF
      obtain ⟨⟨β, hβα⟩, rfl⟩ := ZFSet.mem_range.mp hPF
      have hβκ : β ∈ κ := hκReg.1.1.isTransitive.mem_trans hβα hακ
      have hβM := TransitiveModel.trans hκM hβκ
      obtain ⟨μ, hμκ, hVβμ⟩ := ih β hβα hβκ
      have hμM := TransitiveModel.trans hκM hμκ
      have hInjPμ := hasInjectionIn_powersetIn_of_hasInjectionIn (vStageIn_mem hβM) hμM hVβμ
      obtain ⟨γ, hγκ, hPμγ⟩ := exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn hSC hμκ
      exact ⟨γ, hγκ, hasInjectionIn_trans (TransitiveModel.powersetIn_mem (vStageIn_mem hβM))
        (TransitiveModel.powersetIn_mem hμM) (TransitiveModel.trans hκM hγκ) hInjPμ hPμγ⟩
    obtain ⟨γ, hγκ, hUγ⟩ := hasInjectionIn_sUnion_lt_of_regular hκM hκReg hWκ hFM hFLt hFmemLt
    exact ⟨γ, hγκ, hasInjectionIn_trans (vStageIn_mem hαM) (TransitiveModel.sUnion_mem hFM)
      (TransitiveModel.trans hκM hγκ) (hasInjectionIn_of_subset (vStageIn_mem hαM) hVSub) hUγ⟩

/-- Every supercompact cardinal `κ` in `M` satisfies `|V_κ^M|^M = κ` (specifically
`HasInjectionIn M (vStageIn M κ) κ`). -/
theorem hasInjectionIn_vStageIn_kappa_of_isSupercompactIn {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) :
    HasInjectionIn M (vStageIn M κ) κ := by
  have ⟨hκM, hWκ, hκReg, _⟩ := hSC
  have hVDef : Definable2 M (fun α V => V = vStageIn M α) :=
    wfRec_definable (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep
  obtain ⟨F, hFM, hFFn, hFDom, hFApp⟩ := mkFuncIn_mem (M := M) hκM
    (fun α hα => vStageIn_mem (TransitiveModel.trans hκM hα)) hVDef
  have hSub : vStageIn M κ ⊆ ZFSet.sUnion (ran F) := by
    intro y hy
    obtain ⟨hyM, hyrk⟩ := (mem_vStageIn_iff hκM hκReg.1.1).mp hy
    let α := insert y.rank.toZFSet y.rank.toZFSet
    have hκLim : IsLimitOrdinal κ := isLimitOrdinal_of_isCardinalIn hκM hκReg.1 hκReg.2.1
    have hyrκ : y.rank.toZFSet ∈ κ := by
      rw [← hκReg.1.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
      exact ⟨y.rank, hyrk, rfl⟩
    have hακ : α ∈ κ := hκLim.2.2 _ hyrκ
    have hαM := TransitiveModel.trans hκM hακ
    have hαrk : y.rank < α.rank := by
      have : y.rank.toZFSet ∈ α := ZFSet.mem_insert _ _
      have h := ZFSet.rank_lt_of_mem this
      rwa [Ordinal.rank_toZFSet] at h
    have hyVα : y ∈ vStageIn M α := (mem_vStageIn_iff hαM (hκReg.1.1.mem hακ)).mpr ⟨hyM, hαrk⟩
    refine ZFSet.mem_sUnion.mpr ⟨vStageIn M α, mem_ran.mpr ⟨α, ?_⟩, hyVα⟩
    rw [← hFApp α hακ]
    exact pair_apply_mem hFFn (hFDom.symm ▸ hακ)
  have hInjU : HasInjectionIn M (ZFSet.sUnion (ran F)) κ :=
    hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hκReg.2.1 hκM (hasInjectionIn_refl hκM)
      hFM hFFn hFDom fun α hα => by
        rw [hFApp α hα]
        obtain ⟨γ, hγκ, hVαγ⟩ := exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
        exact hasInjectionIn_trans (vStageIn_mem (TransitiveModel.trans hκM hα))
          (TransitiveModel.trans hκM hγκ) hκM hVαγ
          (hasInjectionIn_of_subset (TransitiveModel.trans hκM hγκ)
            (hκReg.1.1.isTransitive _ hγκ))
  exact hasInjectionIn_trans (vStageIn_mem hκM) (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
    (hasInjectionIn_of_subset (vStageIn_mem hκM) hSub) hInjU

/-- **Strong Inaccessibility of Supercompact Cardinals**: every supercompact cardinal `κ` in `M`
is strongly inaccessible (`∀ μ ∈ κ, |𝒫^M(μ)| < κ`, `∀ μ α ∈ κ, |μ^α|^M < κ`, `|V_κ^M| ≤ κ`,
and `∀ θ ∈ κ, |θ^{ℵ₀}|^M < κ`). -/
theorem isStronglyInaccessibleIn_of_isSupercompactIn {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) :
    IsRegularCardinalIn M κ ∧
    (∀ μ ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.powersetIn M μ) γ) ∧
    (∀ μ ∈ κ, HasInjectionIn M (TransitiveModel.powersetIn M μ) κ) ∧
    (∀ μ ∈ κ, ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.funsIn M α μ) γ) ∧
    (∀ μ ∈ κ, ∀ α ∈ κ, HasInjectionIn M (TransitiveModel.funsIn M α μ) κ) ∧
    HasInjectionIn M (vStageIn M κ) κ ∧
    (∀ θ ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} θ) γ) := by
  refine ⟨hSC.2.2.1,
    fun μ hμ => exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn hSC hμ,
    fun μ hμ => hasInjectionIn_powersetIn_of_isSupercompactIn hSC hμ,
    fun μ hμ α hα => exists_lt_hasInjectionIn_funsIn_of_isSupercompactIn hSC hα hμ,
    fun μ hμ α hα => ?_,
    hasInjectionIn_vStageIn_kappa_of_isSupercompactIn hSC,
    fun θ hθ => exists_lt_hasInjectionIn_funsIn_of_isSupercompactIn hSC hSC.2.1 hθ⟩
  obtain ⟨γ, hγκ, hinj⟩ := exists_lt_hasInjectionIn_funsIn_of_isSupercompactIn hSC hα hμ
  exact hasInjectionIn_trans
    (TransitiveModel.funsIn_mem (TransitiveModel.trans hSC.1 hα) (TransitiveModel.trans hSC.1 hμ))
    (TransitiveModel.trans hSC.1 hγκ) hSC.1 hinj
    (hasInjectionIn_of_subset (TransitiveModel.trans hSC.1 hγκ) (hSC.2.2.1.1.1.isTransitive _ hγκ))

end Supercompactness

/-! ## Section 3: First-Order Sentence `existsSupercompactSentence` -/

section SupercompactSentence

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- First-order formula expressing `IsRegularCardinalIn M v_κ` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isRegularCardinalF (w κ : ℕ) : ZFFormula :=
  .and (isOrdinal κ)
    (.and (ball κ (.not (hasInjectionF (κ + 1) 0)))
      (.and (subset w κ)
        (ball κ (all ((isFunc 1 (κ + 2) 0).imp
          (bex (κ + 2) (ball 2 (bex 1 (pairMemF 1 0 3)))))))))

theorem realize_isRegularCardinalF {w κ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega.{u}) (hκM : ρ κ ∈ M) :
    Realize M (isRegularCardinalF w κ) ρ ↔ IsRegularCardinalIn M (ρ κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isRegularCardinalF, realize_and, realize_and, realize_and,
    realize_isOrdinal hT hκM, realize_ball_of_transitive hT hκM,
    realize_subset hT hwM, realize_ball_of_transitive hT hκM, hw]
  unfold IsRegularCardinalIn IsCardinalIn
  rw [and_assoc]
  refine and_congr Iff.rfl (and_congr ?_ (and_congr Iff.rfl ?_))
  · refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_not, realize_hasInjectionF hT (by simpa only [envCons_succ] using hκM) (hT hκM hα)]
    simp only [envCons_zero, envCons_succ]
  · refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_all]
    refine forall_congr' fun f => imp_congr_right fun hfM => ?_
    rw [realize_imp, realize_isFunc hT (by simpa using hT hκM hα) (by simpa using hκM) hfM]
    simp only [envCons_zero, envCons_succ]
    refine imp_congr_right fun hfFunc => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hκM)]
    refine exists_congr fun β => and_congr_right fun hβ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hκM hα)]
    refine forall_congr' fun ξ => imp_congr_right fun hξ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hκM hβ)]
    have hfn := isFunction_of_isFunc hfFunc
    have hdom := dom_eq_of_isFunc hfFunc
    constructor
    · rintro ⟨y, hyβ, hpair⟩
      rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hfM)] at hpair
      simp only [envCons_zero, envCons_succ] at hpair
      rwa [apply_eq_of_mem hfn hpair]
    · intro happ
      refine ⟨apply f ξ, happ, ?_⟩
      rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hfM)]
      exact pair_apply_mem hfn (hdom.symm ▸ hξ)

/-- First-order formula expressing `v_P = pKappaLambdaIn M v_κ v_lam`. -/
def ZFFormula.isPKappaLambdaF (κ lam P : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (P + 1)).iff
    (.and (subset 0 (lam + 1)) (bex (κ + 1) (hasInjectionF 1 0))))

theorem realize_isPKappaLambdaF {κ lam P : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hκM : ρ κ ∈ M) (hlamM : ρ lam ∈ M) (hPM : ρ P ∈ M) :
    Realize M (isPKappaLambdaF κ lam P) ρ ↔ ρ P = pKappaLambdaIn M (ρ κ) (ρ lam) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isPKappaLambdaF, realize_all]
  constructor
  · intro hall
    ext x; rw [mem_pKappaLambdaIn hlamM]
    constructor
    · intro hxP
      have hxM := hT hPM hxP
      have h := hall x hxM
      rw [realize_iff, realize_mem, realize_and, realize_subset hT hxM,
        realize_bex_of_transitive hT (by simpa only [envCons_succ] using hκM)] at h
      obtain ⟨hsub, γ, hγκ, hinj⟩ := h.mp hxP
      rw [realize_hasInjectionF hT (by simpa using hxM) (hT hκM hγκ)] at hinj
      exact ⟨hxM, hsub, γ, hγκ, hinj⟩
    · rintro ⟨hxM, hsub, γ, hγκ, hinj⟩
      have h := hall x hxM
      rw [realize_iff, realize_mem, realize_and, realize_subset hT hxM,
        realize_bex_of_transitive hT (by simpa only [envCons_succ] using hκM)] at h
      refine h.mpr ⟨hsub, γ, hγκ, ?_⟩
      rw [realize_hasInjectionF hT (by simpa using hxM) (hT hκM hγκ)]
      exact hinj
  · intro heq x hxM
    rw [realize_iff, realize_mem, realize_and, realize_subset hT hxM,
      realize_bex_of_transitive hT (by simpa only [envCons_succ] using hκM)]
    simp only [envCons_zero, envCons_succ, heq, mem_pKappaLambdaIn hlamM, hxM, true_and]
    refine and_congr Iff.rfl (exists_congr fun γ => and_congr_right fun hγκ => ?_)
    rw [realize_hasInjectionF hT (by simpa using hxM) (hT hκM hγκ)]
    rfl

/-- First-order formula expressing `IsNormalFineKappaCompleteUltrafilterIn M v_κ v_lam v_U`
given `ρ P = pKappaLambdaIn M (ρ κ) (ρ lam)` and `ρ Q = powersetIn M (ρ P)`. -/
def ZFFormula.isNormalFineKappaCompleteUltrafilterF (κ lam P Q U : ℕ) : ZFFormula :=
  -- 1. `U ⊆ Q`
  .and (subset U Q)
  -- 2. `∀ e ∈ U, ¬ isEmpty e`
  (.and (ball U (.not (isEmpty 0)))
  -- 3. `P ∈ U`
  (.and (.mem P U)
  -- 4. Upward closed in `Q`
  (.and (ball U (ball (Q + 1) ((subset 1 0).imp (.mem 0 (U + 2)))))
  -- 5. Closed under binary `∩`
  (.and (ball U (ball (U + 1)
    (bex (U + 2) (ball (P + 3) ((ZFFormula.mem 0 1).iff (.and (.mem 0 3) (.mem 0 2)))))))
  -- 6. Ultrafilter in `Q`
  (.and (ball Q (.or (.mem 0 (U + 1))
    (bex (U + 1) (ball (P + 2) ((ZFFormula.mem 0 1).iff (.not (.mem 0 2)))))))
  -- 7. Fine
  (.and (ball lam (bex (U + 1) (ball (P + 2) ((ZFFormula.mem 0 1).iff (.mem 2 0)))))
  -- 8. `κ`-complete
  (.and (ball κ (all ((isFunc 1 (U + 2) 0).imp
    (bex (U + 2) (ball (P + 3) ((ZFFormula.mem 0 1).iff
      (ball 3 (bex (U + 5) (.and (pairMemF 1 0 4) (.mem 2 0))))))))))
  -- 9. Normal
  (ball U (all ((isFunc 1 (lam + 2) 0).imp
    ((ball 1 (bex (lam + 3) (.and (pairMemF 1 0 2) (.mem 0 1)))).imp
      (bex (lam + 2) (bex (U + 3)
        (ball (P + 4) ((ZFFormula.mem 0 1).iff
          (.and (.mem 0 4) (pairMemF 0 2 3)))))))))))))))))

private theorem realize_isNormalFineKappaCompleteUltrafilterF_mp
    {κ lam P Q U : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hκM : ρ κ ∈ M) (hlamM : ρ lam ∈ M) (hUM : ρ U ∈ M)
    (hP : ρ P = pKappaLambdaIn M (ρ κ) (ρ lam))
    (hQ : ρ Q = TransitiveModel.powersetIn M (ρ P))
    (h : Realize M (isNormalFineKappaCompleteUltrafilterF κ lam P Q U) ρ) :
    IsNormalFineKappaCompleteUltrafilterIn M (ρ κ) (ρ lam) (ρ U) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ P ∈ M := hP ▸ pKappaLambdaIn_mem hκM hlamM
  have hQM : ρ Q ∈ M := hQ ▸ TransitiveModel.powersetIn_mem hPM
  unfold isNormalFineKappaCompleteUltrafilterF at h
  simp only [realize_and] at h
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  rw [realize_subset hT hUM, hQ, hP] at h1
  rw [realize_ball_of_transitive hT hUM] at h2
  have hEmpty : (∅ : ZFSet.{u}) ∉ ρ U := fun h0 => by
    have := h2 ∅ h0
    rw [realize_not, realize_isEmpty hT (hT hUM h0)] at this
    exact this rfl
  rw [realize_mem, hP] at h3
  rw [realize_ball_of_transitive hT hUM] at h4
  have hUp : ∀ A ∈ ρ U, ∀ B ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M (ρ κ) (ρ lam)),
      A ⊆ B → B ∈ ρ U := fun A hA B hB hAB => by
    have h4A := h4 A hA
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hQM)] at h4A
    have h4B := h4A B (by simpa only [envCons_succ, hQ, hP] using hB)
    rw [realize_imp, realize_subset hT (by simpa using hT hUM hA), realize_mem] at h4B
    exact h4B hAB
  rw [realize_ball_of_transitive hT hUM] at h5
  have hInter : ∀ A ∈ ρ U, ∀ B ∈ ρ U, A ∩ B ∈ ρ U := fun A hA B hB => by
    have h5A := h5 A hA
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h5A
    have h5B := h5A B hB
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h5B
    obtain ⟨C, hCU, hC⟩ := h5B
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
    have hCEq : C = A ∩ B := by
      have hCsub :=
        ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
      have hAsub :=
        ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hA)).2
      ext x; rw [ZFSet.mem_inter]
      constructor
      · intro hxC
        have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_mem] at hx
        exact hx.mp hxC
      · rintro ⟨hxA, hxB⟩
        have hx := hC x (by simpa only [envCons_succ, hP] using hAsub hxA)
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_mem] at hx
        exact hx.mpr ⟨hxA, hxB⟩
    exact hCEq ▸ hCU
  rw [realize_ball_of_transitive hT hQM] at h6
  have hUltra : ∀ A ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M (ρ κ) (ρ lam)),
      A ∈ ρ U ∨ pKappaLambdaIn M (ρ κ) (ρ lam) \ A ∈ ρ U := fun A hA => by
    have h6A := h6 A (by simpa only [hQ, hP] using hA)
    rw [realize_or, realize_mem, realize_bex_of_transitive hT (by simpa using hUM)] at h6A
    rcases h6A with hAU | ⟨C, hCU, hC⟩
    · exact Or.inl hAU
    · right
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
      have hCEq : C = pKappaLambdaIn M (ρ κ) (ρ lam) \ A := by
        have hCsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
        ext x; rw [ZFSet.mem_sdiff]
        constructor
        · intro hxC
          have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
          rw [realize_iff, realize_mem, realize_not, realize_mem] at hx
          exact ⟨hCsub hxC, hx.mp hxC⟩
        · rintro ⟨hxP, hxnot⟩
          have hx := hC x (by simpa only [envCons_succ, hP] using hxP)
          rw [realize_iff, realize_mem, realize_not, realize_mem] at hx
          exact hx.mpr hxnot
      exact hCEq ▸ hCU
  rw [realize_ball_of_transitive hT hlamM] at h7
  have hFine : ∀ α ∈ ρ lam, ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M (ρ κ) (ρ lam)) ∈ ρ U :=
    fun α hα => by
      have h7α := h7 α hα
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h7α
      obtain ⟨C, hCU, hC⟩ := h7α
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
      have hCEq : C = ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M (ρ κ) (ρ lam)) := by
        have hCsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
        ext x; rw [ZFSet.mem_sep]
        constructor
        · intro hxC
          have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
          rw [realize_iff, realize_mem, realize_mem] at hx
          exact ⟨hCsub hxC, hx.mp hxC⟩
        · rintro ⟨hxP, hαx⟩
          have hx := hC x (by simpa only [envCons_succ, hP] using hxP)
          rw [realize_iff, realize_mem, realize_mem] at hx
          exact hx.mpr hαx
      exact hCEq ▸ hCU
  rw [realize_ball_of_transitive hT hκM] at h8
  have hKC : ∀ γ ∈ ρ κ, ∀ g ∈ M, ZFSet.IsFunc γ (ρ U) g →
      ZFSet.sep (fun x => ∀ ξ ∈ γ, x ∈ apply g ξ) (pKappaLambdaIn M (ρ κ) (ρ lam)) ∈ ρ U :=
    fun γ hγκ g hgM hgFunc => by
      have h8γ := h8 γ hγκ
      rw [realize_all] at h8γ
      have h8g := h8γ g hgM
      rw [realize_imp,
        realize_isFunc hT (by simpa using hT hκM hγκ) (by simpa using hUM) hgM] at h8g
      have h8C := h8g hgFunc
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h8C
      obtain ⟨C, hCU, hC⟩ := h8C
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
      have hfn := isFunction_of_isFunc hgFunc
      have hdom := dom_eq_of_isFunc hgFunc
      have hCEq : C = ZFSet.sep (fun x => ∀ ξ ∈ γ, x ∈ apply g ξ)
          (pKappaLambdaIn M (ρ κ) (ρ lam)) := by
        have hCsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
        ext x; rw [ZFSet.mem_sep]
        constructor
        · intro hxC
          have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
          rw [realize_iff, realize_mem,
            realize_ball_of_transitive hT (by simpa using hT hκM hγκ)] at hx
          refine ⟨hCsub hxC, fun ξ hξ => ?_⟩
          have hξ' := hx.mp hxC ξ hξ
          rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at hξ'
          obtain ⟨A, _, hpair⟩ := hξ'
          rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem] at hpair
          exact (apply_eq_of_mem hfn hpair.1).symm ▸ hpair.2
        · rintro ⟨hxP, hall⟩
          have hx := hC x (by simpa only [envCons_succ, hP] using hxP)
          rw [realize_iff, realize_mem,
            realize_ball_of_transitive hT (by simpa using hT hκM hγκ)] at hx
          refine hx.mpr fun ξ hξ => ?_
          rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
          refine ⟨apply g ξ, apply_mem_codomain hgFunc hξ, ?_⟩
          rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem]
          exact ⟨pair_apply_mem hfn (hdom.symm ▸ hξ), hall ξ hξ⟩
      exact hCEq ▸ hCU
  rw [realize_ball_of_transitive hT hUM] at h9
  have hNorm : ∀ A ∈ ρ U, ∀ g ∈ M, ZFSet.IsFunc A (ρ lam) g →
      (∀ x ∈ A, apply g x ∈ x) → ∃ α ∈ ρ lam, ZFSet.sep (fun x => apply g x = α) A ∈ ρ U :=
    fun A hAU g hgM hgFunc hreg => by
      have hAM := hT hUM hAU
      have h9A := h9 A hAU
      rw [realize_all] at h9A
      have h9g := h9A g hgM
      rw [realize_imp, realize_isFunc hT (by simpa using hAM) (by simpa using hlamM) hgM,
        realize_imp] at h9g
      have hfn := isFunction_of_isFunc hgFunc
      have hdom := dom_eq_of_isFunc hgFunc
      have hRegR : Realize M (ball 1 (bex (lam + 3) (.and (pairMemF 1 0 2) (.mem 0 1))))
          (envCons g (envCons A ρ)) := by
        rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hAM)]
        intro x hxA
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hlamM)]
        refine ⟨apply g x, apply_mem_codomain hgFunc hxA, ?_⟩
        rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem]
        exact ⟨pair_apply_mem hfn (hdom.symm ▸ hxA), hreg x hxA⟩
      have h9res := h9g hgFunc hRegR
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hlamM)] at h9res
      obtain ⟨α, hα, h9C⟩ := h9res
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h9C
      obtain ⟨C, hCU, hC⟩ := h9C
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
      have hCEq : C = ZFSet.sep (fun x => apply g x = α) A := by
        have hCsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
        have hAsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hAU)).2
        ext x; rw [ZFSet.mem_sep]
        constructor
        · intro hxC
          have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
          rw [realize_iff, realize_mem, realize_and, realize_mem,
            realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hgM)] at hx
          obtain ⟨hxA, hpair⟩ := hx.mp hxC
          exact ⟨hxA, apply_eq_of_mem hfn hpair⟩
        · rintro ⟨hxA, happ⟩
          have hx := hC x (by simpa only [envCons_succ, hP] using hAsub hxA)
          rw [realize_iff, realize_mem, realize_and, realize_mem,
            realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hgM)] at hx
          exact hx.mpr ⟨hxA, happ ▸ pair_apply_mem hfn (hdom.symm ▸ hxA)⟩
      exact ⟨α, hα, hCEq ▸ hCU⟩
  exact ⟨hUM, h1, hEmpty, h3, hUp, hInter, hUltra, hFine, hKC, hNorm⟩

private theorem realize_isNormalFineKappaCompleteUltrafilterF_mpr
    {κ lam P Q U : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hκM : ρ κ ∈ M) (hlamM : ρ lam ∈ M) (hUM : ρ U ∈ M)
    (hP : ρ P = pKappaLambdaIn M (ρ κ) (ρ lam))
    (hQ : ρ Q = TransitiveModel.powersetIn M (ρ P))
    (hU : IsNormalFineKappaCompleteUltrafilterIn M (ρ κ) (ρ lam) (ρ U)) :
    Realize M (isNormalFineKappaCompleteUltrafilterF κ lam P Q U) ρ := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ P ∈ M := hP ▸ pKappaLambdaIn_mem hκM hlamM
  have hQM : ρ Q ∈ M := hQ ▸ TransitiveModel.powersetIn_mem hPM
  unfold isNormalFineKappaCompleteUltrafilterF
  simp only [realize_and]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [realize_subset hT hUM, hQ, hP]; exact hU.subset_powerset
  · rw [realize_ball_of_transitive hT hUM]
    intro e heU; rw [realize_not, realize_isEmpty hT (hT hUM heU)]
    rintro rfl; exact hU.empty_notMem heU
  · rw [realize_mem, hP]; exact hU.top_mem
  · rw [realize_ball_of_transitive hT hUM]
    intro A hAU
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hQM)]
    intro B hBQ
    rw [realize_imp, realize_subset hT (by simpa using hT hUM hAU), realize_mem]
    exact hU.upward A hAU B (by simpa only [envCons_succ, hQ, hP] using hBQ)
  · rw [realize_ball_of_transitive hT hUM]
    intro A hAU
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    intro B hBU
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    refine ⟨A ∩ B, hU.inter_mem A hAU B hBU, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro x _
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_mem]
    exact ZFSet.mem_inter
  · rw [realize_ball_of_transitive hT hQM]
    intro A hAQ
    rw [realize_or, realize_mem, realize_bex_of_transitive hT (by simpa using hUM)]
    rcases hU.ultra A (by simpa only [hQ, hP] using hAQ) with hAU | hCU
    · exact Or.inl hAU
    · right
      refine ⟨pKappaLambdaIn M (ρ κ) (ρ lam) \ A, hCU, ?_⟩
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
      intro x hxP
      rw [realize_iff, realize_mem, realize_not, realize_mem]
      simp only [envCons_zero, envCons_succ, ZFSet.mem_sdiff]
      have hxP' : x ∈ pKappaLambdaIn M (ρ κ) (ρ lam) := by simpa only [envCons_succ, hP] using hxP
      simp only [hxP', true_and]
  · rw [realize_ball_of_transitive hT hlamM]
    intro α hα
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    refine ⟨ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M (ρ κ) (ρ lam)), hU.fine α hα, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro x hxP
    rw [realize_iff, realize_mem, realize_mem]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    have hxP' : x ∈ pKappaLambdaIn M (ρ κ) (ρ lam) := by simpa only [envCons_succ, hP] using hxP
    simp only [hxP', true_and]
  · rw [realize_ball_of_transitive hT hκM]
    intro γ hγκ
    rw [realize_all]
    intro g hgM
    rw [realize_imp, realize_isFunc hT (by simpa using hT hκM hγκ) (by simpa using hUM) hgM]
    intro hgFunc
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    refine ⟨ZFSet.sep (fun x => ∀ ξ ∈ γ, x ∈ apply g ξ) (pKappaLambdaIn M (ρ κ) (ρ lam)),
      hU.kappa_complete γ hγκ g hgM hgFunc, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro x hxP
    rw [realize_iff, realize_mem,
      realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hκM hγκ)]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    have hxP' : x ∈ pKappaLambdaIn M (ρ κ) (ρ lam) := by simpa only [envCons_succ, hP] using hxP
    simp only [hxP', true_and]
    have hfn := isFunction_of_isFunc hgFunc
    have hdom := dom_eq_of_isFunc hgFunc
    refine forall_congr' fun ξ => imp_congr_right fun hξ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    constructor
    · intro hxA
      refine ⟨apply g ξ, apply_mem_codomain hgFunc hξ, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem]
      exact ⟨pair_apply_mem hfn (hdom.symm ▸ hξ), hxA⟩
    · rintro ⟨A, _, hpair⟩
      rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem] at hpair
      exact (apply_eq_of_mem hfn hpair.1).symm ▸ hpair.2
  · rw [realize_ball_of_transitive hT hUM]
    intro A hAU
    rw [realize_all]
    intro g hgM
    rw [realize_imp, realize_isFunc hT (by simpa using hT hUM hAU) (by simpa using hlamM) hgM,
      realize_imp]
    intro hgFunc hRegR
    have hfn := isFunction_of_isFunc hgFunc
    have hdom := dom_eq_of_isFunc hgFunc
    have hreg : ∀ x ∈ A, apply g x ∈ x := fun x hxA => by
      rw [realize_ball_of_transitive hT (by simpa using hT hUM hAU)] at hRegR
      have hx := hRegR x hxA
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hlamM)] at hx
      obtain ⟨α, _, hpair⟩ := hx
      rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem] at hpair
      exact (apply_eq_of_mem hfn hpair.1).symm ▸ hpair.2
    obtain ⟨α, hα, hCU⟩ := hU.normal A hAU g hgM hgFunc hreg
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hlamM)]
    refine ⟨α, hα, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    refine ⟨ZFSet.sep (fun x => apply g x = α) A, hCU, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro x _
    rw [realize_iff, realize_mem, realize_and, realize_mem,
      realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hgM)]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    refine and_congr_right fun hxA => ?_
    exact ⟨fun happ => happ ▸ pair_apply_mem hfn (hdom.symm ▸ hxA),
      fun hpair => apply_eq_of_mem hfn hpair⟩

theorem realize_isNormalFineKappaCompleteUltrafilterF
    {κ lam P Q U : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hκM : ρ κ ∈ M) (hlamM : ρ lam ∈ M) (hUM : ρ U ∈ M)
    (hP : ρ P = pKappaLambdaIn M (ρ κ) (ρ lam))
    (hQ : ρ Q = TransitiveModel.powersetIn M (ρ P)) :
    Realize M (isNormalFineKappaCompleteUltrafilterF κ lam P Q U) ρ ↔
      IsNormalFineKappaCompleteUltrafilterIn M (ρ κ) (ρ lam) (ρ U) :=
  ⟨realize_isNormalFineKappaCompleteUltrafilterF_mp hκM hlamM hUM hP hQ,
   realize_isNormalFineKappaCompleteUltrafilterF_mpr hκM hlamM hUM hP hQ⟩

/-- First-order formula expressing `IsSupercompactIn M v_κ` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isSupercompactF (w κ : ℕ) : ZFFormula :=
  .and (.mem w κ)
    (.and (isRegularCardinalF w κ)
      (all ((ZFFormula.and (isOrdinal 0) (subset (κ + 1) 0)).imp
        (.ex (.and (isPKappaLambdaF (κ + 2) 1 0)
          (.ex (.and (isPowersetF 1 0)
            (.ex (isNormalFineKappaCompleteUltrafilterF (κ + 4) 3 2 1 0)))))))))

theorem realize_isSupercompactF {w κ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega.{u}) (hκM : ρ κ ∈ M) :
    Realize M (isSupercompactF w κ) ρ ↔ IsSupercompactIn M (ρ κ) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isSupercompactF, realize_and, realize_and, realize_mem, hw,
    realize_isRegularCardinalF hw hκM, realize_all]
  unfold IsSupercompactIn
  rw [and_iff_right hκM]
  refine and_congr Iff.rfl (and_congr Iff.rfl
    (forall_congr' fun lam => imp_congr_right fun hlamM => ?_))
  rw [realize_imp, realize_and, realize_isOrdinal hT hlamM,
    realize_subset hT (by simpa only [envCons_succ] using hκM)]
  simp only [envCons_zero, envCons_succ, and_imp]
  refine imp_congr_right fun _ => imp_congr_right fun _ => ?_
  rw [realize_ex]
  constructor
  · rintro ⟨P, hPM, hP, Q, hQM, hQ, U, hUM, hU⟩
    rw [realize_isPKappaLambdaF (by simpa using hκM) (by simpa using hlamM) hPM] at hP
    rw [realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hPM) hQM] at hQ
    simp only [envCons_zero, envCons_succ] at hP hQ
    rw [realize_isNormalFineKappaCompleteUltrafilterF (by simpa using hκM) (by simpa using hlamM)
      hUM (by simpa using hP) (by simpa using hQ)] at hU
    exact ⟨U, hUM, hU⟩
  · rintro ⟨U, hUM, hU⟩
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    have hQM := TransitiveModel.powersetIn_mem (M := M) hPM
    refine ⟨pKappaLambdaIn M (ρ κ) lam, hPM,
      (realize_isPKappaLambdaF (by simpa using hκM) (by simpa using hlamM) hPM).mpr rfl,
      TransitiveModel.powersetIn M (pKappaLambdaIn M (ρ κ) lam), hQM,
      (realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hPM) hQM).mpr rfl,
      U, hUM, ?_⟩
    exact (realize_isNormalFineKappaCompleteUltrafilterF (by simpa using hκM) (by simpa using hlamM)
      hUM rfl rfl).mpr hU

/-- Closed first-order sentence expressing "there exists a supercompact cardinal". -/
def existsSupercompactSentence : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (isSupercompactF 1 0)))

theorem isSentence_existsSupercompactSentence : existsSupercompactSentence.IsSentence := rfl

theorem satisfies_existsSupercompactSentence :
    Satisfies M existsSupercompactSentence ↔ ∃ κ ∈ M, IsSupercompactIn M κ := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  unfold Satisfies existsSupercompactSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hΩ, κ, hκM, hSC⟩
    rw [realize_isOmega_iff hT hwM] at hΩ
    simp only [envCons_zero] at hΩ
    rw [realize_isSupercompactF (by simpa only [envCons_succ, envCons_zero] using hΩ) hκM] at hSC
    exact ⟨κ, hκM, hSC⟩
  · rintro ⟨κ, hκM, hSC⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, κ, hκM, ?_⟩
    exact (realize_isSupercompactF rfl hκM).mpr hSC

end SupercompactSentence

/-! ## Section 4: Internal Ultrapower, Peeling Collapse, Łoś's Theorem, and Mostowski Collapse -/

section InternalUltrapower

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Constant function on domain `P` taking value `c`. -/
def mkConstFunc (P c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ P, p = ZFSet.pair x c) (ZFSet.prod P {c})

theorem pair_mem_mkConstFunc {P c x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ mkConstFunc P c ↔ x ∈ P ∧ y = c := by
  unfold mkConstFunc
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  constructor
  · rintro ⟨⟨hx, rfl⟩, _⟩; exact ⟨hx, rfl⟩
  · rintro ⟨hx, rfl⟩; exact ⟨⟨hx, rfl⟩, x, hx, rfl⟩

theorem mkConstFunc_mem {P c : ZFSet.{u}} (hPM : P ∈ M) (hcM : c ∈ M) :
    mkConstFunc P c ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ρ 0 = ZFSet.pair x (ρ 2)) :=
    PureDelta0.bex 1 (PureDelta0.isPair 0 3 1)
  have hD1 := hRaw.toDefinable1 (M := M) [P, c] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (TransitiveModel.prod_mem hPM (TransitiveModel.singleton_mem hcM))

theorem isFunc_mkConstFunc {P c V : ZFSet.{u}} (hcV : c ∈ V) :
    ZFSet.IsFunc P V (mkConstFunc P c) := by
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.mem_singleton.mp hy) ▸ hcV⟩
  · exact ⟨c, pair_mem_mkConstFunc.mpr ⟨hx, rfl⟩, fun y hy => (pair_mem_mkConstFunc.mp hy).2⟩

theorem isFunction_mkConstFunc (P c : ZFSet.{u}) : IsFunction (mkConstFunc P c) :=
  isFunction_of_isFunc (isFunc_mkConstFunc (ZFSet.mem_singleton.mpr rfl))

theorem dom_mkConstFunc (P c : ZFSet.{u}) : dom (mkConstFunc P c) = P :=
  dom_eq_of_isFunc (isFunc_mkConstFunc (ZFSet.mem_singleton.mpr rfl))

theorem apply_mkConstFunc {P c x : ZFSet.{u}} (hx : x ∈ P) :
    apply (mkConstFunc P c) x = c :=
  apply_eq_of_mem (isFunction_mkConstFunc P c) (pair_mem_mkConstFunc.mpr ⟨hx, rfl⟩)

/-- Functions `g ∈ M` with `IsFunction g` and `dom g = P_κ(λ)^M`. -/
abbrev UltFun (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam : ZFSet.{u}) : Type (u + 1) :=
  { g : ZFSet.{u} // g ∈ M ∧ IsFunction g ∧ dom g = pKappaLambdaIn M κ lam }

/-- Agreement set `{ x ∈ P_κ(λ)^M | apply g₁ x = apply g₂ x }`. -/
def ultEqSet (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam g₁ g₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => apply g₁ x = apply g₂ x) (pKappaLambdaIn M κ lam)

/-- Membership set `{ x ∈ P_κ(λ)^M | apply g₁ x ∈ apply g₂ x }`. -/
def ultMemSet (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam g₁ g₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => apply g₁ x ∈ apply g₂ x) (pKappaLambdaIn M κ lam)

theorem ultEqSet_mem {κ lam g₁ g₂ : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hg₁ : g₁ ∈ M) (hg₁Fn : IsFunction g₁) (hg₁Dom : dom g₁ = pKappaLambdaIn M κ lam)
    (hg₂ : g₂ ∈ M) (hg₂Fn : IsFunction g₂) (hg₂Dom : dom g₂ = pKappaLambdaIn M κ lam) :
    ultEqSet M κ lam g₁ g₂ ∈ M := by
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ y ∈ ran (ρ 1), ZFSet.pair (ρ 0) y ∈ ρ 1 ∧ ZFSet.pair (ρ 0) y ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.pair_mem 1 0 3))
  have hD1 := hRaw.toDefinable1 (M := M) [g₁, g₂] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have heq : ultEqSet M κ lam g₁ g₂ = ZFSet.sep (fun x =>
      ∃ y ∈ ran g₁, ZFSet.pair x y ∈ g₁ ∧ ZFSet.pair x y ∈ g₂) (pKappaLambdaIn M κ lam) := by
    ext x; rw [ultEqSet, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hx => ?_
    constructor
    · intro happ
      have h1 := pair_apply_mem hg₁Fn (hg₁Dom.symm ▸ hx)
      have h2 := happ ▸ pair_apply_mem hg₂Fn (hg₂Dom.symm ▸ hx)
      exact ⟨apply g₁ x, mem_ran.mpr ⟨x, h1⟩, h1, h2⟩
    · rintro ⟨y, _, h1, h2⟩
      exact (apply_eq_of_mem hg₁Fn h1).trans (apply_eq_of_mem hg₂Fn h2).symm
  rw [heq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    hPM

theorem ultMemSet_mem {κ lam g₁ g₂ : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hg₁ : g₁ ∈ M) (hg₁Fn : IsFunction g₁) (hg₁Dom : dom g₁ = pKappaLambdaIn M κ lam)
    (hg₂ : g₂ ∈ M) (hg₂Fn : IsFunction g₂) (hg₂Dom : dom g₂ = pKappaLambdaIn M κ lam) :
    ultMemSet M κ lam g₁ g₂ ∈ M := by
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ y₁ ∈ ran (ρ 1), ∃ y₂ ∈ ran (ρ 2),
        ZFSet.pair (ρ 0) y₁ ∈ ρ 1 ∧ ZFSet.pair (ρ 0) y₂ ∈ ρ 2 ∧ y₁ ∈ y₂) :=
    PureDelta0.bex_ran 1 (PureDelta0.bex_ran 3
      ((PureDelta0.pair_mem 2 1 3).and ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0))))
  have hD1 := hRaw.toDefinable1 (M := M) [g₁, g₂] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have heq : ultMemSet M κ lam g₁ g₂ = ZFSet.sep (fun x =>
      ∃ y₁ ∈ ran g₁, ∃ y₂ ∈ ran g₂,
        ZFSet.pair x y₁ ∈ g₁ ∧ ZFSet.pair x y₂ ∈ g₂ ∧ y₁ ∈ y₂) (pKappaLambdaIn M κ lam) := by
    ext x; rw [ultMemSet, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hx => ?_
    constructor
    · intro hmem
      have h1 := pair_apply_mem hg₁Fn (hg₁Dom.symm ▸ hx)
      have h2 := pair_apply_mem hg₂Fn (hg₂Dom.symm ▸ hx)
      exact ⟨apply g₁ x, mem_ran.mpr ⟨x, h1⟩, apply g₂ x, mem_ran.mpr ⟨x, h2⟩, h1, h2, hmem⟩
    · rintro ⟨y₁, _, y₂, _, h1, h2, h12⟩
      rw [apply_eq_of_mem hg₁Fn h1, apply_eq_of_mem hg₂Fn h2]
      exact h12
  rw [heq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    hPM

/-- Equivalence relation `g₁ =_U g₂` on `UltFun M κ lam`. -/
def ultSetoid (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) : Setoid (UltFun M κ lam) where
  r g₁ g₂ := ultEqSet M κ lam g₁.val g₂.val ∈ U
  iseqv :=
    { refl := fun g => by
        have heq : ultEqSet M κ lam g.val g.val = pKappaLambdaIn M κ lam := by
          ext x; simp only [ultEqSet, ZFSet.mem_sep, and_true]
        rw [heq]; exact hU.top_mem
      symm := fun {g₁ g₂} h => by
        have heq : ultEqSet M κ lam g₂.val g₁.val = ultEqSet M κ lam g₁.val g₂.val := by
          ext x; simp only [ultEqSet, ZFSet.mem_sep, eq_comm]
        exact heq ▸ h
      trans := fun {g₁ g₂ g₃} h₁₂ h₂₃ => by
        refine hU.mem_of_superset hκM hlamM (hU.inter_mem _ h₁₂ _ h₂₃)
          (ultEqSet_mem hκM hlamM g₁.property.1 g₁.property.2.1 g₁.property.2.2
            g₃.property.1 g₃.property.2.1 g₃.property.2.2) ZFSet.sep_subset fun x hx => ?_
        obtain ⟨hx1, hx2⟩ := ZFSet.mem_inter.mp hx
        obtain ⟨hxP, h1⟩ := ZFSet.mem_sep.mp hx1
        obtain ⟨_, h2⟩ := ZFSet.mem_sep.mp hx2
        exact ZFSet.mem_sep.mpr ⟨hxP, h1.trans h2⟩ }

/-- Quotient of `UltFun M κ lam` by `=_U`. -/
abbrev UltQuot (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) : Type (u + 1) :=
  Quotient (ultSetoid M hκM hlamM hU)

/-- The membership relation `∈_U` on `UltQuot`. -/
def ultMem {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    UltQuot M hκM hlamM hU → UltQuot M hκM hlamM hU → Prop :=
  Quotient.lift₂ (fun g₁ g₂ => ultMemSet M κ lam g₁.val g₂.val ∈ U) fun a₁ a₂ b₁ b₂ h₁ h₂ => by
    apply propext
    constructor
    · intro hmem
      refine hU.mem_of_superset hκM hlamM (hU.inter_mem _ (hU.inter_mem _ h₁ _ h₂) _ hmem)
        (ultMemSet_mem hκM hlamM b₁.property.1 b₁.property.2.1 b₁.property.2.2
          b₂.property.1 b₂.property.2.1 b₂.property.2.2) ZFSet.sep_subset fun x hx => ?_
      obtain ⟨h12, hm⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨h1x, h2x⟩ := ZFSet.mem_inter.mp h12
      refine ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hm).1, ?_⟩
      rw [← (ZFSet.mem_sep.mp h1x).2, ← (ZFSet.mem_sep.mp h2x).2]
      exact (ZFSet.mem_sep.mp hm).2
    · intro hmem
      refine hU.mem_of_superset hκM hlamM (hU.inter_mem _ (hU.inter_mem _ h₁ _ h₂) _ hmem)
        (ultMemSet_mem hκM hlamM a₁.property.1 a₁.property.2.1 a₁.property.2.2
          a₂.property.1 a₂.property.2.1 a₂.property.2.2) ZFSet.sep_subset fun x hx => ?_
      obtain ⟨h12, hm⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨h1x, h2x⟩ := ZFSet.mem_inter.mp h12
      refine ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hm).1, ?_⟩
      rw [(ZFSet.mem_sep.mp h1x).2, (ZFSet.mem_sep.mp h2x).2]
      exact (ZFSet.mem_sep.mp hm).2

/-- Constant element of `UltFun M κ lam`. -/
def constUltFun {κ lam : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    {c : ZFSet.{u}} (hcM : c ∈ M) : UltFun M κ lam :=
  ⟨mkConstFunc (pKappaLambdaIn M κ lam) c,
   mkConstFunc_mem (pKappaLambdaIn_mem hκM hlamM) hcM,
   isFunction_mkConstFunc _ _, dom_mkConstFunc _ _⟩

/-! ### Internal Peeling Collapse on `D = funsIn M P V` and Well-Foundedness -/

/-- `π` satisfies the Mostowski collapse equation on `D = funsIn M P V` with respect to `U`. -/
def IsUltCollapseApprox (P U D π : ZFSet.{u}) : Prop :=
  IsFunction π ∧ dom π = D ∧
  ∀ g ∈ D, ∀ w, w ∈ apply π g ↔
    ∃ h ∈ D, ZFSet.sep (fun x => apply h x ∈ apply g x) P ∈ U ∧ w = apply π h

/-- The internal relation `R = { (h, g) ∈ D × D | { x ∈ P | apply h x ∈ apply g x } ∈ U }`. -/
def ultRelOn (P U D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ h ∈ D, ∃ g ∈ D, p = ZFSet.pair h g ∧
    ZFSet.sep (fun x => apply h x ∈ apply g x) P ∈ U) (ZFSet.prod D D)

theorem pair_mem_ultRelOn {P U D h g : ZFSet.{u}} :
    ZFSet.pair h g ∈ ultRelOn P U D ↔
      h ∈ D ∧ g ∈ D ∧ ZFSet.sep (fun x => apply h x ∈ apply g x) P ∈ U := by
  unfold ultRelOn
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hh, hg⟩, h', _, g', _, hp, hU⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨hh, hg, hU⟩
  · rintro ⟨hh, hg, hU⟩
    exact ⟨⟨hh, hg⟩, h, hh, g, hg, rfl, hU⟩

theorem ultRelOn_mem {κ lam U V : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M) :
    ultRelOn (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) ∈ M := by
  let P := pKappaLambdaIn M κ lam
  let D := TransitiveModel.funsIn M P V
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=p, 1=D, 2=U, 3=P`
      ∃ h ∈ ρ 1, ∃ g ∈ ρ 1, ρ 0 = ZFSet.pair h g ∧
        ∃ A ∈ ρ 2, ∀ x ∈ ρ 3, x ∈ A ↔
          ∃ y₁ ∈ ran h, ∃ y₂ ∈ ran g, ZFSet.pair x y₁ ∈ h ∧ ZFSet.pair x y₂ ∈ g ∧ y₁ ∈ y₂) :=
    PureDelta0.bex 1 (PureDelta0.bex 2
      ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.ball 6
          ((PureDelta0.mem 0 1).iff
            (PureDelta0.bex_ran 3 (PureDelta0.bex_ran 3
              ((PureDelta0.pair_mem 2 1 5).and
                ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [D, U, P] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact hDM
    · exact hU.mem
    · exact hPM)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hDM hDM)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun h => and_congr_right fun hh =>
    exists_congr fun g => and_congr_right fun hg => and_congr_right fun _ => ?_
  have hhF := ((TransitiveModel.mem_funsIn hPM hVM).mp hh).2
  have hgF := ((TransitiveModel.mem_funsIn hPM hVM).mp hg).2
  have hhFn := isFunction_of_isFunc hhF
  have hgFn := isFunction_of_isFunc hgF
  have hhDom := dom_eq_of_isFunc hhF
  have hgDom := dom_eq_of_isFunc hgF
  have hChar : ∀ x ∈ P,
      (∃ y₁ ∈ ran h, ∃ y₂ ∈ ran g, ZFSet.pair x y₁ ∈ h ∧ ZFSet.pair x y₂ ∈ g ∧ y₁ ∈ y₂) ↔
      apply h x ∈ apply g x := fun x hx => by
    constructor
    · rintro ⟨y₁, _, y₂, _, h1, h2, h12⟩
      rwa [apply_eq_of_mem hhFn h1, apply_eq_of_mem hgFn h2]
    · intro hmem
      have hx' : x ∈ pKappaLambdaIn M κ lam := hx
      have h1 := pair_apply_mem hhFn (hhDom.symm ▸ hx')
      have h2 := pair_apply_mem hgFn (hgDom.symm ▸ hx')
      exact ⟨apply h x, mem_ran.mpr ⟨x, h1⟩, apply g x, mem_ran.mpr ⟨x, h2⟩, h1, h2, hmem⟩
  constructor
  · rintro ⟨A, hAU, hAiff⟩
    have hAEq : A = ZFSet.sep (fun x => apply h x ∈ apply g x) P := by
      have hAsub := (hU.mem_subset_pKappaLambda hκM hlamM hAU).2
      ext x; rw [ZFSet.mem_sep]
      exact ⟨fun hxA => ⟨hAsub hxA, (hChar x (hAsub hxA)).mp ((hAiff x (hAsub hxA)).mp hxA)⟩,
        fun ⟨hxP, hmem⟩ => (hAiff x hxP).mpr ((hChar x hxP).mpr hmem)⟩
    exact hAEq ▸ hAU
  · intro hMemU
    exact ⟨ZFSet.sep (fun x => apply h x ∈ apply g x) P, hMemU, fun x hx => by
      rw [ZFSet.mem_sep, and_iff_right hx, hChar x hx]⟩

open Classical in
/-- Internal `ω`-iteration step: `g₀` at `x = ∅`, and `⋃₀ { y ∈ X | ∃ n ∈ x, x = n+1 ∧
∃ u ∈ ran r, (n, u) ∈ r ∧ (u, y) ∈ sel }` otherwise. -/
private def omegaIterStep (g₀ sel X x r : ZFSet.{u}) : ZFSet.{u} :=
  if x = ∅ then g₀
  else ZFSet.sUnion (ZFSet.sep (fun y =>
    ∃ n ∈ x, x = insert n n ∧ ∃ u ∈ ran r, ZFSet.pair n u ∈ r ∧ ZFSet.pair u y ∈ sel) X)

private theorem omegaIterStep_mem {g₀ sel X x r : ZFSet.{u}}
    (hg₀ : g₀ ∈ M) (hsel : sel ∈ M) (hX : X ∈ M) (hx : x ∈ M) (hr : r ∈ M) :
    omegaIterStep g₀ sel X x r ∈ M := by
  unfold omegaIterStep
  split_ifs
  · exact hg₀
  · have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 1 = insert n n ∧
          ∃ u ∈ ran (ρ 2), ZFSet.pair n u ∈ ρ 2 ∧ ZFSet.pair u (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.pair_mem 0 2 5))))
    have hD1 := hRaw.toDefinable1 (M := M) [x, r, sel] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hX)

private theorem definable3_omegaIterStep {g₀ sel X : ZFSet.{u}}
    (hg₀ : g₀ ∈ M) (hsel : sel ∈ M) (hX : X ∈ M) :
    Definable3 M (fun x r z => z = omegaIterStep g₀ sel X x r) := by
  -- `0=x, 1=r, 2=z, 3=g₀, 4=sel, 5=X`
  have hZero : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = ∅ ∧ ρ 2 = ρ 3) :=
    (PureDelta0.isEmpty 0).and (PureDelta0.eq 2 3)
  have hCond (yIdx xIdx rIdx selIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ xIdx, ρ xIdx = insert n n ∧
        ∃ u ∈ ran (ρ rIdx), ZFSet.pair n u ∈ ρ rIdx ∧ ZFSet.pair u (ρ yIdx) ∈ ρ selIdx) :=
    PureDelta0.bex xIdx ((PureDelta0.isSucc 0 (xIdx + 1)).and
      (PureDelta0.bex_ran (rIdx + 1)
        ((PureDelta0.pair_mem 1 0 (rIdx + 2)).and (PureDelta0.pair_mem 0 (yIdx + 2) (selIdx + 2)))))
  have hNonZero : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ≠ ∅ ∧
      (∀ w ∈ ρ 2, ∃ y ∈ ρ 5,
        (∃ n ∈ ρ 0, ρ 0 = insert n n ∧
          ∃ u ∈ ran (ρ 1), ZFSet.pair n u ∈ ρ 1 ∧ ZFSet.pair u y ∈ ρ 4) ∧ w ∈ y) ∧
      (∀ y ∈ ρ 5,
        (∃ n ∈ ρ 0, ρ 0 = insert n n ∧
          ∃ u ∈ ran (ρ 1), ZFSet.pair n u ∈ ρ 1 ∧ ZFSet.pair u y ∈ ρ 4) → y ⊆ ρ 2)) :=
    (PureDelta0.isEmpty 0).not.and
      ((PureDelta0.ball 2 (PureDelta0.bex 6 ((hCond 0 2 3 6).and (PureDelta0.mem 1 0)))).and
        (PureDelta0.ball 5 ((hCond 0 1 2 5).imp (PureDelta0.subset 0 3))))
  have hRaw := hZero.or hNonZero
  have hD := (((((hRaw.toDefinablePred (M := M)).reindex
    (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | 5 => 2 | n => n)).spec hg₀).spec
    hsel).spec hX)
  refine hD.of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, omegaIterStep]
  split_ifs with hx0
  · simp only [hx0, true_and, ne_eq, not_true_eq_false, ZFSet.notMem_empty, mem_ran, false_and,
      exists_const, and_false, imp_false, IsEmpty.forall_iff, implies_true, and_true, or_false]
  · simp only [hx0, false_and, false_or, true_and, ne_eq, not_false_eq_true]
    constructor
    · rintro ⟨h1, h2⟩
      ext w; rw [ZFSet.mem_sUnion]
      constructor
      · intro hw; obtain ⟨y, hyX, hcond, hwy⟩ := h1 w hw
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hyX, hcond⟩, hwy⟩
      · rintro ⟨y, hySep, hwy⟩
        obtain ⟨hyX, hcond⟩ := ZFSet.mem_sep.mp hySep
        exact h2 y hyX hcond hwy
    · intro heq; rw [heq]
      exact ⟨fun w hw => by
        obtain ⟨y, hySep, hwy⟩ := ZFSet.mem_sUnion.mp hw
        obtain ⟨hyX, hcond⟩ := ZFSet.mem_sep.mp hySep
        exact ⟨y, hyX, hcond, hwy⟩,
        fun y hyX hcond w hwy => ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyX, hcond⟩, hwy⟩⟩

private theorem omegaIter_zfNat {g₀ sel X : ZFSet.{u}}
    (hg₀X : g₀ ∈ X) (hselFunc : ZFSet.IsFunc X X sel) (k : ℕ) :
    wfRec (omegaIterStep g₀ sel X) (zfNat.{u} k) ∈ X ∧
    (k = 0 → wfRec (omegaIterStep g₀ sel X) (zfNat.{u} 0) = g₀) ∧
    (∀ m, k = m + 1 →
      wfRec (omegaIterStep g₀ sel X) (zfNat.{u} (m + 1)) =
        apply sel (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m))) := by
  induction k with
  | zero =>
    have h0 : wfRec (omegaIterStep g₀ sel X) (zfNat.{u} 0) = g₀ := by
      classical
      rw [wfRec_eq, omegaIterStep, ite_eq_left_iff]
      intro h; exact (h rfl).elim
    exact ⟨by rw [h0]; exact hg₀X, fun _ => h0, fun _ h => (Nat.succ_ne_zero _ h.symm).elim⟩
  | succ m ih =>
    have hmX : wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m) ∈ X := ih.1
    have hne : zfNat.{u} (m + 1) ≠ ∅ := fun h =>
      ZFSet.notMem_empty (zfNat.{u} m) (h ▸ ZFSet.mem_insert _ _)
    have hStepEq : wfRec (omegaIterStep g₀ sel X) (zfNat.{u} (m + 1)) =
        apply sel (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m)) := by
      classical
      rw [wfRec_eq, omegaIterStep, ite_eq_right_iff.mpr fun h => (hne h).elim]
      have hfn := isFunction_of_isFunc hselFunc
      have hdom := dom_eq_of_isFunc hselFunc
      have hSepEq : ZFSet.sep (fun y => ∃ n ∈ zfNat.{u} (m + 1), zfNat.{u} (m + 1) = insert n n ∧
          ∃ u ∈ ran (wfRecGraph (omegaIterStep g₀ sel X) (zfNat.{u} (m + 1))),
            ZFSet.pair n u ∈ wfRecGraph (omegaIterStep g₀ sel X) (zfNat.{u} (m + 1)) ∧
            ZFSet.pair u y ∈ sel) X =
          {apply sel (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m))} := by
        ext y; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        constructor
        · rintro ⟨_, n, hn, hEq, u, _, hnu, huy⟩
          have hnW : n ∈ ZFSet.omega :=
            isOrdinal_omega.isTransitive.mem_trans hn (zfNat_mem_omega (m + 1))
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp hnW
          have hjm : j = m := Nat.succ.inj (zfNat_injective (show zfNat (j + 1) = zfNat (m + 1)
            from hEq.symm))
          subst hjm
          obtain ⟨n', _, hp⟩ := mem_wfRecGraph.mp hnu
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (apply_eq_of_mem hfn huy).symm
        · rintro rfl
          have hMem : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
          have hpair := (mem_wfRecGraph (G := omegaIterStep g₀ sel X)).mpr ⟨zfNat.{u} m, hMem, rfl⟩
          exact ⟨apply_mem_codomain hselFunc hmX, zfNat.{u} m, hMem, rfl,
            wfRec (omegaIterStep g₀ sel X) (zfNat.{u} m), mem_ran.mpr ⟨_, hpair⟩, hpair,
            pair_apply_mem hfn (hdom.symm ▸ hmX)⟩
      rw [hSepEq, ZFSet.sUnion_singleton]
    refine ⟨hStepEq ▸ apply_mem_codomain hselFunc hmX, fun h => (Nat.succ_ne_zero _ h).elim,
      fun m' hm' => ?_⟩
    cases Nat.succ.inj hm'
    exact hStepEq

/-- Every nonempty `X ⊆ D` (`X ∈ M`) has a `ultRelOn`-minimal element in `X` (using Choice and
`κ`-completeness of `U` inside `M`). -/
theorem exists_minimal_ultRelOn {κ lam U V X : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M)
    (hXM : X ∈ M) (hXSub : X ⊆ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V)
    {g₀ : ZFSet.{u}} (hg₀ : g₀ ∈ X) :
    ∃ g ∈ X, ∀ h ∈ X,
      ZFSet.pair h g ∉ ultRelOn (pKappaLambdaIn M κ lam) U
        (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) := by
  by_contra hno
  push Not at hno
  let P := pKappaLambdaIn M κ lam
  let D := TransitiveModel.funsIn M P V
  let R := ultRelOn P U D
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  have hRM := ultRelOn_mem hκM hlamM hU hVM
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hXM
  -- Selector `sel : X → X` picking the `e`-least `h ∈ X` with `(h, g) ∈ R`.
  let sel := ZFSet.sep (fun p => ∃ g ∈ X, ∃ h ∈ X, p = ZFSet.pair g h ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ h ∈ e ∧ ZFSet.pair h g ∈ R ∧
      ∀ η ∈ ξ, ∀ h' ∈ X, ZFSet.pair η h' ∈ e → ZFSet.pair h' g ∉ R) (ZFSet.prod X X)
  have hselM : sel ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=X, 2=γ, 3=e, 4=R`
        ∃ g ∈ ρ 1, ∃ h ∈ ρ 1, ρ 0 = ZFSet.pair g h ∧
          ∃ ξ ∈ ρ 2, ZFSet.pair ξ h ∈ ρ 3 ∧ ZFSet.pair h g ∈ ρ 4 ∧
          ∀ η ∈ ξ, ∀ h' ∈ ρ 1, ZFSet.pair η h' ∈ ρ 3 → ZFSet.pair h' g ∉ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 2
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 1 6).and
              ((PureDelta0.pair_mem 1 2 7).and
                (PureDelta0.ball 0 (PureDelta0.ball 5
                  ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.pair_mem 0 4 9).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [X, γ, e, R] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hXM hXM)
  have hselFunc : ZFSet.IsFunc X X sel := by
    refine ⟨ZFSet.sep_subset, fun g hg => ?_⟩
    obtain ⟨h₀, hh₀X, hh₀g⟩ := hno g hg
    obtain ⟨ξ₀, hξ₀γ, hξ₀h₀⟩ := heSurj h₀ hh₀X
    let E : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ h ∈ X, ZFSet.pair ξ h ∈ e ∧ ZFSet.pair h g ∈ R }
    obtain ⟨ξ, hξγ, hξr, h, hhX, hξh, hhg⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) E
        ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, h₀, hh₀X, hξ₀h₀, hh₀g⟩
    have hMin : ∀ η ∈ ξ, ∀ h' ∈ X, ZFSet.pair η h' ∈ e → ZFSet.pair h' g ∉ R :=
      fun η hη h' hh' hηh' hh'g =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) E
          ⟨η, hγOrd.isTransitive.mem_trans hη hξγ, rfl, h', hh', hηh', hh'g⟩
          (hξr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨h, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hg, hhX⟩,
      g, hg, h, hhX, rfl, ξ, hξγ, hξh, hhg, hMin⟩, fun h₁ hh₁ => ?_⟩
    obtain ⟨_, _, _, _, _, hp, ξ₁, hξ₁γ, hξ₁h₁, hh₁g, hMin₁⟩ := ZFSet.mem_sep.mp hh₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hξEq : ξ₁ = ξ := by
      have hh₁X : h₁ ∈ X := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hh₁)).2
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξγ) with
        hlt | heq | hgt
      · exact (hMin ξ₁ hlt h₁ hh₁X hξ₁h₁ hh₁g).elim
      · exact heq
      · exact (hMin₁ ξ hgt h hhX hξh hhg).elim
    subst hξEq
    exact (isFunction_of_isFunc heFunc).2 ξ₁ h₁ h hξ₁h₁ hξh
  have hselRel : ∀ g ∈ X, ZFSet.pair (apply sel g) g ∈ R := fun g hg => by
    have hp := pair_apply_mem (isFunction_of_isFunc hselFunc)
      ((dom_eq_of_isFunc hselFunc).symm ▸ hg)
    obtain ⟨_, _, _, _, _, hpeq, _, _, _, hhg, _⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    exact hhg
  -- Build the `ω`-sequence `s = wfRecGraph (omegaIterStep g₀ sel X) ω ∈ M`.
  have hg₀M := TransitiveModel.trans hXM hg₀
  let s := wfRecGraph (omegaIterStep g₀ sel X) ZFSet.omega.{u}
  have hsM : s ∈ M := wfRecGraph_mem (fun _ hx _ hr => omegaIterStep_mem hg₀M hselM hXM hx hr)
    (definable3_omegaIterStep hg₀M hselM hXM) TransitiveModel.omega_mem
  -- Map `n ∈ ω` to `B(n) = { x ∈ P | apply (s (n+1)) x ∈ apply (s n) x } ∈ U`.
  let b := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega.{u}, ∃ A ∈ U, p = ZFSet.pair n A ∧
      ∃ g₁ ∈ X, ∃ g₂ ∈ X, ZFSet.pair n g₁ ∈ s ∧ ZFSet.pair (insert n n) g₂ ∈ s ∧
      ∀ x ∈ P, x ∈ A ↔ apply g₂ x ∈ apply g₁ x) (ZFSet.prod ZFSet.omega.{u} U)
  have hbM : b ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=ω, 2=U, 3=X, 4=s, 5=P`
        ∃ n ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair n A ∧
          ∃ g₁ ∈ ρ 3, ∃ g₂ ∈ ρ 3, ZFSet.pair n g₁ ∈ ρ 4 ∧
          (∃ ns ∈ ρ 1, ns = insert n n ∧ ZFSet.pair ns g₂ ∈ ρ 4) ∧
          ∀ x ∈ ρ 5, x ∈ A ↔
            ∃ y₂ ∈ ran g₂, ∃ y₁ ∈ ran g₁,
              ZFSet.pair x y₂ ∈ g₂ ∧ ZFSet.pair x y₁ ∈ g₁ ∧ y₂ ∈ y₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 6
            ((PureDelta0.pair_mem 3 1 8).and
              ((PureDelta0.bex 5 ((PureDelta0.isSucc 4 0).and (PureDelta0.pair_mem 0 1 9))).and
                (PureDelta0.ball 9
                  ((PureDelta0.mem 0 3).iff
                    (PureDelta0.bex_ran 1 (PureDelta0.bex_ran 3
                      ((PureDelta0.pair_mem 2 1 3).and
                        ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0)))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, U, X, s, P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact TransitiveModel.omega_mem
      · exact hU.mem
      · exact hXM
      · exact hsM
      · exact hPM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem TransitiveModel.omega_mem hU.mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn =>
      exists_congr fun A => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun g₁ => and_congr_right fun hg₁ =>
      exists_congr fun g₂ => and_congr_right fun hg₂ => and_congr_right fun _ => ?_
    have hns : (∃ ns ∈ ZFSet.omega.{u}, ns = insert n n ∧ ZFSet.pair ns g₂ ∈ s) ↔
        ZFSet.pair (insert n n) g₂ ∈ s :=
      ⟨fun ⟨_, _, hEq, h⟩ => hEq ▸ h, fun h => ⟨insert n n, ZFSet.omega_succ hn, rfl, h⟩⟩
    have hg₁F := ((TransitiveModel.mem_funsIn hPM hVM).mp (hXSub hg₁)).2
    have hg₂F := ((TransitiveModel.mem_funsIn hPM hVM).mp (hXSub hg₂)).2
    refine and_congr hns (forall_congr' fun x => imp_congr_right fun hx => iff_congr Iff.rfl ?_)
    constructor
    · rintro ⟨y₂, _, y₁, _, h2, h1, h21⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hg₂F) h2,
           apply_eq_of_mem (isFunction_of_isFunc hg₁F) h1]
    · intro hmem
      have hx' : x ∈ pKappaLambdaIn M κ lam := hx
      have h2 := pair_apply_mem (isFunction_of_isFunc hg₂F) ((dom_eq_of_isFunc hg₂F).symm ▸ hx')
      have h1 := pair_apply_mem (isFunction_of_isFunc hg₁F) ((dom_eq_of_isFunc hg₁F).symm ▸ hx')
      exact ⟨_, mem_ran.mpr ⟨x, h2⟩, _, mem_ran.mpr ⟨x, h1⟩, h2, h1, hmem⟩
  have hbFunc : ZFSet.IsFunc ZFSet.omega.{u} U b := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    let g₁ := wfRec (omegaIterStep g₀ sel X) (zfNat.{u} k)
    let g₂ := wfRec (omegaIterStep g₀ sel X) (zfNat.{u} (k + 1))
    have hg₁X : g₁ ∈ X := (omegaIter_zfNat hg₀ hselFunc k).1
    have hg₂Eq : g₂ = apply sel g₁ := (omegaIter_zfNat hg₀ hselFunc (k + 1)).2.2 k rfl
    have hg₂X : g₂ ∈ X := (omegaIter_zfNat hg₀ hselFunc (k + 1)).1
    have hRel : ZFSet.pair g₂ g₁ ∈ R := hg₂Eq ▸ hselRel g₁ hg₁X
    have hAU : ZFSet.sep (fun x => apply g₂ x ∈ apply g₁ x) P ∈ U := (pair_mem_ultRelOn.mp hRel).2.2
    have hp1 : ZFSet.pair (zfNat.{u} k) g₁ ∈ s := mem_wfRecGraph.mpr ⟨zfNat.{u} k, hn, rfl⟩
    have hp2 : ZFSet.pair (zfNat.{u} (k + 1)) g₂ ∈ s :=
      mem_wfRecGraph.mpr ⟨zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), rfl⟩
    refine ⟨ZFSet.sep (fun x => apply g₂ x ∈ apply g₁ x) P,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hAU⟩, zfNat.{u} k, hn, _, hAU, rfl,
        g₁, hg₁X, g₂, hg₂X, hp1, hp2, fun x hx => by simp [hx]⟩, fun A' hA' => ?_⟩
    obtain ⟨_, _, _, A'', hA''U, hp, g₁', _, g₂', _, hp1', hp2', hiff⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, _, hpe1⟩ := mem_wfRecGraph.mp hp1'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe1
    obtain ⟨_, _, hpe2⟩ := mem_wfRecGraph.mp hp2'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe2
    have hAsub := (hU.mem_subset_pKappaLambda hκM hlamM hA''U).2
    ext x; rw [ZFSet.mem_sep]
    exact ⟨fun hx => ⟨hAsub hx, (hiff x (hAsub hx)).mp hx⟩, fun ⟨hxP, hm⟩ => (hiff x hxP).mpr hm⟩
  obtain ⟨x, hxInter⟩ := hU.nonempty_of_mem (hU.kappa_complete ZFSet.omega.{u} hWκ b hbM hbFunc)
  obtain ⟨hxP, hxAll⟩ := ZFSet.mem_sep.mp hxInter
  let T : Set Ordinal.{u} :=
    { rk | ∃ k : ℕ, rk = (apply (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} k)) x).rank }
  obtain ⟨k, hkr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T ⟨_, 0, rfl⟩
  have hMem : apply (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} (k + 1))) x ∈
      apply (wfRec (omegaIterStep g₀ sel X) (zfNat.{u} k)) x := by
    have hxB := hxAll (zfNat.{u} k) (zfNat_mem_omega k)
    have hpb := pair_apply_mem (isFunction_of_isFunc hbFunc)
      ((dom_eq_of_isFunc hbFunc).symm ▸ zfNat_mem_omega k)
    obtain ⟨_, _, _, _, _, hp, g₁, _, g₂, _, hp1, hp2, hiff⟩ := ZFSet.mem_sep.mp hpb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, _, hpe1⟩ := mem_wfRecGraph.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe1
    obtain ⟨_, _, hpe2⟩ := mem_wfRecGraph.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe2
    exact (hiff x hxP).mp hxB
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T ⟨k + 1, rfl⟩
    (hkr ▸ ZFSet.rank_lt_of_mem hMem)

/-- Peeling recursion step for the internal Mostowski collapse on `(D, R)`. -/
private def ultPeelStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (D R _x r : ZFSet.{u}) : ZFSet.{u} :=
  let prev := ZFSet.sUnion (ran r)
  ZFSet.sep (fun p => ∃ g ∈ D, (∀ h ∈ D, ZFSet.pair h g ∈ R → h ∈ dom prev) ∧
      ∃ W ∈ TransitiveModel.powersetIn M (ran prev), p = ZFSet.pair g W ∧
      ∀ w ∈ ran prev, w ∈ W ↔ ∃ h ∈ dom prev, ZFSet.pair h g ∈ R ∧ ZFSet.pair h w ∈ prev)
    (ZFSet.prod D (TransitiveModel.powersetIn M (ran prev)))

private theorem ultPeelStep_mem {D R x r : ZFSet.{u}}
    (hDM : D ∈ M) (hRM : R ∈ M) (hrM : r ∈ M) : ultPeelStep M D R x r ∈ M := by
  unfold ultPeelStep
  let prev := ZFSet.sUnion (ran r)
  have hprevM : prev ∈ M := TransitiveModel.sUnion_mem (ran_mem hrM)
  have hRanM : ran prev ∈ M := ran_mem hprevM
  have hPowM : TransitiveModel.powersetIn M (ran prev) ∈ M := TransitiveModel.powersetIn_mem hRanM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=p, 1=D, 2=R, 3=prev, 4=P(ran prev), 5=ran prev`
      ∃ g ∈ ρ 1, (∀ h ∈ ρ 1, ZFSet.pair h g ∈ ρ 2 → h ∈ dom (ρ 3)) ∧
        ∃ W ∈ ρ 4, ρ 0 = ZFSet.pair g W ∧
        ∀ w ∈ ρ 5, w ∈ W ↔ ∃ h ∈ dom (ρ 3), ZFSet.pair h g ∈ ρ 2 ∧ ZFSet.pair h w ∈ ρ 3) :=
    PureDelta0.bex 1
      ((PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.mem_dom 0 5))).and
        (PureDelta0.bex 5
          ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.ball 7
              ((PureDelta0.mem 0 1).iff
                (PureDelta0.bex_dom 6
                  ((PureDelta0.pair_mem 0 3 6).and (PureDelta0.pair_mem 0 1 7))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [D, R, prev,
      TransitiveModel.powersetIn M (ran prev), ran prev] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    rfl) (TransitiveModel.prod_mem hDM hPowM)

private theorem definable3_ultPeelStep {D R : ZFSet.{u}} (hDM : D ∈ M) (hRM : R ∈ M) :
    Definable3 M (fun x r z => z = ultPeelStep M D R x r) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `prev = ⋃₀ (ran r)` is `Δ₀` definable; express `z = ultPeelStep M D R x r` using
  -- `∃ prev ∈ M, prev = ⋃₀ (ran r) ∧ ...`
  have hPrevDef : Definable2 M (fun r prev => prev = ZFSet.sUnion (ran r)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ a ∈ ρ 1, ∃ t ∈ ran (ρ 0), a ∈ t) ∧ (∀ t ∈ ran (ρ 0), t ⊆ ρ 1)) :=
      (PureDelta0.ball 1 (PureDelta0.bex_ran 1 (PureDelta0.mem 1 0))).and
        (PureDelta0.ball_ran 0 (PureDelta0.subset 0 2))
    refine (hRaw.toDefinablePred (M := M)).of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨h1, h2⟩; ext a; rw [ZFSet.mem_sUnion]
      exact ⟨h1 a, fun ⟨t, ht, hat⟩ => h2 t ht hat⟩
    · intro heq; rw [heq]
      exact ⟨fun a ha => ZFSet.mem_sUnion.mp ha, fun t ht a ha => ZFSet.mem_sUnion.mpr ⟨t, ht, ha⟩⟩
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=prev, 1=z, 2=D, 3=R`
      (∀ p ∈ ρ 1, ∃ g ∈ ρ 2, (∀ h ∈ ρ 2, ZFSet.pair h g ∈ ρ 3 → h ∈ dom (ρ 0)) ∧
        ∃ W, p = ZFSet.pair g W ∧ W ⊆ ran (ρ 0) ∧
          ∀ w ∈ ran (ρ 0), w ∈ W ↔ ∃ h ∈ dom (ρ 0), ZFSet.pair h g ∈ ρ 3 ∧ ZFSet.pair h w ∈ ρ 0) ∧
      (∀ g ∈ ρ 2, (∀ h ∈ ρ 2, ZFSet.pair h g ∈ ρ 3 → h ∈ dom (ρ 0)) →
        ∃ p ∈ ρ 1, ∃ a b, p = ZFSet.pair a b ∧ a = g)) := by
    have hInner : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=prev, 2=z, 3=D, 4=R`
        ∃ g ∈ ρ 3, (∀ h ∈ ρ 3, ZFSet.pair h g ∈ ρ 4 → h ∈ dom (ρ 1)) ∧
          ∃ a b, ρ 0 = ZFSet.pair a b ∧ a = g ∧
          (∀ w ∈ b, w ∈ ran (ρ 1)) ∧
          ∀ w ∈ ran (ρ 1), w ∈ b ↔ ∃ h ∈ dom (ρ 1), ZFSet.pair h g ∈ ρ 4 ∧ ZFSet.pair h w ∈ ρ 1) :=
      PureDelta0.bex 3
        ((PureDelta0.ball 4 ((PureDelta0.pair_mem 0 1 6).imp (PureDelta0.mem_dom 0 3))).and
          (PureDelta0.bex_pair 1
            ((PureDelta0.eq 1 2).and
              ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 5)).and
                (PureDelta0.ball_ran 4
                  ((PureDelta0.mem 0 1).iff
                    (PureDelta0.bex_dom 5
                      ((PureDelta0.pair_mem 0 4 9).and (PureDelta0.pair_mem 0 1 6)))))))))
    have hPart1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ p ∈ ρ 1, ∃ g ∈ ρ 2, (∀ h ∈ ρ 2, ZFSet.pair h g ∈ ρ 3 → h ∈ dom (ρ 0)) ∧
          ∃ W, p = ZFSet.pair g W ∧ W ⊆ ran (ρ 0) ∧
            ∀ w ∈ ran (ρ 0), w ∈ W ↔
              ∃ h ∈ dom (ρ 0), ZFSet.pair h g ∈ ρ 3 ∧ ZFSet.pair h w ∈ ρ 0) :=
      (PureDelta0.ball 1 hInner).of_iff fun ρ =>
        forall_congr' fun p => imp_congr_right fun _ =>
          exists_congr fun g => and_congr_right fun _ => and_congr_right fun _ =>
            ⟨fun ⟨a, b, hp, hag, hsub, hiff⟩ => ⟨b, hag ▸ hp, hsub, hiff⟩,
             fun ⟨W, hp, hsub, hiff⟩ => ⟨g, W, hp, rfl, hsub, hiff⟩⟩
    have hPart2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ g ∈ ρ 2, (∀ h ∈ ρ 2, ZFSet.pair h g ∈ ρ 3 → h ∈ dom (ρ 0)) →
          ∃ p ∈ ρ 1, ∃ a b, p = ZFSet.pair a b ∧ a = g) :=
      PureDelta0.ball 2
        ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp (PureDelta0.mem_dom 0 2))).imp
          (PureDelta0.bex 2 (PureDelta0.bex_pair 0 (PureDelta0.eq 1 3))))
    exact hPart1.and hPart2
  have hStepDef := (((hStepRaw.toDefinablePred (M := M)).reindex
    (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 1 | n => n)).spec hDM).spec hRM
  have hFull : DefinablePred M (fun ρ =>
      ∃ prev ∈ M, prev = ZFSet.sUnion (ran (ρ 1)) ∧
        (∀ p ∈ ρ 2, ∃ g ∈ D, (∀ h ∈ D, ZFSet.pair h g ∈ R → h ∈ dom prev) ∧
          ∃ W, p = ZFSet.pair g W ∧ W ⊆ ran prev ∧
            ∀ w ∈ ran prev, w ∈ W ↔
              ∃ h ∈ dom prev, ZFSet.pair h g ∈ R ∧ ZFSet.pair h w ∈ prev) ∧
        (∀ g ∈ D, (∀ h ∈ D, ZFSet.pair h g ∈ R → h ∈ dom prev) →
          ∃ p ∈ ρ 2, ∃ a b, p = ZFSet.pair a b ∧ a = g)) :=
    (DefinablePred.ex ((hPrevDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hStepDef.reindex (fun | 0 => 0 | 1 => 3 | n => n)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hFull.of_iff fun ρ hρ => ?_
  unfold ultPeelStep
  set prev := ZFSet.sUnion (ran (ρ 1))
  have hprevM : prev ∈ M := TransitiveModel.sUnion_mem (ran_mem (hρ 1))
  have hRanM : ran prev ∈ M := ran_mem hprevM
  constructor
  · rintro ⟨prev', _, rfl, h1, h2⟩
    ext p; rw [ZFSet.mem_sep]
    constructor
    · intro hpz
      obtain ⟨g, hgD, hready, W, rfl, hWsub, hWiff⟩ := h1 p hpz
      have hWM : W ∈ M := hT (hT (hρ 2) hpz) (ZFSet.mem_pair.mpr (Or.inr rfl)) |> fun h =>
        hT h (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hWP : W ∈ TransitiveModel.powersetIn M (ran prev) :=
        (TransitiveModel.mem_powersetIn hRanM).mpr ⟨hWM, hWsub⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hgD, hWP⟩, g, hgD, hready, W, hWP, rfl, hWiff⟩
    · rintro ⟨_, g, hgD, hready, W, hWP, rfl, hWiff⟩
      obtain ⟨p', hp'z, a, b, rfl, rfl⟩ := h2 g hgD hready
      obtain ⟨g', _, _, W', hpEq, hW'sub, hW'iff⟩ := h1 _ hp'z
      obtain ⟨rfl, hWb⟩ := ZFSet.pair_inj.mp hpEq
      subst hWb
      have hWEq : W = b := by
        have hWsub := ((TransitiveModel.mem_powersetIn hRanM).mp hWP).2
        ext w
        exact ⟨fun hw => (hW'iff w (hWsub hw)).mpr ((hWiff w (hWsub hw)).mp hw),
               fun hw => (hWiff w (hW'sub hw)).mpr ((hW'iff w (hW'sub hw)).mp hw)⟩
      exact hWEq ▸ hp'z
  · intro heq; rw [heq]
    refine ⟨prev, hprevM, rfl, fun p hp => ?_, fun g hgD hready => ?_⟩
    · obtain ⟨_, g, hgD, hready, W, hWP, rfl, hWiff⟩ := ZFSet.mem_sep.mp hp
      exact ⟨g, hgD, hready, W, rfl, ((TransitiveModel.mem_powersetIn hRanM).mp hWP).2, hWiff⟩
    · let W := ZFSet.sep (fun w =>
          ∃ h ∈ dom prev, ZFSet.pair h g ∈ R ∧ ZFSet.pair h w ∈ prev) (ran prev)
      have hWM : W ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ h ∈ dom (ρ 1), ZFSet.pair h (ρ 2) ∈ ρ 3 ∧ ZFSet.pair h (ρ 0) ∈ ρ 1) :=
          PureDelta0.bex_dom 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 2))
        have hD1 := hRaw.toDefinable1 (M := M) [prev, g, R] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hprevM
          · exact hT hDM hgD
          · exact hRM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hRanM
      have hWP : W ∈ TransitiveModel.powersetIn M (ran prev) :=
        (TransitiveModel.mem_powersetIn hRanM).mpr ⟨hWM, ZFSet.sep_subset⟩
      exact ⟨ZFSet.pair g W, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hgD, hWP⟩,
        g, hgD, hready, W, hWP, rfl, fun w hw => by
          have hw' : w ∈ ran prev := hw
          simp only [W, ZFSet.mem_sep, hw', true_and]; rfl⟩, g, W, rfl, rfl⟩

/-- Basic properties of the peeling sequence `peel ξ := wfRec (ultPeelStep M D R) ξ` on ordinals:
functionality, monotonicity, and the collapse equation on `dom (peel ξ)`. -/
private theorem ultPeel_props {D R : ZFSet.{u}} (hDM : D ∈ M) (hRM : R ∈ M)
    {ξ : ZFSet.{u}} (hξM : ξ ∈ M) (hξOrd : ZFSet.IsOrdinal ξ) :
    let peel := wfRec (ultPeelStep M D R)
    IsFunction (peel ξ) ∧ dom (peel ξ) ⊆ D ∧
    (∀ η ∈ ξ, peel η ⊆ peel ξ) ∧
    (∀ g ∈ dom (peel ξ),
      (∀ h ∈ D, ZFSet.pair h g ∈ R → ∃ η ∈ ξ, h ∈ dom (peel η)) ∧
      (∀ w, w ∈ apply (peel ξ) g ↔
        ∃ h ∈ D, ZFSet.pair h g ∈ R ∧ ∃ η ∈ ξ, h ∈ dom (peel η) ∧ w = apply (peel η) h)) := by
  induction ξ using ZFSet.inductionOn with
  | h ξ ih =>
    intro peel
    have hPeelEq : peel ξ = ultPeelStep M D R ξ (wfRecGraph (ultPeelStep M D R) ξ) :=
      wfRec_eq _ ξ
    let prev := ZFSet.sUnion (ran (wfRecGraph (ultPeelStep M D R) ξ))
    have hprevMem : ∀ p, p ∈ prev ↔ ∃ η ∈ ξ, p ∈ peel η := fun p => by
      simp only [prev, ZFSet.mem_sUnion, mem_ran, mem_wfRecGraph]
      constructor
      · rintro ⟨t, ⟨η, η', hη', hp⟩, hpt⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨η, hη', hpt⟩
      · rintro ⟨η, hη, hp⟩
        exact ⟨peel η, ⟨η, η, hη, rfl⟩, hp⟩
    have hprevFn : IsFunction prev := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
      · obtain ⟨η, hη, hpη⟩ := (hprevMem p).mp hp
        exact (ih η hη (TransitiveModel.trans hξM hη) (hξOrd.mem hη)).1.1 p hpη
      · obtain ⟨η₁, hη₁, hp₁⟩ := (hprevMem _).mp h1
        obtain ⟨η₂, hη₂, hp₂⟩ := (hprevMem _).mp h2
        rcases ZFSet.IsOrdinal.mem_trichotomous (hξOrd.mem hη₁) (hξOrd.mem hη₂) with hlt | rfl | hgt
        · have hsub := (ih η₂ hη₂ (TransitiveModel.trans hξM hη₂) (hξOrd.mem hη₂)).2.2.1 η₁ hlt
          exact (ih η₂ hη₂ (TransitiveModel.trans hξM hη₂) (hξOrd.mem hη₂)).1.2 a b₁ b₂
            (hsub hp₁) hp₂
        · exact (ih η₁ hη₁ (TransitiveModel.trans hξM hη₁) (hξOrd.mem hη₁)).1.2 a b₁ b₂ hp₁ hp₂
        · have hsub := (ih η₁ hη₁ (TransitiveModel.trans hξM hη₁) (hξOrd.mem hη₁)).2.2.1 η₂ hgt
          exact (ih η₁ hη₁ (TransitiveModel.trans hξM hη₁) (hξOrd.mem hη₁)).1.2 a b₁ b₂
            hp₁ (hsub hp₂)
    have hprevDom : ∀ h, h ∈ dom prev ↔ ∃ η ∈ ξ, h ∈ dom (peel η) := fun h => by
      simp only [mem_dom, hprevMem]
      exact ⟨fun ⟨w, η, hη, hp⟩ => ⟨η, hη, w, hp⟩, fun ⟨η, hη, w, hp⟩ => ⟨w, η, hη, hp⟩⟩
    have hprevM : prev ∈ M := TransitiveModel.sUnion_mem (ran_mem (wfRecGraph_mem
      (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM) hξM))
    have hFn : IsFunction (peel ξ) := by
      refine ⟨fun p hp => ?_, fun g W₁ W₂ h1 h2 => ?_⟩
      · rw [hPeelEq, ultPeelStep, ZFSet.mem_sep] at hp
        obtain ⟨_, g, _, _, W, _, rfl, _⟩ := hp
        exact ⟨g, W, rfl⟩
      · rw [hPeelEq, ultPeelStep, ZFSet.mem_sep] at h1 h2
        obtain ⟨h1prod, _, _, _, _, h1WP, hp1, hiff1⟩ := h1
        obtain ⟨h2prod, _, _, _, _, h2WP, hp2, hiff2⟩ := h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        have hW₁Sub := ((TransitiveModel.mem_powersetIn (ran_mem hprevM)).mp h1WP).2
        have hW₂Sub := ((TransitiveModel.mem_powersetIn (ran_mem hprevM)).mp h2WP).2
        ext w
        exact ⟨fun hw => (hiff2 w (hW₁Sub hw)).mpr ((hiff1 w (hW₁Sub hw)).mp hw),
               fun hw => (hiff1 w (hW₂Sub hw)).mpr ((hiff2 w (hW₂Sub hw)).mp hw)⟩
    have hDomSub : dom (peel ξ) ⊆ D := fun g hg => by
      obtain ⟨W, hgW⟩ := mem_dom.mp hg
      rw [hPeelEq, ultPeelStep, ZFSet.mem_sep] at hgW
      exact (ZFSet.pair_mem_prod.mp hgW.1).1
    have hMono : ∀ η ∈ ξ, peel η ⊆ peel ξ := fun η hη p hp => by
      have hηProps := ih η hη (TransitiveModel.trans hξM hη) (hξOrd.mem hη)
      obtain ⟨g, W, rfl⟩ := hηProps.1.1 p hp
      have hgDomη : g ∈ dom (peel η) := mem_dom.mpr ⟨W, hp⟩
      have hgD : g ∈ D := hηProps.2.1 hgDomη
      have hWEq : W = apply (peel η) g := (apply_eq_of_mem hηProps.1 hp).symm
      have hready : ∀ h ∈ D, ZFSet.pair h g ∈ R → h ∈ dom prev := fun h hhD hhg => by
        obtain ⟨ζ, hζη, hhζ⟩ := (hηProps.2.2.2 g hgDomη).1 h hhD hhg
        exact (hprevDom h).mpr ⟨ζ, hξOrd.isTransitive.mem_trans hζη hη, hhζ⟩
      have hWSub : W ⊆ ran prev := fun w hw => by
        obtain ⟨h, _, _, ζ, hζη, hhζ, rfl⟩ := ((hηProps.2.2.2 g hgDomη).2 w).mp (hWEq ▸ hw)
        have hζProps := ih ζ (hξOrd.isTransitive.mem_trans hζη hη)
          (TransitiveModel.trans hξM (hξOrd.isTransitive.mem_trans hζη hη))
          (hξOrd.mem (hξOrd.isTransitive.mem_trans hζη hη))
        exact mem_ran.mpr ⟨h, (hprevMem _).mpr ⟨ζ, hξOrd.isTransitive.mem_trans hζη hη,
          pair_apply_mem hζProps.1 hhζ⟩⟩
      have hWM : W ∈ M := TransitiveModel.trans (TransitiveModel.trans
        (wfRec_mem (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM)
          (TransitiveModel.trans hξM hη)) hp) (ZFSet.mem_pair.mpr (Or.inr rfl)) |> fun h =>
        TransitiveModel.trans h (ZFSet.mem_pair.mpr (Or.inr rfl))
      have hWP : W ∈ TransitiveModel.powersetIn M (ran prev) :=
        (TransitiveModel.mem_powersetIn (ran_mem hprevM)).mpr ⟨hWM, hWSub⟩
      rw [hPeelEq, ultPeelStep, ZFSet.mem_sep]
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hgD, hWP⟩, g, hgD, hready, W, hWP, rfl, fun w _ => ?_⟩
      rw [hWEq, (hηProps.2.2.2 g hgDomη).2 w]
      constructor
      · rintro ⟨h, _, hhg, ζ, hζη, hhζ, rfl⟩
        have hζξ := hξOrd.isTransitive.mem_trans hζη hη
        have hζFn := (ih ζ hζξ (TransitiveModel.trans hξM hζξ) (hξOrd.mem hζξ)).1
        exact ⟨h, (hprevDom h).mpr ⟨ζ, hζξ, hhζ⟩, hhg,
          (hprevMem _).mpr ⟨ζ, hζξ, pair_apply_mem hζFn hhζ⟩⟩
      · rintro ⟨h, hhDom, hhg, hhw⟩
        obtain ⟨ζ, hζξ, hhζ⟩ := (hprevDom h).mp hhDom
        have hhD : h ∈ D := (ih ζ hζξ (TransitiveModel.trans hξM hζξ) (hξOrd.mem hζξ)).2.1 hhζ
        obtain ⟨ζ', hζ'η, hhζ'⟩ := (hηProps.2.2.2 g hgDomη).1 h hhD hhg
        have hζ'ξ := hξOrd.isTransitive.mem_trans hζ'η hη
        have hζ'Fn := (ih ζ' hζ'ξ (TransitiveModel.trans hξM hζ'ξ) (hξOrd.mem hζ'ξ)).1
        have hwEq : w = apply (peel ζ') h :=
          hprevFn.2 h w (apply (peel ζ') h) hhw
            ((hprevMem _).mpr ⟨ζ', hζ'ξ, pair_apply_mem hζ'Fn hhζ'⟩)
        exact ⟨h, hhD, hhg, ζ', hζ'η, hhζ', hwEq⟩
    refine ⟨hFn, hDomSub, hMono, fun g hg => ?_⟩
    have hpg := pair_apply_mem hFn hg
    have hpg' : ZFSet.pair g (apply (peel ξ) g) ∈
        ultPeelStep M D R ξ (wfRecGraph (ultPeelStep M D R) ξ) := hPeelEq ▸ hpg
    rw [ultPeelStep, ZFSet.mem_sep] at hpg'
    obtain ⟨hprod, _, _, hready, _, _, hpEq, hWiff⟩ := hpg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    have hWSub := ((TransitiveModel.mem_powersetIn (ran_mem hprevM)).mp
      (ZFSet.pair_mem_prod.mp hprod).2).2
    refine ⟨fun h hhD hhg => (hprevDom h).mp (hready h hhD hhg), fun w => ?_⟩
    constructor
    · intro hw
      obtain ⟨h, hhDom, hhg, hhw⟩ := (hWiff w (hWSub hw)).mp hw
      obtain ⟨η, hηξ, hhη⟩ := (hprevDom h).mp hhDom
      have hηProps := ih η hηξ (TransitiveModel.trans hξM hηξ) (hξOrd.mem hηξ)
      have hwEq : w = apply (peel η) h :=
        hprevFn.2 h w (apply (peel η) h) hhw
          ((hprevMem _).mpr ⟨η, hηξ, pair_apply_mem hηProps.1 hhη⟩)
      exact ⟨h, hηProps.2.1 hhη, hhg, η, hηξ, hhη, hwEq⟩
    · rintro ⟨h, _, hhg, η, hηξ, hhη, rfl⟩
      have hηFn := (ih η hηξ (TransitiveModel.trans hξM hηξ) (hξOrd.mem hηξ)).1
      have hhw : ZFSet.pair h (apply (peel η) h) ∈ prev :=
        (hprevMem _).mpr ⟨η, hηξ, pair_apply_mem hηFn hhη⟩
      exact (hWiff _ (mem_ran.mpr ⟨h, hhw⟩)).mpr ⟨h, (hprevDom h).mpr ⟨η, hηξ, hhη⟩, hhg, hhw⟩

/-- The peeling recursion stabilizes before `δ = cardSuccIn M (D ∪ ω)`. -/
private theorem ultPeel_stabilizes {D R : ZFSet.{u}} (hDM : D ∈ M) (hRM : R ∈ M) :
    let peel := wfRec (ultPeelStep M D R)
    let δ := cardSuccIn M (D ∪ ZFSet.omega.{u})
    ∃ ξ₀ ∈ δ, dom (peel (insert ξ₀ ξ₀)) ⊆ dom (peel ξ₀) := by
  intro peel δ
  have hpeelM : ∀ ξ ∈ M, peel ξ ∈ M := fun _ hξ =>
    wfRec_mem (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM) hξ
  have hpeelDef : Definable2 M (fun ξ f => f = peel ξ) :=
    wfRec_definable (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM)
  have hDWM : D ∪ ZFSet.omega.{u} ∈ M := TransitiveModel.union_mem hDM TransitiveModel.omega_mem
  have hδM : δ ∈ M := cardSuccIn_mem hDWM
  have hδCard : IsCardinalIn M δ := isCardinalIn_cardSuccIn hDWM
  have hWδ : ZFSet.omega.{u} ⊆ δ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hδCard.1 with hlt | heq | hgt
    · exact hδCard.1.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exact (not_hasInjectionIn_cardSuccIn hDWM
        (hasInjectionIn_trans hδM TransitiveModel.omega_mem hDWM
          (hasInjectionIn_of_subset hδM (isOrdinal_omega.isTransitive _ hgt))
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun z hz =>
            ZFSet.mem_union.mpr (Or.inr hz)))).elim
  have hδLim : IsLimitOrdinal δ := isLimitOrdinal_of_isCardinalIn hδM hδCard hWδ
  by_contra hno
  push Not at hno
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hDM
  let inj := ZFSet.sep (fun p => ∃ ξ ∈ δ, ∃ g ∈ D, p = ZFSet.pair ξ g ∧
      g ∈ dom (peel (insert ξ ξ)) ∧ g ∉ dom (peel ξ) ∧
      ∃ η ∈ γ, ZFSet.pair η g ∈ e ∧
        ∀ ζ ∈ η, ∀ g' ∈ D, ZFSet.pair ζ g' ∈ e →
          ¬ (g' ∈ dom (peel (insert ξ ξ)) ∧ g' ∉ dom (peel ξ))) (ZFSet.prod δ D)
  have hinjM : inj ∈ M := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hDiffDef : DefinablePred M (fun ρ => ρ 0 ∈ dom (ρ 2) ∧ ρ 0 ∉ dom (ρ 1)) :=
      ((Delta0Pred.mem_dom hT hNe 0 2).and (Delta0Pred.mem_dom hT hNe 0 1).not).toDefinable
    have hInner := DefinablePred.bex_const hT hγM
      ((Delta0Pred.pair_mem_const hT hNe heM 0 1).toDefinable.and
        (DefinablePred.ball hT 0
          (DefinablePred.ball_const hT hDM
            ((Delta0Pred.pair_mem_const hT hNe heM 1 0).toDefinable.imp
              (hDiffDef.reindex (fun | 0 => 0 | 1 => 5 | 2 => 4 | n => n)).not))))
    have hG := DefinablePred.bex_const hT hDM
      ((Delta0Pred.isPair hT hNe 4 0 5).toDefinable.and
        ((hDiffDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).and hInner))
    have hP : Definable1 M (fun p => ∃ ξ ∈ δ, ∃ s ∈ M, s = insert ξ ξ ∧
        ∃ f₁ ∈ M, f₁ = peel ξ ∧ ∃ f₂ ∈ M, f₂ = peel s ∧
        ∃ g ∈ D, p = ZFSet.pair ξ g ∧ g ∈ dom f₂ ∧ g ∉ dom f₁ ∧
        ∃ η ∈ γ, ZFSet.pair η g ∈ e ∧
          ∀ ζ ∈ η, ∀ g' ∈ D, ZFSet.pair ζ g' ∈ e → ¬ (g' ∈ dom f₂ ∧ g' ∉ dom f₁)) :=
      (DefinablePred.bex_const hT hδM
        (DefinablePred.ex
          ((Delta0Pred.isSucc hT hNe 1 0).toDefinable.and
            (DefinablePred.ex
              ((hpeelDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                (DefinablePred.ex
                  ((hpeelDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and hG))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
    refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hδM hDM)
    refine exists_congr fun ξ => and_congr_right fun hξ => ?_
    have hξM := hT hδM hξ
    have hsM := TransitiveModel.insert_mem hξM hξM
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, _, _, rfl, g, hgD, hrest⟩
      exact ⟨g, hgD, hrest⟩
    · rintro ⟨g, hgD, hrest⟩
      exact ⟨insert ξ ξ, hsM, rfl, peel ξ, hpeelM ξ hξM, rfl,
        peel (insert ξ ξ), hpeelM _ hsM, rfl, g, hgD, hrest⟩
  have hinj : IsInjection δ D inj := by
    refine ⟨⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ g _ h1 h2 => ?_⟩
    · have hnotSub := hno ξ hξ
      have hex : ∃ g ∈ D, g ∈ dom (peel (insert ξ ξ)) ∧ g ∉ dom (peel ξ) := by
        by_contra hnone; push Not at hnone
        apply hnotSub; intro g hg
        have hgD := (ultPeel_props hDM hRM (TransitiveModel.trans hδM (hδLim.2.2 ξ hξ))
          (hδCard.1.mem (hδLim.2.2 ξ hξ))).2.1 hg
        exact hnone g hgD hg
      obtain ⟨g₀, hg₀D, hg₀2, hg₀1⟩ := hex
      obtain ⟨η₀, hη₀γ, hη₀g₀⟩ := heSurj g₀ hg₀D
      let E : Set Ordinal.{u} := { rk | ∃ η ∈ γ, rk = η.rank ∧ ∃ g ∈ D,
        ZFSet.pair η g ∈ e ∧ g ∈ dom (peel (insert ξ ξ)) ∧ g ∉ dom (peel ξ) }
      obtain ⟨η, hηγ, hηr, g, hgD, hηg, hg2, hg1⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) E
          ⟨η₀.rank, η₀, hη₀γ, rfl, g₀, hg₀D, hη₀g₀, hg₀2, hg₀1⟩
      have hMin : ∀ ζ ∈ η, ∀ g' ∈ D, ZFSet.pair ζ g' ∈ e →
          ¬ (g' ∈ dom (peel (insert ξ ξ)) ∧ g' ∉ dom (peel ξ)) :=
        fun ζ hζ g' hg' hζg' ⟨h2', h1'⟩ =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) E
            ⟨ζ, hγOrd.isTransitive.mem_trans hζ hηγ, rfl, g', hg', hζg', h2', h1'⟩
            (hηr ▸ ZFSet.rank_lt_of_mem hζ)
      refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hgD⟩,
        ξ, hξ, g, hgD, rfl, hg2, hg1, η, hηγ, hηg, hMin⟩, fun g₁ hg₁ => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hg₁2, hg₁1, η₁, hη₁γ, hη₁g₁, hMin₁⟩ := ZFSet.mem_sep.mp hg₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hg₁D : g₁ ∈ D := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hg₁)).2
      have hηEq : η₁ = η := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hη₁γ) (hγOrd.mem hηγ) with
          hlt | heq | hgt
        · exact (hMin η₁ hlt g₁ hg₁D hη₁g₁ ⟨hg₁2, hg₁1⟩).elim
        · exact heq
        · exact (hMin₁ η hgt g hgD hηg ⟨hg2, hg1⟩).elim
      subst hηEq
      exact (isFunction_of_isFunc heFunc).2 η₁ g₁ g hη₁g₁ hηg
    · obtain ⟨_, _, _, _, _, hp1, hg2_1, hg1_1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, hg2_2, hg1_2, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases ZFSet.IsOrdinal.mem_trichotomous (hδCard.1.mem hξ₁) (hδCard.1.mem hξ₂) with
        hlt | heq | hgt
      · exfalso
        have hsLe : insert ξ₁ ξ₁ ∈ ξ₂ ∨ insert ξ₁ ξ₁ = ξ₂ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hδCard.1.mem hξ₁))
              (hδCard.1.mem hξ₂) with h | h | h
          · exact Or.inl h
          · exact Or.inr h
          · rcases ZFSet.mem_insert_iff.mp h with rfl | h'
            · exact (ZFSet.mem_irrefl _ hlt).elim
            · exact (ZFSet.mem_irrefl _ ((hδCard.1.mem hξ₂).isTransitive.mem_trans h' hlt)).elim
        rcases hsLe with hlt' | hEq'
        · have hsub := (ultPeel_props hDM hRM (TransitiveModel.trans hδM hξ₂)
            (hδCard.1.mem hξ₂)).2.2.1 (insert ξ₁ ξ₁) hlt'
          obtain ⟨w, hgw⟩ := mem_dom.mp hg2_1
          exact hg1_2 (mem_dom.mpr ⟨w, hsub hgw⟩)
        · exact hg1_2 (hEq' ▸ hg2_1)
      · exact heq
      · exfalso
        have hsLe : insert ξ₂ ξ₂ ∈ ξ₁ ∨ insert ξ₂ ξ₂ = ξ₁ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hδCard.1.mem hξ₂))
              (hδCard.1.mem hξ₁) with h | h | h
          · exact Or.inl h
          · exact Or.inr h
          · rcases ZFSet.mem_insert_iff.mp h with rfl | h'
            · exact (ZFSet.mem_irrefl _ hgt).elim
            · exact (ZFSet.mem_irrefl _ ((hδCard.1.mem hξ₁).isTransitive.mem_trans h' hgt)).elim
        rcases hsLe with hlt' | hEq'
        · have hsub := (ultPeel_props hDM hRM (TransitiveModel.trans hδM hξ₁)
            (hδCard.1.mem hξ₁)).2.2.1 (insert ξ₂ ξ₂) hlt'
          obtain ⟨w, hgw⟩ := mem_dom.mp hg2_2
          exact hg1_1 (mem_dom.mpr ⟨w, hsub hgw⟩)
        · exact hg1_1 (hEq' ▸ hg2_2)
  exact not_hasInjectionIn_cardSuccIn hDWM (hasInjectionIn_trans hδM hDM hDWM ⟨inj, hinjM, hinj⟩
    (hasInjectionIn_of_subset hDM fun z hz => ZFSet.mem_union.mpr (Or.inl hz)))

/-- **Existence of Internal Collapse & Genuine Well-Foundedness on `D = funsIn M P V`**:
There exists an ordinal `δ ∈ M` such that the peeling recursion stabilizes before `δ` with full
domain `D`, yielding BOTH an internal Mostowski collapse `π ∈ M` satisfying `IsUltCollapseApprox`
AND genuine `WellFounded`ness of `ultRelOn P U D` in Lean. -/
theorem exists_ultCollapseApprox_and_wf {κ lam U V : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M) :
    let P := pKappaLambdaIn M κ lam
    let D := TransitiveModel.funsIn M P V
    (∃ π ∈ M, IsUltCollapseApprox P U D π) ∧
    WellFounded (fun h g : ZFSet.{u} => ZFSet.pair h g ∈ ultRelOn P U D) := by
  intro P D
  let R := ultRelOn P U D
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  have hRM := ultRelOn_mem hκM hlamM hU hVM
  let peel := wfRec (ultPeelStep M D R)
  have hpeelM : ∀ ξ ∈ M, peel ξ ∈ M := fun _ hξ =>
    wfRec_mem (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM) hξ
  let δ := cardSuccIn M (D ∪ ZFSet.omega.{u})
  have hDWM : D ∪ ZFSet.omega.{u} ∈ M := TransitiveModel.union_mem hDM TransitiveModel.omega_mem
  have hδM : δ ∈ M := cardSuccIn_mem hDWM
  have hδCard : IsCardinalIn M δ := isCardinalIn_cardSuccIn hDWM
  obtain ⟨ξ₀, hξ₀δ, hξ₀Stab⟩ := ultPeel_stabilizes (M := M) hDM hRM
  have hξ₀M := TransitiveModel.trans hδM hξ₀δ
  have hξ₀Ord := hδCard.1.mem hξ₀δ
  -- Prove `dom (peel ξ₀) = D` using `exists_minimal_ultRelOn`!
  have hDomFull : dom (peel ξ₀) = D := by
    have hProps := ultPeel_props hDM hRM hξ₀M hξ₀Ord
    refine ZFSet.ext fun g => ⟨fun hg => hProps.2.1 hg, fun hgD => ?_⟩
    by_contra hnot
    let X := D \ dom (peel ξ₀)
    have hXM : X ∈ M := TransitiveModel.sdiff_mem hDM (dom_mem (hpeelM ξ₀ hξ₀M))
    have hgX : g ∈ X := ZFSet.mem_sdiff.mpr ⟨hgD, hnot⟩
    obtain ⟨gmin, hgminX, hmin⟩ := exists_minimal_ultRelOn hκM hWκ hlamM hU hVM hXM
      (fun z hz => (ZFSet.mem_sdiff.mp hz).1) hgX
    have hgminD : gmin ∈ D := (ZFSet.mem_sdiff.mp hgminX).1
    have hgminNot : gmin ∉ dom (peel ξ₀) := (ZFSet.mem_sdiff.mp hgminX).2
    have hprevM : ZFSet.sUnion (ran (wfRecGraph (ultPeelStep M D R) (insert ξ₀ ξ₀))) ∈ M :=
      TransitiveModel.sUnion_mem (ran_mem (wfRecGraph_mem
        (fun _ _ _ hr => ultPeelStep_mem hDM hRM hr) (definable3_ultPeelStep hDM hRM)
        (TransitiveModel.insert_mem hξ₀M hξ₀M)))
    set prev := ZFSet.sUnion (ran (wfRecGraph (ultPeelStep M D R) (insert ξ₀ ξ₀)))
    have hSubPrev : peel ξ₀ ⊆ prev := fun p hp =>
      ZFSet.mem_sUnion.mpr ⟨peel ξ₀, mem_ran.mpr ⟨ξ₀,
        mem_wfRecGraph.mpr ⟨ξ₀, ZFSet.mem_insert ξ₀ ξ₀, rfl⟩⟩, hp⟩
    have hready : ∀ h ∈ D, ZFSet.pair h gmin ∈ R → h ∈ dom prev := fun h hhD hhg => by
      have hhDom : h ∈ dom (peel ξ₀) := by
        by_contra hnot'
        exact hmin h (ZFSet.mem_sdiff.mpr ⟨hhD, hnot'⟩) hhg
      obtain ⟨w, hhw⟩ := mem_dom.mp hhDom
      exact mem_dom.mpr ⟨w, hSubPrev hhw⟩
    let W := ZFSet.sep (fun w =>
        ∃ h ∈ dom prev, ZFSet.pair h gmin ∈ R ∧ ZFSet.pair h w ∈ prev) (ran prev)
    have hWM : W ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ h ∈ dom (ρ 1), ZFSet.pair h (ρ 2) ∈ ρ 3 ∧ ZFSet.pair h (ρ 0) ∈ ρ 1) :=
        PureDelta0.bex_dom 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 2))
      have hD1 := hRaw.toDefinable1 (M := M) [prev, gmin, R] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hprevM
        · exact TransitiveModel.trans hDM hgminD
        · exact hRM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (ran_mem hprevM)
    have hWP : W ∈ TransitiveModel.powersetIn M (ran prev) :=
      (TransitiveModel.mem_powersetIn (ran_mem hprevM)).mpr ⟨hWM, ZFSet.sep_subset⟩
    have hmemSucc : ZFSet.pair gmin W ∈ peel (insert ξ₀ ξ₀) := by
      rw [show peel (insert ξ₀ ξ₀) = ultPeelStep M D R (insert ξ₀ ξ₀)
        (wfRecGraph (ultPeelStep M D R) (insert ξ₀ ξ₀)) from wfRec_eq _ _]
      unfold ultPeelStep
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hgminD, hWP⟩,
        gmin, hgminD, hready, W, hWP, rfl, fun w hw => ?_⟩
      have hw' : w ∈ ran prev := hw
      simp only [W, ZFSet.mem_sep, hw', true_and]; rfl
    exact hgminNot (hξ₀Stab (mem_dom.mpr ⟨W, hmemSucc⟩))
  -- 1. `peel ξ₀` satisfies `IsUltCollapseApprox P U D (peel ξ₀)`!
  have hProps := ultPeel_props hDM hRM hξ₀M hξ₀Ord
  have hApprox : IsUltCollapseApprox P U D (peel ξ₀) := by
    refine ⟨hProps.1, hDomFull, fun g hgD w => ?_⟩
    rw [(hProps.2.2.2 g (hDomFull.symm ▸ hgD)).2 w]
    constructor
    · rintro ⟨h, hhD, hhg, η, hηξ₀, hhη, rfl⟩
      have hηProps := ultPeel_props hDM hRM (TransitiveModel.trans hξ₀M hηξ₀) (hξ₀Ord.mem hηξ₀)
      have hsub := hProps.2.2.1 η hηξ₀
      have heq : apply (peel η) h = apply (peel ξ₀) h :=
        (apply_eq_of_mem hProps.1 (hsub (pair_apply_mem hηProps.1 hhη))).symm
      exact ⟨h, hhD, (pair_mem_ultRelOn.mp hhg).2.2, heq⟩
    · rintro ⟨h, hhD, hMemU, rfl⟩
      have hhg : ZFSet.pair h g ∈ R := pair_mem_ultRelOn.mpr ⟨hhD, hgD, hMemU⟩
      obtain ⟨η, hηξ₀, hhη⟩ := (hProps.2.2.2 g (hDomFull.symm ▸ hgD)).1 h hhD hhg
      have hηProps := ultPeel_props hDM hRM (TransitiveModel.trans hξ₀M hηξ₀) (hξ₀Ord.mem hηξ₀)
      have hsub := hProps.2.2.1 η hηξ₀
      have heq : apply (peel ξ₀) h = apply (peel η) h :=
        apply_eq_of_mem hProps.1 (hsub (pair_apply_mem hηProps.1 hhη))
      exact ⟨h, hhD, hhg, η, hηξ₀, hhη, heq⟩
  -- 2. Well-foundedness of `R` via rank into `Ordinal.{u}`!
  have hWF : WellFounded (fun h g : ZFSet.{u} => ZFSet.pair h g ∈ R) := by
    classical
    let rk : ZFSet.{u} → Ordinal.{u} := fun g =>
      if hg : g ∈ D then
        WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
          { o | ∃ ξ ∈ insert ξ₀ ξ₀, o = ξ.rank ∧ g ∈ dom (peel ξ) }
          ⟨ξ₀.rank, ξ₀, ZFSet.mem_insert ξ₀ ξ₀, rfl, hDomFull.symm ▸ hg⟩
      else 0
    refine Subrelation.wf (r := InvImage (· < ·) rk) (fun {h g} hhg => ?_)
      (InvImage.wf rk wellFounded_lt)
    have hhD : h ∈ D := (pair_mem_ultRelOn.mp hhg).1
    have hgD : g ∈ D := (pair_mem_ultRelOn.mp hhg).2.1
    change rk h < rk g
    simp only [rk, hhD, hgD, ↓reduceDIte]
    obtain ⟨ξ, hξs, hξr, hgξ⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u}))
      { o | ∃ ξ ∈ insert ξ₀ ξ₀, o = ξ.rank ∧ g ∈ dom (peel ξ) }
      ⟨ξ₀.rank, ξ₀, ZFSet.mem_insert ξ₀ ξ₀, rfl, hDomFull.symm ▸ hgD⟩
    have hξM := TransitiveModel.trans (TransitiveModel.insert_mem hξ₀M hξ₀M) hξs
    have hξOrd := (ZFSet.isOrdinal_succ hξ₀Ord).mem hξs
    obtain ⟨η, hηξ, hhη⟩ := (ultPeel_props hDM hRM hξM hξOrd).2.2.2 g hgξ |>.1 h hhD hhg
    have hηs : η ∈ insert ξ₀ ξ₀ := (ZFSet.isOrdinal_succ hξ₀Ord).isTransitive.mem_trans hηξ hξs
    have hle : WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
        { o | ∃ ξ ∈ insert ξ₀ ξ₀, o = ξ.rank ∧ h ∈ dom (peel ξ) }
        ⟨ξ₀.rank, ξ₀, ZFSet.mem_insert ξ₀ ξ₀, rfl, hDomFull.symm ▸ hhD⟩ ≤ η.rank :=
      not_lt.mp (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u}))
        { o | ∃ ξ ∈ insert ξ₀ ξ₀, o = ξ.rank ∧ h ∈ dom (peel ξ) } ⟨η, hηs, rfl, hhη⟩)
    exact lt_of_le_of_lt hle (hξr ▸ ZFSet.rank_lt_of_mem hηξ)
  exact ⟨⟨peel ξ₀, hpeelM ξ₀ hξ₀M, hApprox⟩, hWF⟩

/-- Uniqueness of `IsUltCollapseApprox`: any two functions satisfying the collapse equation on
`D = funsIn M P V` are equal. -/
theorem isUltCollapseApprox_unique {κ lam U V π₁ π₂ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M)
    (h₁ : IsUltCollapseApprox (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) π₁)
    (h₂ : IsUltCollapseApprox (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) π₂) :
    π₁ = π₂ := by
  let P := pKappaLambdaIn M κ lam
  let D := TransitiveModel.funsIn M P V
  have hWF := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).2
  have hAppEq : ∀ g, g ∈ D → apply π₁ g = apply π₂ g := fun g => by
    induction g using hWF.induction with
    | h g ih =>
      intro hgD
      ext w
      rw [h₁.2.2 g hgD w, h₂.2.2 g hgD w]
      refine exists_congr fun h => and_congr_right fun hhD => and_congr_right fun hMemU => ?_
      rw [ih h (pair_mem_ultRelOn.mpr ⟨hhD, hgD, hMemU⟩) hhD]
  ext p
  constructor
  · intro hp
    obtain ⟨g, w, rfl⟩ := h₁.1.1 p hp
    have hgD : g ∈ D := by
      change g ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V
      rw [← h₁.2.1]; exact mem_dom.mpr ⟨w, hp⟩
    have hw : w = apply π₁ g := (apply_eq_of_mem h₁.1 hp).symm
    rw [hw, hAppEq g hgD]
    exact pair_apply_mem h₂.1 (by rw [h₂.2.1]; exact hgD)
  · intro hp
    obtain ⟨g, w, rfl⟩ := h₂.1.1 p hp
    have hgD : g ∈ D := by
      change g ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V
      rw [← h₂.2.1]; exact mem_dom.mpr ⟨w, hp⟩
    have hw : w = apply π₂ g := (apply_eq_of_mem h₂.1 hp).symm
    rw [hw, ← hAppEq g hgD]
    exact pair_apply_mem h₁.1 (by rw [h₁.2.1]; exact hgD)

/-- Modify a function `h : P → M` to take values in `V` (setting values outside `A` to `∅`),
preserving its `=_U`-class when `A ∈ U` and `h(x) ∈ V` for `x ∈ A`. -/
private theorem exists_funsIn_equiv_of_mem_range {κ lam U V : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hVM : V ∈ M)
    (h0V : (∅ : ZFSet.{u}) ∈ V) (h : UltFun M κ lam) {A : ZFSet.{u}} (hAU : A ∈ U)
    (hInV : ∀ x ∈ A, apply h.val x ∈ V) :
    ∃ h' : UltFun M κ lam, h'.val ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V ∧
      (ultSetoid M hκM hlamM hU).r h' h := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hAM := (hU.mem_subset_pKappaLambda hκM hlamM hAU).1
  let h' := ZFSet.sep (fun p => ∃ x ∈ P, ∃ y ∈ V, p = ZFSet.pair x y ∧
      ((x ∈ A ∧ ZFSet.pair x y ∈ h.val) ∨ (x ∉ A ∧ y = ∅))) (ZFSet.prod P V)
  have hh'M : h' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=P, 2=V, 3=A, 4=h`
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          ((x ∈ ρ 3 ∧ ZFSet.pair x y ∈ ρ 4) ∨ (x ∉ ρ 3 ∧ y = ∅))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (((PureDelta0.mem 1 5).and (PureDelta0.pair_mem 1 0 6)).or
            ((PureDelta0.mem 1 5).not.and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [P, V, A, h.val] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hPM
      · exact hVM
      · exact hAM
      · exact h.property.1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hPM hVM)
  have hh'Func : ZFSet.IsFunc P V h' := by
    refine ⟨ZFSet.sep_subset, fun x hxP => ?_⟩
    by_cases hxA : x ∈ A
    · refine ⟨apply h.val x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hInV x hxA⟩,
        x, hxP, apply h.val x, hInV x hxA, rfl, Or.inl ⟨hxA,
          pair_apply_mem h.property.2.1 (h.property.2.2.symm ▸ hxP)⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, _, _, hp, ⟨_, hxy⟩ | ⟨hnot, _⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (apply_eq_of_mem h.property.2.1 hxy).symm
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (hnot hxA).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, h0V⟩,
        x, hxP, ∅, h0V, rfl, Or.inr ⟨hxA, rfl⟩⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, _, _, hp, ⟨hxA', _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hy
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (hxA hxA').elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rfl
  let hf' : UltFun M κ lam := ⟨h', hh'M, isFunction_of_isFunc hh'Func, dom_eq_of_isFunc hh'Func⟩
  refine ⟨hf', (TransitiveModel.mem_funsIn hPM hVM).mpr ⟨hh'M, hh'Func⟩, ?_⟩
  refine hU.mem_of_superset hκM hlamM hAU
    (ultEqSet_mem hκM hlamM hf'.property.1 hf'.property.2.1 hf'.property.2.2
      h.property.1 h.property.2.1 h.property.2.2) ZFSet.sep_subset fun x hxA => ?_
  have hxP := (hU.mem_subset_pKappaLambda hκM hlamM hAU).2 hxA
  refine ZFSet.mem_sep.mpr ⟨hxP, ?_⟩
  have hxP' : x ∈ P := hxP
  exact apply_eq_of_mem hf'.property.2.1
    (show ZFSet.pair x (apply h.val x) ∈ h' from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hxP', hInV x hxA⟩, x, hxP', apply h.val x, hInV x hxA, rfl,
      Or.inl ⟨hxA, pair_apply_mem h.property.2.1 (by rw [h.property.2.2]; exact hxP)⟩⟩)

/-- **Genuine Well-Foundedness of the Ultrapower Membership Relation `ultMem`** for any
`[TransitiveModel M]` (including countable transitive models). -/
theorem wf_ultMem {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    WellFounded (ultMem hκM hlamM hU) := by
  refine ⟨fun q => ?_⟩
  induction q using Quotient.inductionOn with
  | _ g =>
    let α := insert (ran g.val).rank.toZFSet (ran g.val).rank.toZFSet
    have hαM : α ∈ M :=
      TransitiveModel.insert_mem (rank_toZFSet_mem (ran_mem g.property.1))
        (rank_toZFSet_mem (ran_mem g.property.1))
    have hαOrd : ZFSet.IsOrdinal α := ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)
    let V := vStageIn M α
    have hVM : V ∈ M := vStageIn_mem hαM
    have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hαM hαOrd).mpr
      ⟨TransitiveModel.empty_mem M, by
        rw [ZFSet.rank_empty]
        have hpos : (∅ : ZFSet.{u}) ∈ α := by
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | h | h
          · exact h
          · exfalso
            have hmem : (ran g.val).rank.toZFSet ∈ α := ZFSet.mem_insert _ _
            rw [← h] at hmem
            exact ZFSet.notMem_empty _ hmem
          · exact (ZFSet.notMem_empty _ h).elim
        exact ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem hpos⟩
    have hVTrans : V.IsTransitive := fun a ha b hba => by
      obtain ⟨haM, hark⟩ := (mem_vStageIn_iff hαM hαOrd).mp ha
      exact (mem_vStageIn_iff hαM hαOrd).mpr
        ⟨TransitiveModel.trans haM hba, (ZFSet.rank_lt_of_mem hba).trans hark⟩
    let P := pKappaLambdaIn M κ lam
    let D := TransitiveModel.funsIn M P V
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    have hWF := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).2
    have hAccD : ∀ f : ZFSet.{u}, ∀ hf : f ∈ D,
        Acc (ultMem hκM hlamM hU) (Quotient.mk (ultSetoid M hκM hlamM hU)
          ⟨f, ((TransitiveModel.mem_funsIn hPM hVM).mp hf).1,
            isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hf).2,
            dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hf).2⟩) := fun f => by
      induction f using hWF.induction with
      | h f ih =>
        intro hfD
        refine Acc.intro _ fun q' hq' => ?_
        induction q' using Quotient.inductionOn with
        | _ h =>
          have hAU : ultMemSet M κ lam h.val f ∈ U := hq'
          have hfF := ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).2
          have hInV : ∀ x ∈ ultMemSet M κ lam h.val f, apply h.val x ∈ V := fun x hx =>
            hVTrans (apply f x) (apply_mem_codomain hfF (ZFSet.mem_sep.mp hx).1)
              (ZFSet.mem_sep.mp hx).2
          obtain ⟨h', hh'D, hh'Eq⟩ :=
            exists_funsIn_equiv_of_mem_range hκM hlamM hU hVM h0V h hAU hInV
          have hQuotEq : Quotient.mk (ultSetoid M hκM hlamM hU) h =
              Quotient.mk (ultSetoid M hκM hlamM hU)
                ⟨h'.val, ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).1,
                  isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).2,
                  dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).2⟩ :=
            (Quotient.sound hh'Eq).symm
          rw [hQuotEq]
          rw [hQuotEq] at hq'
          exact ih h'.val (pair_mem_ultRelOn.mpr ⟨hh'D, hfD, hq'⟩) hh'D
    have hgD : g.val ∈ D := (TransitiveModel.mem_funsIn hPM hVM).mpr ⟨g.property.1,
      ⟨fun p hp => by
        obtain ⟨x, y, rfl⟩ := g.property.2.1.1 p hp
        have hxP : x ∈ P := by
          change x ∈ pKappaLambdaIn M κ lam
          rw [← g.property.2.2]; exact mem_dom.mpr ⟨y, hp⟩
        have hyRan : y ∈ ran g.val := mem_ran.mpr ⟨x, hp⟩
        have hyrk : y.rank < α.rank := by
          have h1 : y.rank < (ran g.val).rank := ZFSet.rank_lt_of_mem hyRan
          have h2 : (ran g.val).rank < α.rank := by
            have := ZFSet.rank_lt_of_mem (ZFSet.mem_insert (ran g.val).rank.toZFSet
              (ran g.val).rank.toZFSet)
            rwa [Ordinal.rank_toZFSet] at this
          exact h1.trans h2
        exact ZFSet.pair_mem_prod.mpr ⟨hxP, (mem_vStageIn_iff hαM hαOrd).mpr
          ⟨TransitiveModel.trans (ran_mem g.property.1) hyRan, hyrk⟩⟩,
       fun x hxP => ⟨apply g.val x, pair_apply_mem g.property.2.1
         (by rw [g.property.2.2]; exact hxP),
         fun y hy => (apply_eq_of_mem g.property.2.1 hy).symm⟩⟩⟩
    exact hAccD g.val hgD

/-! ### Łoś's Theorem on `UltQuot` -/

/-- Tarski satisfaction of a `ZFFormula` in the pre-collapsed ultrapower `(UltQuot, ultMem)`. -/
def RealizeQ {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    ZFFormula → (ℕ → UltQuot M hκM hlamM hU) → Prop
  | .mem i j, ρ => ultMem hκM hlamM hU (ρ i) (ρ j)
  | .eq i j, ρ => ρ i = ρ j
  | .not φ, ρ => ¬ RealizeQ hκM hlamM hU φ ρ
  | .and φ ψ, ρ => RealizeQ hκM hlamM hU φ ρ ∧ RealizeQ hκM hlamM hU ψ ρ
  | .ex φ, ρ => ∃ q : UltQuot M hκM hlamM hU,
      RealizeQ hκM hlamM hU φ (fun | 0 => q | n + 1 => ρ n)

/-- Definability of `y = apply c x` for a fixed constant `c ∈ M`. -/
private theorem definable2_apply_const {c : ZFSet.{u}} (hcM : c ∈ M) :
    Definable2 M (fun x y => y = apply c x) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : DefinablePred M (fun ρ =>
      (∀ z ∈ ρ 1, ∃ b ∈ ran c, ZFSet.pair (ρ 0) b ∈ c ∧ z ∈ b) ∧
      (∀ b ∈ ran c, ZFSet.pair (ρ 0) b ∈ c → b ⊆ ρ 1)) :=
    ((Delta0Pred.ball hT 1
      (Delta0Pred.bex_const hT (ran_mem hcM)
        ((Delta0Pred.pair_mem_const hT hNe hcM 2 0).and (Delta0Pred.mem hNe 1 0)))).and
      (Delta0Pred.ball_const hT (ran_mem hcM)
        ((Delta0Pred.pair_mem_const hT hNe hcM 1 0).imp
          (Delta0Pred.subset hT hNe 0 2)))).toDefinable
  refine hDef.of_iff fun ρ _ => ?_
  unfold apply
  constructor
  · rintro ⟨h1, h2⟩
    ext z; rw [ZFSet.mem_sUnion]
    constructor
    · intro hz; obtain ⟨b, hbr, hpb, hzb⟩ := h1 z hz
      exact ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hpb⟩, hzb⟩
    · rintro ⟨b, hb, hzb⟩; obtain ⟨hbr, hpb⟩ := ZFSet.mem_sep.mp hb
      exact h2 b hbr hpb hzb
  · intro heq; rw [heq]
    refine ⟨fun z hz => ?_, fun b hbr hpb z hzb =>
      ZFSet.mem_sUnion.mpr ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hpb⟩, hzb⟩⟩
    obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨hbr, hpb⟩ := ZFSet.mem_sep.mp hb
    exact ⟨b, hbr, hpb, hzb⟩

/-- For any formula `φ`, `n : ℕ`, and sequence `G : ℕ → ZFSet.{u}` in `M`, the predicate
`Realize M φ (fun k => if k < n then τ k else apply (G (k - n)) (τ n))` is `DefinablePred M`. -/
private theorem definable_realize_apply (φ : ZFFormula) :
    ∀ (n : ℕ) (G : ℕ → ZFSet.{u}), (∀ i, G i ∈ M) →
      DefinablePred M (fun τ =>
        Realize M φ (fun k => if k < n then τ k else apply (G (k - n)) (τ n))) := by
  have hNe := TransitiveModel.nonempty (M := M)
  have hTerm (n : ℕ) (G : ℕ → ZFSet.{u}) (hG : ∀ i, G i ∈ M) (k : ℕ) :
      DefinablePred M (fun τ =>
        τ 0 = if k < n then τ (k + 1) else apply (G (k - n)) (τ (n + 1))) := by
    by_cases hk : k < n
    · simp only [hk, ↓reduceIte]
      exact (Delta0Pred.eq hNe 0 (k + 1)).toDefinable
    · simp only [hk, ↓reduceIte]
      exact (definable2_apply_const (hG (k - n))).reindex (fun | 0 => n + 1 | 1 => 0 | m => m)
  induction φ with
  | mem i j =>
    intro n G hG
    have hD : DefinablePred M (fun τ =>
        ∃ u ∈ M, u = (if i < n then τ i else apply (G (i - n)) (τ n)) ∧
        ∃ v ∈ M, v = (if j < n then τ j else apply (G (j - n)) (τ n)) ∧ u ∈ v) :=
      DefinablePred.ex ((hTerm n G hG i).and
        (DefinablePred.ex (((hTerm n G hG j).reindex (fun | 0 => 0 | m + 1 => m + 2)).and
          (Delta0Pred.mem hNe 1 0).toDefinable)))
    refine hD.of_iff fun τ hτ => ?_
    simp only [realize_mem]
    constructor
    · rintro ⟨u, _, rfl, v, _, rfl, huv⟩; exact huv
    · intro hmem
      have huM : (if i < n then τ i else apply (G (i - n)) (τ n)) ∈ M := by
        split_ifs
        · exact hτ i
        · exact apply_mem (hG _) (hτ n)
      have hvM : (if j < n then τ j else apply (G (j - n)) (τ n)) ∈ M := by
        split_ifs
        · exact hτ j
        · exact apply_mem (hG _) (hτ n)
      exact ⟨_, huM, rfl, _, hvM, rfl, hmem⟩
  | eq i j =>
    intro n G hG
    have hD : DefinablePred M (fun τ =>
        ∃ u ∈ M, u = (if i < n then τ i else apply (G (i - n)) (τ n)) ∧
        ∃ v ∈ M, v = (if j < n then τ j else apply (G (j - n)) (τ n)) ∧ u = v) :=
      DefinablePred.ex ((hTerm n G hG i).and
        (DefinablePred.ex (((hTerm n G hG j).reindex (fun | 0 => 0 | m + 1 => m + 2)).and
          (Delta0Pred.eq hNe 1 0).toDefinable)))
    refine hD.of_iff fun τ hτ => ?_
    simp only [realize_eq]
    constructor
    · rintro ⟨u, _, rfl, v, _, rfl, huv⟩; exact huv
    · intro heq
      have huM : (if i < n then τ i else apply (G (i - n)) (τ n)) ∈ M := by
        split_ifs
        · exact hτ i
        · exact apply_mem (hG _) (hτ n)
      have hvM : (if j < n then τ j else apply (G (j - n)) (τ n)) ∈ M := by
        split_ifs
        · exact hτ j
        · exact apply_mem (hG _) (hτ n)
      exact ⟨_, huM, rfl, _, hvM, rfl, heq⟩
  | not φ ih =>
    intro n G hG
    exact (ih n G hG).not
  | and φ ψ ih₁ ih₂ =>
    intro n G hG
    exact (ih₁ n G hG).and (ih₂ n G hG)
  | ex φ ih =>
    intro n G hG
    refine (ih (n + 1) G hG).ex.of_iff fun τ _ => ?_
    simp only [realize_ex]
    refine exists_congr fun y => and_congr_right fun _ => realize_congr fun k _ => ?_
    cases k with
    | zero => simp only [lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le, ↓reduceIte,
        envCons_zero]
    | succ k =>
      simp only [envCons_succ, Nat.add_lt_add_iff_right, Nat.add_sub_add_right]

/-- **Łoś's Theorem** for `(UltQuot, ultMem)`: a formula holds in the ultrapower iff the set of
coordinates where it holds in `M` belongs to `U`. -/
theorem los_theorem {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → UltFun M κ lam) :
    RealizeQ hκM hlamM hU φ (fun i => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ i)) ↔
      ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x))
        (pKappaLambdaIn M κ lam) ∈ U := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hSepMem : ∀ (ψ : ZFFormula) (σ : ℕ → UltFun M κ lam),
      ZFSet.sep (fun x => Realize M ψ (fun i => apply (σ i).val x)) P ∈ M := fun ψ σ => by
    have hD := definable_realize_apply (M := M) ψ 0 (fun i => (σ i).val) (fun i => (σ i).property.1)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]) hPM
  induction φ generalizing ρ with
  | mem i j => rfl
  | eq i j =>
    change Quotient.mk (ultSetoid M hκM hlamM hU) (ρ i) =
      Quotient.mk (ultSetoid M hκM hlamM hU) (ρ j) ↔ _
    exact Quotient.eq (r := ultSetoid M hκM hlamM hU)
  | not φ ih =>
    have hSdiff : ZFSet.sep (fun x => Realize M (.not φ) (fun i => apply (ρ i).val x)) P =
        P \ ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x)) P := by
      ext x; simp only [ZFSet.mem_sep, ZFSet.mem_sdiff, realize_not]; tauto
    rw [RealizeQ, hSdiff, hU.sdiff_mem_iff hκM hlamM (hSepMem φ ρ) ZFSet.sep_subset]
    exact not_congr (ih ρ)
  | and φ ψ ih₁ ih₂ =>
    have hInter : ZFSet.sep (fun x => Realize M (.and φ ψ) (fun i => apply (ρ i).val x)) P =
        ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x)) P ∩
        ZFSet.sep (fun x => Realize M ψ (fun i => apply (ρ i).val x)) P := by
      ext x; simp only [ZFSet.mem_sep, ZFSet.mem_inter, realize_and]; tauto
    rw [RealizeQ, hInter]
    refine (and_congr (ih₁ ρ) (ih₂ ρ)).trans ?_
    exact ⟨fun ⟨h1, h2⟩ => hU.inter_mem _ h1 _ h2, fun h12 =>
      ⟨hU.mem_of_superset hκM hlamM h12 (hSepMem φ ρ) ZFSet.sep_subset
         (fun _ h => (ZFSet.mem_inter.mp h).1),
       hU.mem_of_superset hκM hlamM h12 (hSepMem ψ ρ) ZFSet.sep_subset
         (fun _ h => (ZFSet.mem_inter.mp h).2)⟩⟩
  | ex φ ih =>
    rw [RealizeQ]
    constructor
    · rintro ⟨q, hq⟩
      induction q using Quotient.inductionOn with
      | _ g =>
        let ρ' : ℕ → UltFun M κ lam := fun | 0 => g | n + 1 => ρ n
        have hcomp : (fun i => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ' i)) =
            (fun | 0 => Quotient.mk (ultSetoid M hκM hlamM hU) g
                 | n + 1 => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ n)) := by
          funext i; cases i <;> rfl
        have hq' := (ih ρ').mp (hcomp ▸ hq)
        refine hU.mem_of_superset hκM hlamM hq' (hSepMem (.ex φ) ρ) ZFSet.sep_subset
          fun x hx => ?_
        obtain ⟨hxP, hxφ⟩ := ZFSet.mem_sep.mp hx
        refine ZFSet.mem_sep.mpr ⟨hxP, apply g.val x,
          apply_mem g.property.1 (TransitiveModel.trans hPM hxP), ?_⟩
        refine (realize_congr fun k _ => ?_).mp hxφ
        cases k <;> rfl
    · intro hExU
      let A := ZFSet.sep (fun x => Realize M (.ex φ) (fun i => apply (ρ i).val x)) P
      have hAM : A ∈ M := hSepMem (.ex φ) ρ
      -- Use Collection + Choice in `M` to pick a witness `g(x)` for each `x ∈ A`!
      have hQDef : Definable2 M
          (fun x y => Realize M φ (envCons y (fun i => apply (ρ i).val x))) := by
        have hD := definable_realize_apply (M := M) φ 1 (fun i => (ρ i).val)
          (fun i => (ρ i).property.1)
        refine (hD.reindex (fun | 0 => 1 | 1 => 0 | n => n)).of_iff fun τ _ => ?_
        refine realize_congr fun k _ => ?_
        cases k with
        | zero => simp only [Order.lt_one_iff, ↓reduceIte, Function.comp_apply, envCons_zero]
        | succ k => simp only [Order.lt_one_iff, Nat.add_eq_zero_iff, one_ne_zero, and_false,
            ↓reduceIte, add_tsub_cancel_right, Function.comp_apply, envCons_succ]
      have hColHex : ∀ x ∈ A, ∃ y ∈ M,
          Realize M φ (envCons y (fun i => apply (ρ i).val x)) := fun x hx =>
        (ZFSet.mem_sep.mp hx).2
      obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hQDef hAM hColHex
      let B' := insert ∅ B
      have hB'M : B' ∈ M := TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hBM
      obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hBM
      let g := ZFSet.sep (fun p => ∃ x ∈ P, ∃ y ∈ B', p = ZFSet.pair x y ∧
          ((x ∈ A ∧ ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧
              Realize M φ (envCons y (fun i => apply (ρ i).val x)) ∧
              ∀ η ∈ ξ, ∀ y' ∈ B, ZFSet.pair η y' ∈ e →
                ¬ Realize M φ (envCons y' (fun i => apply (ρ i).val x))) ∨
           (x ∉ A ∧ y = ∅))) (ZFSet.prod P B')
      have hgM : g ∈ M := by
        have hT := TransitiveModel.trans (M := M)
        have hNe := TransitiveModel.nonempty (M := M)
        have hMin : DefinablePred M (fun τ =>
            -- `0=ξ, 1=y, 2=x, 3=p`
            ZFSet.pair (τ 0) (τ 1) ∈ e ∧
            Realize M φ (envCons (τ 1) (fun i => apply (ρ i).val (τ 2))) ∧
            ∀ η ∈ τ 0, ∀ y' ∈ B, ZFSet.pair η y' ∈ e →
              ¬ Realize M φ (envCons y' (fun i => apply (ρ i).val (τ 2)))) :=
          (Delta0Pred.pair_mem_const hT hNe heM 0 1).toDefinable.and
            ((hQDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (DefinablePred.ball hT 0
                (DefinablePred.ball_const hT hBM
                  ((Delta0Pred.pair_mem_const hT hNe heM 1 0).toDefinable.imp
                    (hQDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))
        have hP1 : Definable1 M (fun p => ∃ x ∈ P, ∃ y ∈ B', p = ZFSet.pair x y ∧
            ((x ∈ A ∧ ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧
                Realize M φ (envCons y (fun i => apply (ρ i).val x)) ∧
                ∀ η ∈ ξ, ∀ y' ∈ B, ZFSet.pair η y' ∈ e →
                  ¬ Realize M φ (envCons y' (fun i => apply (ρ i).val x))) ∨
             (x ∉ A ∧ y = ∅))) :=
          (DefinablePred.bex_const hT hPM
            (DefinablePred.bex_const hT hB'M
              ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
                (((Delta0Pred.mem_const hAM 1).toDefinable.and
                  (DefinablePred.bex_const hT hγM hMin)).or
                  (((Delta0Pred.mem_const hAM 1).not.and
                    (Delta0Pred.isEmpty hT hNe 0)).toDefinable))))).of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]; rfl
        exact TransitiveModel.sep_mem_of_definable hP1 (TransitiveModel.prod_mem hPM hB'M)
      have hgFunc : ZFSet.IsFunc P B' g := by
        refine ⟨ZFSet.sep_subset, fun x hxP => ?_⟩
        by_cases hxA : x ∈ A
        · obtain ⟨y₀, hy₀B, hy₀φ⟩ := hB x hxA
          obtain ⟨ξ₀, hξ₀γ, hξ₀y₀⟩ := heSurj y₀ hy₀B
          let E : Set Ordinal.{u} := { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ y ∈ B,
            ZFSet.pair ξ y ∈ e ∧ Realize M φ (envCons y (fun i => apply (ρ i).val x)) }
          obtain ⟨ξ, hξγ, hξr, y, hyB, hξy, hyφ⟩ :=
            WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) E
              ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, y₀, hy₀B, hξ₀y₀, hy₀φ⟩
          have hMin : ∀ η ∈ ξ, ∀ y' ∈ B, ZFSet.pair η y' ∈ e →
              ¬ Realize M φ (envCons y' (fun i => apply (ρ i).val x)) :=
            fun η hη y' hy' hηy' hy'φ =>
              WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) E
                ⟨η, hγOrd.isTransitive.mem_trans hη hξγ, rfl, y', hy', hηy', hy'φ⟩
                (hξr ▸ ZFSet.rank_lt_of_mem hη)
          have hyB' : y ∈ B' := ZFSet.mem_insert_of_mem ∅ hyB
          refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hyB'⟩,
            x, hxP, y, hyB', rfl, Or.inl ⟨hxA, ξ, hξγ, hξy, hyφ, hMin⟩⟩, fun y₁ hy₁ => ?_⟩
          obtain ⟨_, _, _, _, _, hp, ⟨_, ξ₁, hξ₁γ, hξ₁y₁, hy₁φ, hMin₁⟩ | ⟨hnot, _⟩⟩ :=
            ZFSet.mem_sep.mp hy₁
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            have hy₁B : y₁ ∈ B := (ZFSet.pair_mem_prod.mp (heFunc.1 hξ₁y₁)).2
            have hξEq : ξ₁ = ξ := by
              rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξγ) with
                hlt | heq | hgt
              · exact (hMin ξ₁ hlt y₁ hy₁B hξ₁y₁ hy₁φ).elim
              · exact heq
              · exact (hMin₁ ξ hgt y hyB hξy hyφ).elim
            subst hξEq
            exact (isFunction_of_isFunc heFunc).2 ξ₁ y₁ y hξ₁y₁ hξy
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            exact (hnot hxA).elim
        · have h0B' : (∅ : ZFSet.{u}) ∈ B' := ZFSet.mem_insert _ _
          refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, h0B'⟩,
            x, hxP, ∅, h0B', rfl, Or.inr ⟨hxA, rfl⟩⟩, fun y₁ hy₁ => ?_⟩
          obtain ⟨_, _, _, _, _, hp, ⟨hxA', _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hy₁
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            exact (hxA hxA').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            rfl
      let gf : UltFun M κ lam := ⟨g, hgM, isFunction_of_isFunc hgFunc, dom_eq_of_isFunc hgFunc⟩
      let ρ' : ℕ → UltFun M κ lam := fun | 0 => gf | n + 1 => ρ n
      refine ⟨Quotient.mk (ultSetoid M hκM hlamM hU) gf, ?_⟩
      have hcomp : (fun | 0 => Quotient.mk (ultSetoid M hκM hlamM hU) gf
                        | n + 1 => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ n)) =
          (fun i => Quotient.mk (ultSetoid M hκM hlamM hU) (ρ' i)) := by
        funext i; cases i <;> rfl
      rw [hcomp]
      refine (ih ρ').mpr ?_
      refine hU.mem_of_superset hκM hlamM hExU (hSepMem φ ρ') ZFSet.sep_subset fun x hxA => ?_
      have hxP : x ∈ P := (ZFSet.mem_sep.mp hxA).1
      have hpg : ZFSet.pair x (apply g x) ∈ g :=
        pair_apply_mem (isFunction_of_isFunc hgFunc) (by rw [dom_eq_of_isFunc hgFunc]; exact hxP)
      obtain ⟨_, _, _, _, _, hp, ⟨_, _, _, _, hyφ, _⟩ | ⟨hnot, _⟩⟩ := ZFSet.mem_sep.mp hpg
      · obtain ⟨rfl, hyeq⟩ := ZFSet.pair_inj.mp hp
        refine ZFSet.mem_sep.mpr ⟨hxP, (realize_congr fun k _ => ?_).mp (hyeq ▸ hyφ)⟩
        cases k <;> rfl
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        exact (hnot hxA).elim

/-- Extensionality of `(UltQuot, ultMem)`, deduced directly from Łoś's Theorem. -/
theorem ext_ultMem {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {q₁ q₂ : UltQuot M hκM hlamM hU}
    (hext : ∀ z : UltQuot M hκM hlamM hU, ultMem hκM hlamM hU z q₁ ↔ ultMem hκM hlamM hU z q₂) :
    q₁ = q₂ := by
  induction q₁ using Quotient.inductionOn with
  | _ g₁ =>
    induction q₂ using Quotient.inductionOn with
    | _ g₂ =>
      let extF : ZFFormula :=
        (ZFFormula.all ((ZFFormula.mem 0 1).iff (.mem 0 2))).imp (.eq 0 1)
      let ρ : ℕ → UltFun M κ lam := fun | 0 => g₁ | 1 => g₂ | _ => g₁
      have hAll : ZFSet.sep (fun x => Realize M extF (fun i => apply (ρ i).val x))
          (pKappaLambdaIn M κ lam) = pKappaLambdaIn M κ lam := by
        ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]
        intro hxP
        simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
          envCons_zero, envCons_succ]
        intro h
        have hg₁M :=
          apply_mem g₁.property.1 (TransitiveModel.trans (pKappaLambdaIn_mem hκM hlamM) hxP)
        have hg₂M :=
          apply_mem g₂.property.1 (TransitiveModel.trans (pKappaLambdaIn_mem hκM hlamM) hxP)
        exact ZFSet.ext fun z =>
          ⟨fun hz => (h z (TransitiveModel.trans hg₁M hz)).mp hz,
           fun hz => (h z (TransitiveModel.trans hg₂M hz)).mpr hz⟩
      have hQ := (los_theorem hκM hlamM hU extF ρ).mpr (by rw [hAll]; exact hU.top_mem)
      simp only [extF, ZFFormula.imp, ZFFormula.all, ZFFormula.iff, RealizeQ, not_exists,
        not_and, not_not] at hQ
      exact hQ (fun z => by
        have hz := hext z
        tauto)

/-! ### Set-Like Mostowski Collapse of `(UltQuot, ultMem)` into `ZFSet.{u}` -/

/-- Set-likeness of `(UltQuot, ultMem)`: the `∈_U`-predecessors of any `q` form a `Small.{u}`
type (they inject into the `M`-set `funsIn M P (insert ∅ (⋃₀ (ran q.out.val)))`). -/
instance small_ultMem_pred {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (q : UltQuot M hκM hlamM hU) :
    Small.{u} { z : UltQuot M hκM hlamM hU // ultMem hκM hlamM hU z q } := by
  let g := Quotient.out q
  let B := insert (∅ : ZFSet.{u}) (ZFSet.sUnion (ran g.val))
  have hBM : B ∈ M := TransitiveModel.insert_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.sUnion_mem (ran_mem g.property.1))
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let F := TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) B
  have hExists : ∀ z : { z : UltQuot M hκM hlamM hU // ultMem hκM hlamM hU z q },
      ∃ h' : F, Quotient.mk (ultSetoid M hκM hlamM hU)
        ⟨h'.val, ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).1,
          isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).2,
          dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).2⟩ = z.val := by
    intro ⟨z, hz⟩
    have hqEq : Quotient.mk (ultSetoid M hκM hlamM hU) g = q := Quotient.out_eq q
    rw [← hqEq] at hz
    induction z using Quotient.inductionOn with
    | _ h =>
      have hAU : ultMemSet M κ lam h.val g.val ∈ U := hz
      have hInB : ∀ x ∈ ultMemSet M κ lam h.val g.val, apply h.val x ∈ B := fun x hx => by
        have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hx).1
        have hmem : apply h.val x ∈ apply g.val x := (ZFSet.mem_sep.mp hx).2
        have hgp := pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact hxP)
        exact ZFSet.mem_insert_of_mem ∅
          (ZFSet.mem_sUnion.mpr ⟨apply g.val x, mem_ran.mpr ⟨x, hgp⟩, hmem⟩)
      obtain ⟨h', hh'F, hh'Eq⟩ := exists_funsIn_equiv_of_mem_range hκM hlamM hU hBM
        (ZFSet.mem_insert _ _) h hAU hInB
      exact ⟨⟨h'.val, hh'F⟩, Quotient.sound hh'Eq⟩
  let emb : { z : UltQuot M hκM hlamM hU // ultMem hκM hlamM hU z q } → F :=
    fun z => Classical.choose (hExists z)
  refine small_of_injective (f := emb) fun z₁ z₂ heq => Subtype.ext ?_
  have h1 := Classical.choose_spec (hExists z₁)
  have h2 := Classical.choose_spec (hExists z₂)
  rw [← h1, ← h2]
  exact congrArg (fun h' : F => Quotient.mk (ultSetoid M hκM hlamM hU)
    ⟨h'.val, ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).1,
      isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).2,
      dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).2⟩) heq

/-- The Mostowski collapse `ultCollapse : UltQuot → ZFSet.{u}` of the ultrapower. -/
def ultCollapse {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    UltQuot M hκM hlamM hU → ZFSet.{u} :=
  (wf_ultMem hκM hWκ hlamM hU).fix fun q ih =>
    ZFSet.range (fun z : { z : UltQuot M hκM hlamM hU // ultMem hκM hlamM hU z q } =>
      ih z.val z.property)

theorem mem_ultCollapse {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {q : UltQuot M hκM hlamM hU} {w : ZFSet.{u}} :
    w ∈ ultCollapse hκM hWκ hlamM hU q ↔
      ∃ z : UltQuot M hκM hlamM hU, ultMem hκM hlamM hU z q ∧
        ultCollapse hκM hWκ hlamM hU z = w := by
  unfold ultCollapse
  rw [WellFounded.fix_eq, ZFSet.mem_range]
  exact ⟨fun ⟨⟨z, hz⟩, h⟩ => ⟨z, hz, h⟩, fun ⟨z, hz, h⟩ => ⟨⟨z, hz⟩, h⟩⟩

theorem ultCollapse_injective {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    Function.Injective (ultCollapse hκM hWκ hlamM hU) := by
  intro q₁
  induction q₁ using (wf_ultMem hκM hWκ hlamM hU).induction with
  | h q₁ ih =>
    intro q₂ heq
    apply ext_ultMem hκM hlamM hU
    intro z
    constructor
    · intro hz₁
      have hmem : ultCollapse hκM hWκ hlamM hU z ∈ ultCollapse hκM hWκ hlamM hU q₂ := by
        rw [← heq, mem_ultCollapse]; exact ⟨z, hz₁, rfl⟩
      obtain ⟨w, hw₂, hwz⟩ := (mem_ultCollapse hκM hWκ hlamM hU).mp hmem
      exact (ih z hz₁ hwz.symm) ▸ hw₂
    · intro hz₂
      have hmem : ultCollapse hκM hWκ hlamM hU z ∈ ultCollapse hκM hWκ hlamM hU q₁ := by
        rw [heq, mem_ultCollapse]; exact ⟨z, hz₂, rfl⟩
      obtain ⟨w, hw₁, hwz⟩ := (mem_ultCollapse hκM hWκ hlamM hU).mp hmem
      exact (ih w hw₁ hwz) ▸ hw₁

theorem ultCollapse_mem_iff {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {z q : UltQuot M hκM hlamM hU} :
    ultCollapse hκM hWκ hlamM hU z ∈ ultCollapse hκM hWκ hlamM hU q ↔
      ultMem hκM hlamM hU z q := by
  rw [mem_ultCollapse]
  exact ⟨fun ⟨w, hw, heq⟩ => ultCollapse_injective hκM hWκ hlamM hU heq ▸ hw,
    fun hz => ⟨z, hz, rfl⟩⟩

/-- **Exact Agreement of `ultCollapse` with `IsUltCollapseApprox`**: for any transitive `V ∈ M`
with `∅ ∈ V` and any `π` satisfying `IsUltCollapseApprox P U (funsIn M P V) π`, we have
`ultCollapse ⟦g⟧ = apply π g` for every `g ∈ funsIn M P V`. -/
theorem ultCollapse_eq_apply_approx {κ lam U V π : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hVM : V ∈ M) (hVTrans : V.IsTransitive) (h0V : (∅ : ZFSet.{u}) ∈ V)
    (hπ : IsUltCollapseApprox (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) π)
    (g : UltFun M κ lam)
    (hgD : g.val ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) :
    ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) g) = apply π g.val := by
  let P := pKappaLambdaIn M κ lam
  let D := TransitiveModel.funsIn M P V
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hWF := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).2
  suffices h : ∀ f : ZFSet.{u}, ∀ hfD : f ∈ D,
      ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU)
        ⟨f, ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).1,
          isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).2,
          dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).2⟩) = apply π f by
    exact h g.val hgD
  intro f
  induction f using hWF.induction with
  | h f ih =>
    intro hfD
    have hfF := ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).2
    ext w
    rw [mem_ultCollapse, hπ.2.2 f hfD w]
    constructor
    · rintro ⟨z, hz, rfl⟩
      induction z using Quotient.inductionOn with
      | _ h =>
        have hAU : ultMemSet M κ lam h.val f ∈ U := hz
        have hInV : ∀ x ∈ ultMemSet M κ lam h.val f, apply h.val x ∈ V := fun x hx =>
          hVTrans (apply f x) (apply_mem_codomain hfF (ZFSet.mem_sep.mp hx).1)
            (ZFSet.mem_sep.mp hx).2
        obtain ⟨h', hh'D, hh'Eq⟩ :=
          exists_funsIn_equiv_of_mem_range hκM hlamM hU hVM h0V h hAU hInV
        have hQuotEq : Quotient.mk (ultSetoid M hκM hlamM hU) h =
            Quotient.mk (ultSetoid M hκM hlamM hU)
              ⟨h'.val, ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).1,
                isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).2,
                dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).2⟩ :=
          (Quotient.sound hh'Eq).symm
        rw [hQuotEq] at hz ⊢
        refine ⟨h'.val, hh'D, hz, ih h'.val (pair_mem_ultRelOn.mpr ⟨hh'D, hfD, hz⟩) hh'D⟩
    · rintro ⟨h, hhD, hMemU, rfl⟩
      let hf' : UltFun M κ lam :=
        ⟨h, ((TransitiveModel.mem_funsIn hPM hVM).mp hhD).1,
          isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hhD).2,
          dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hhD).2⟩
      exact ⟨Quotient.mk (ultSetoid M hκM hlamM hU) hf', hMemU,
        ih h (pair_mem_ultRelOn.mpr ⟨hhD, hfD, hMemU⟩) hhD⟩

/-! ### The Collapsed Ultrapower Model `N_U`, Elementary Embedding `j_U`, and `CTM` -/

/-- The transitive class `N_U = range (ultCollapse)` of the collapsed ultrapower. -/
def ultrapowerCarrier (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) : Set ZFSet.{u} :=
  Set.range (ultCollapse hκM hWκ hlamM hU)

open Classical in
/-- The canonical elementary embedding `j_U : M ≺ N_U` sending `x ∈ M` to the Mostowski collapse
of the constant function `c_x`. -/
def ultrapowerEmb (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (x : ZFSet.{u}) : ZFSet.{u} :=
  if hx : x ∈ M then
    ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hx))
  else ∅

theorem ultrapowerEmb_eq {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {x : ZFSet.{u}} (hx : x ∈ M) :
    ultrapowerEmb M hκM hWκ hlamM hU x =
      ultCollapse hκM hWκ hlamM hU
        (Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hx)) := by
  classical
  simp only [ultrapowerEmb, hx, ↓reduceDIte]

theorem ultrapowerEmb_mem_carrier {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {x : ZFSet.{u}} (hx : x ∈ M) :
    ultrapowerEmb M hκM hWκ hlamM hU x ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  rw [ultrapowerEmb_eq hκM hWκ hlamM hU hx]
  exact ⟨_, rfl⟩

theorem isTransitiveClass_ultrapowerCarrier {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    IsTransitiveClass (ultrapowerCarrier M hκM hWκ hlamM hU) := by
  rintro u v ⟨q, rfl⟩ hvu
  obtain ⟨z, _, rfl⟩ := (mem_ultCollapse hκM hWκ hlamM hU).mp hvu
  exact ⟨z, rfl⟩

/-- Every element of `N_U` belongs to `M` (`N_U ⊆ M`). -/
theorem ultrapowerCarrier_subset {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    ultrapowerCarrier M hκM hWκ hlamM hU ⊆ M := by
  rintro w ⟨q, rfl⟩
  induction q using Quotient.inductionOn with
  | _ g =>
    let α := insert (ran g.val).rank.toZFSet (ran g.val).rank.toZFSet
    have hαM : α ∈ M :=
      TransitiveModel.insert_mem (rank_toZFSet_mem (ran_mem g.property.1))
        (rank_toZFSet_mem (ran_mem g.property.1))
    have hαOrd : ZFSet.IsOrdinal α := ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)
    let V := vStageIn M α
    have hVM : V ∈ M := vStageIn_mem hαM
    have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hαM hαOrd).mpr
      ⟨TransitiveModel.empty_mem M, by
        rw [ZFSet.rank_empty]
        have hpos : (∅ : ZFSet.{u}) ∈ α := by
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | h | h
          · exact h
          · exfalso
            have hmem : (ran g.val).rank.toZFSet ∈ α := ZFSet.mem_insert _ _
            rw [← h] at hmem; exact ZFSet.notMem_empty _ hmem
          · exact (ZFSet.notMem_empty _ h).elim
        exact ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem hpos⟩
    have hVTrans : V.IsTransitive := fun a ha b hba => by
      obtain ⟨haM, hark⟩ := (mem_vStageIn_iff hαM hαOrd).mp ha
      exact (mem_vStageIn_iff hαM hαOrd).mpr
        ⟨TransitiveModel.trans haM hba, (ZFSet.rank_lt_of_mem hba).trans hark⟩
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    have hgD : g.val ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V :=
      (TransitiveModel.mem_funsIn hPM hVM).mpr ⟨g.property.1,
        ⟨fun p hp => by
          obtain ⟨x, y, rfl⟩ := g.property.2.1.1 p hp
          have hxP : x ∈ pKappaLambdaIn M κ lam := by
            rw [← g.property.2.2]; exact mem_dom.mpr ⟨y, hp⟩
          have hyRan : y ∈ ran g.val := mem_ran.mpr ⟨x, hp⟩
          have hyrk : y.rank < α.rank := by
            have h1 : y.rank < (ran g.val).rank := ZFSet.rank_lt_of_mem hyRan
            have h2 : (ran g.val).rank < α.rank := by
              have := ZFSet.rank_lt_of_mem (ZFSet.mem_insert (ran g.val).rank.toZFSet
                (ran g.val).rank.toZFSet)
              rwa [Ordinal.rank_toZFSet] at this
            exact h1.trans h2
          exact ZFSet.pair_mem_prod.mpr ⟨hxP, (mem_vStageIn_iff hαM hαOrd).mpr
            ⟨TransitiveModel.trans (ran_mem g.property.1) hyRan, hyrk⟩⟩,
         fun x hxP => ⟨apply g.val x, pair_apply_mem g.property.2.1
           (by rw [g.property.2.2]; exact hxP),
           fun y hy => (apply_eq_of_mem g.property.2.1 hy).symm⟩⟩⟩
    obtain ⟨π, hπM, hπ⟩ := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).1
    rw [ultCollapse_eq_apply_approx hκM hWκ hlamM hU hVM hVTrans h0V hπ g hgD]
    exact apply_mem hπM g.property.1

/-- Satisfaction in `N_U` agrees with `RealizeQ` via `ultCollapse`. -/
theorem realize_ultrapowerCarrier_iff_realizeQ {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → UltQuot M hκM hlamM hU) :
    Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ (ultCollapse hκM hWκ hlamM hU ∘ ρ) ↔
      RealizeQ hκM hlamM hU φ ρ := by
  induction φ generalizing ρ with
  | mem i j => exact ultCollapse_mem_iff hκM hWκ hlamM hU
  | eq i j => exact (ultCollapse_injective hκM hWκ hlamM hU).eq_iff
  | not φ ih => exact not_congr (ih ρ)
  | and φ ψ ih₁ ih₂ => exact and_congr (ih₁ ρ) (ih₂ ρ)
  | ex φ ih =>
    simp only [realize_ex, RealizeQ, ultrapowerCarrier, Set.mem_range]
    constructor
    · rintro ⟨_, ⟨q, rfl⟩, hq⟩
      refine ⟨q, ?_⟩
      have hcomp : envCons (ultCollapse hκM hWκ hlamM hU q) (ultCollapse hκM hWκ hlamM hU ∘ ρ) =
          ultCollapse hκM hWκ hlamM hU ∘ (fun | 0 => q | n + 1 => ρ n) := by
        funext i; cases i <;> rfl
      rw [hcomp] at hq
      exact (ih _).mp hq
    · rintro ⟨q, hq⟩
      refine ⟨ultCollapse hκM hWκ hlamM hU q, ⟨q, rfl⟩, ?_⟩
      have hcomp : envCons (ultCollapse hκM hWκ hlamM hU q) (ultCollapse hκM hWκ hlamM hU ∘ ρ) =
          ultCollapse hκM hWκ hlamM hU ∘ (fun | 0 => q | n + 1 => ρ n) := by
        funext i; cases i <;> rfl
      rw [hcomp]
      exact (ih _).mpr hq

/-- **Full Łoś's Theorem for the collapsed ultrapower `N_U`**. -/
theorem realize_ultrapowerCarrier_iff_los {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → UltFun M κ lam) :
    Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ
      (fun i => ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (ρ i))) ↔
      ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x))
        (pKappaLambdaIn M κ lam) ∈ U :=
  (realize_ultrapowerCarrier_iff_realizeQ hκM hWκ hlamM hU φ _).trans
    (los_theorem hκM hlamM hU φ ρ)

/-- **Elementarity of `j_U : M ≺ N_U`**: for every `ZFFormula` and assignment in `M`,
`Realize M φ ρ ↔ Realize N_U φ (j_U ∘ ρ)`. -/
theorem ultrapowerEmb_elementary {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ M) :
    Realize M φ ρ ↔
      Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ
        (ultrapowerEmb M hκM hWκ hlamM hU ∘ ρ) := by
  let gρ : ℕ → UltFun M κ lam := fun i => constUltFun hκM hlamM (hρ i)
  have hcomp : ultrapowerEmb M hκM hWκ hlamM hU ∘ ρ =
      (fun i => ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (gρ i))) := by
    funext i; exact ultrapowerEmb_eq hκM hWκ hlamM hU (hρ i)
  rw [hcomp, realize_ultrapowerCarrier_iff_los]
  by_cases h : Realize M φ ρ
  · have hEq : ZFSet.sep (fun x => Realize M φ (fun i => apply (gρ i).val x))
        (pKappaLambdaIn M κ lam) = pKappaLambdaIn M κ lam := by
      ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]
      intro hxP
      refine (realize_congr fun i _ => ?_).mp h
      exact (apply_mkConstFunc hxP).symm
    rw [hEq]
    exact ⟨fun _ => hU.top_mem, fun _ => h⟩
  · have hEq : ZFSet.sep (fun x => Realize M φ (fun i => apply (gρ i).val x))
        (pKappaLambdaIn M κ lam) = ∅ := by
      ext x; simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false, not_and]
      intro hxP hreal
      apply h
      refine (realize_congr fun i _ => ?_).mp hreal
      exact apply_mkConstFunc hxP
    rw [hEq]
    exact ⟨fun hh => (h hh).elim, fun h0 => (hU.empty_notMem h0).elim⟩

/-- Transfer helper: if a formula holds in `M` for all assignments in `M`, then it holds in `N_U`
for all assignments in `N_U`. -/
private theorem ultrapower_transfer_all {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {φ : ZFFormula} (hM : ∀ σ : ℕ → ZFSet.{u}, (∀ i, σ i ∈ M) → Realize M φ σ)
    (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ ultrapowerCarrier M hκM hWκ hlamM hU) :
    Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ ρ := by
  let gρ : ℕ → UltFun M κ lam := fun i => Quotient.out (Classical.choose (hρ i))
  have hEq : ρ = fun i =>
      ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (gρ i)) := by
    funext i
    have h1 := Classical.choose_spec (hρ i)
    have h2 : Quotient.mk (ultSetoid M hκM hlamM hU) (gρ i) = Classical.choose (hρ i) :=
      Quotient.out_eq _
    rw [h2, h1]
  rw [hEq, realize_ultrapowerCarrier_iff_los]
  have hTop : ZFSet.sep (fun x => Realize M φ (fun i => apply (gρ i).val x))
      (pKappaLambdaIn M κ lam) = pKappaLambdaIn M κ lam := by
    ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]
    intro hxP
    exact hM _ fun i => apply_mem (gρ i).property.1
      (TransitiveModel.trans (pKappaLambdaIn_mem hκM hlamM) hxP)
  rw [hTop]
  exact hU.top_mem

/-- The collapsed ultrapower `N_U` is a `TransitiveModel` of all of ZFC. -/
theorem transitiveModel_ultrapowerCarrier {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) := by
  set N := ultrapowerCarrier M hκM hWκ hlamM hU
  have hTrans : IsTransitiveClass N := isTransitiveClass_ultrapowerCarrier hκM hWκ hlamM hU
  have hMT := TransitiveModel.trans (M := M)
  have hEmptyN : (∅ : ZFSet.{u}) ∈ N := by
    have h0 := ultrapower_transfer_all hκM hWκ hlamM hU (φ := .ex (isEmpty 0))
      (fun _ _ => ⟨∅, TransitiveModel.empty_mem M,
        (realize_isEmpty hMT (TransitiveModel.empty_mem M)).mpr rfl⟩)
      (fun _ => ultrapowerEmb M hκM hWκ hlamM hU ∅)
      (fun _ => ultrapowerEmb_mem_carrier hκM hWκ hlamM hU (TransitiveModel.empty_mem M))
    obtain ⟨e, heN, he0⟩ := h0
    rw [realize_isEmpty hTrans heN] at he0
    exact he0 ▸ heN
  refine
    { trans := hTrans
      nonempty := ⟨∅, hEmptyN⟩
      upair_mem := fun x y hx hy => by
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := .ex (isUPair 1 2 0))
          (fun σ hσ => ⟨{σ 0, σ 1}, TransitiveModel.upair_mem (hσ 0) (hσ 1),
            (realize_isUPair hMT (TransitiveModel.upair_mem (hσ 0) (hσ 1))).mpr rfl⟩)
          (envCons x (envCons y (fun _ => ∅))) (fun i => by rcases i with _ | _ | i <;> assumption)
        obtain ⟨u, huN, hu⟩ := h
        rw [realize_isUPair hTrans huN] at hu
        simpa only using hu ▸ huN
      sUnion_mem := fun x hx => by
        let sUnionF : ZFFormula :=
          .ex (.and (ball 1 (ball 0 (.mem 0 2))) (ball 0 (bex 2 (.mem 1 0))))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := sUnionF)
          (fun σ hσ => by
            refine ⟨ZFSet.sUnion (σ 0), TransitiveModel.sUnion_mem (hσ 0), ?_⟩
            rw [realize_and, realize_ball_of_transitive hMT (by simpa using hσ 0),
              realize_ball_of_transitive hMT (TransitiveModel.sUnion_mem (hσ 0))]
            refine ⟨fun w hw => ?_, fun z hz => ?_⟩
            · rw [realize_ball_of_transitive hMT (hMT (hσ 0) hw)]
              intro z hzw; exact ZFSet.mem_sUnion.mpr ⟨w, hw, hzw⟩
            · rw [realize_bex_of_transitive hMT (by simpa only [envCons_succ] using hσ 0)]
              exact ZFSet.mem_sUnion.mp hz)
          (envCons x (fun _ => ∅)) (fun i => by cases i <;> assumption)
        obtain ⟨u, huN, hu⟩ := h
        rw [realize_and, realize_ball_of_transitive hTrans (by simpa using hx),
          realize_ball_of_transitive hTrans huN] at hu
        have heq : u = ZFSet.sUnion x := by
          ext z; rw [ZFSet.mem_sUnion]
          constructor
          · intro hzu
            have h2 := hu.2 z hzu
            rw [realize_bex_of_transitive hTrans (by simpa using hx)] at h2
            exact h2
          · rintro ⟨w, hwx, hzw⟩
            have h1 := hu.1 w hwx
            rw [realize_ball_of_transitive hTrans (hTrans hx hwx)] at h1
            exact h1 z hzw
        exact heq ▸ huN
      omega_mem := by
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := .ex (isOmega 0))
          (fun _ _ => ⟨ZFSet.omega, TransitiveModel.omega_mem,
            (realize_isOmega_iff hMT TransitiveModel.omega_mem).mpr rfl⟩)
          (fun _ => ∅) (fun _ => hEmptyN)
        obtain ⟨w, hwN, hw⟩ := h
        rw [realize_isOmega_iff hTrans hwN] at hw
        exact hw ▸ hwN
      powerset := fun x hx => by
        let powF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff (subset 0 2)))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := powF)
          (fun σ hσ => by
            refine ⟨TransitiveModel.powersetIn M (σ 0),
              TransitiveModel.powersetIn_mem (hσ 0), ?_⟩
            rw [realize_all]; intro y hyM
            rw [realize_iff, realize_mem, realize_subset hMT hyM]
            simp only [envCons_zero, envCons_succ, TransitiveModel.mem_powersetIn (hσ 0),
              hyM, true_and])
          (envCons x (fun _ => ∅)) (fun i => by cases i <;> assumption)
        obtain ⟨p, hpN, hp⟩ := h
        rw [realize_all] at hp
        refine ⟨p, hpN, fun y => ?_⟩
        constructor
        · intro hyp
          have hyN := hTrans hpN hyp
          have hy := hp y hyN
          rw [realize_iff, realize_mem, realize_subset hTrans hyN] at hy
          exact ⟨hyN, hy.mp hyp⟩
        · rintro ⟨hyN, hsub⟩
          have hy := hp y hyN
          rw [realize_iff, realize_mem, realize_subset hTrans hyN] at hy
          exact hy.mpr hsub
      separation := fun φ ρ hρ a ha => by
        let sepF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff
          (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | n + 1 => n + 3)))))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := sepF)
          (fun σ hσ => by
            obtain ⟨b, hbM, hb⟩ := TransitiveModel.separation φ (fun i => σ (i + 1))
              (fun i => hσ (i + 1)) (σ 0) (hσ 0)
            refine ⟨b, hbM, ?_⟩
            rw [realize_all]; intro x hxM
            rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
            simp only [envCons_zero, envCons_succ]
            rw [hb x]
            refine and_congr_right fun _ => realize_congr fun i _ => ?_
            cases i <;> rfl)
          (envCons a ρ) (fun i => by cases i <;> [exact ha; exact hρ _])
        obtain ⟨b, hbN, hb⟩ := h
        rw [realize_all] at hb
        refine ⟨b, hbN, fun x => ?_⟩
        constructor
        · intro hxb
          have hxN := hTrans hbN hxb
          have hx := hb x hxN
          rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
          have hcongr : Realize N φ (envCons x (envCons b (envCons a ρ)) ∘
              fun | 0 => 0 | n + 1 => n + 3) ↔ Realize N φ (envCons x ρ) :=
            realize_congr fun i _ => by cases i <;> rfl
          rw [hcongr] at hx; exact hx.mp hxb
        · rintro ⟨hxa, hφx⟩
          have hxN := hTrans ha hxa
          have hx := hb x hxN
          rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
          have hcongr : Realize N φ (envCons x (envCons b (envCons a ρ)) ∘
              fun | 0 => 0 | n + 1 => n + 3) ↔ Realize N φ (envCons x ρ) :=
            realize_congr fun i _ => by cases i <;> rfl
          rw [hcongr] at hx; exact hx.mpr ⟨hxa, hφx⟩
      collection := fun φ ρ hρ a ha hex => by
        let antF : ZFFormula :=
          ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 3)))
        let consF : ZFFormula :=
          .ex (ball 1 (bex 1 (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4))))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := antF.imp consF)
          (fun σ hσ => by
            rw [realize_imp]; intro hant
            rw [realize_ball_of_transitive hMT (hσ 0)] at hant
            have hex' : ∀ x ∈ σ 0, ∃ y ∈ M,
                Realize M φ (envCons x (envCons y (fun i => σ (i + 1)))) := fun x hx => by
              obtain ⟨y, hyM, hy⟩ := hant x hx
              rw [realize_reindex] at hy
              exact ⟨y, hyM, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hy⟩
            obtain ⟨b, hbM, hb⟩ := TransitiveModel.collection φ (fun i => σ (i + 1))
              (fun i => hσ (i + 1)) (σ 0) (hσ 0) hex'
            refine ⟨b, hbM, ?_⟩
            rw [realize_ball_of_transitive hMT (by simpa only [envCons_succ] using hσ 0)]
            intro x hx
            rw [realize_bex_of_transitive hMT (by simpa using hbM)]
            obtain ⟨y, hyb, hxy⟩ := hb x hx
            refine ⟨y, hyb, ?_⟩
            rw [realize_reindex]
            exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy)
          (envCons a ρ) (fun i => by cases i <;> [exact ha; exact hρ _])
        rw [realize_imp] at h
        have hNant : Realize N antF (envCons a ρ) := by
          rw [realize_ball_of_transitive hTrans ha]
          intro x hx
          obtain ⟨y, hyN, hxy⟩ := hex x hx
          refine ⟨y, hyN, ?_⟩
          rw [realize_reindex]
          exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
        obtain ⟨b, hbN, hb⟩ := h hNant
        rw [realize_ball_of_transitive hTrans (by simpa using ha)] at hb
        refine ⟨b, hbN, fun x hx => ?_⟩
        have hbx := hb x hx
        rw [realize_bex_of_transitive hTrans (by simpa using hbN)] at hbx
        obtain ⟨y, hyb, hxy⟩ := hbx
        rw [realize_reindex] at hxy
        exact ⟨y, hyb, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hxy⟩
      choice := fun a ha => by
        let choiceF : ZFFormula :=
          .ex (.and (isOrdinal 0)
            (.ex (.and (isFunc 1 2 0) (ball 2 (bex 2 (bex 2 (isPair 1 2 0)))))))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := choiceF)
          (fun σ hσ => by
            obtain ⟨α, hαM, hord, f, hfM, hfunc, hsurj⟩ := TransitiveModel.choice (hσ 0)
            refine ⟨α, hαM, (realize_isOrdinal hMT hαM).mpr hord, f, hfM,
              (realize_isFunc hMT (by simpa using hαM) (by simpa using hσ 0) hfM).mpr hfunc, ?_⟩
            rw [realize_ball_of_transitive hMT (by simpa only [envCons_succ] using hσ 0)]
            intro y hy
            rw [realize_bex_of_transitive hMT (by simpa using hαM)]
            obtain ⟨ξ, hξα, hξy⟩ := hsurj y hy
            refine ⟨ξ, hξα, ?_⟩
            rw [realize_bex_of_transitive hMT (by simpa using hfM)]
            exact ⟨ZFSet.pair ξ y, hξy, (realize_isPair hMT (hMT hfM hξy)).mpr rfl⟩)
          (envCons a (fun _ => ∅)) (fun i => by cases i <;> assumption)
        obtain ⟨α, hαN, hord, f, hfN, hfunc, hsurj⟩ := h
        rw [realize_isOrdinal hTrans hαN] at hord
        rw [realize_isFunc hTrans (by simpa using hαN) (by simpa using ha) hfN] at hfunc
        rw [realize_ball_of_transitive hTrans (by simpa using ha)] at hsurj
        refine ⟨α, hαN, hord, f, hfN, hfunc, fun y hy => ?_⟩
        have hy' := hsurj y hy
        rw [realize_bex_of_transitive hTrans (by simpa using hαN)] at hy'
        obtain ⟨ξ, hξα, hξ'⟩ := hy'
        rw [realize_bex_of_transitive hTrans (by simpa using hfN)] at hξ'
        obtain ⟨p, hpf, hp⟩ := hξ'
        rw [realize_isPair hTrans (hTrans hfN hpf)] at hp
        simp only [envCons_zero, envCons_succ] at hp
        exact ⟨ξ, hξα, hp ▸ hpf⟩ }

/-- Bundled countable transitive model `N_U` obtained as the collapsed ultrapower of a `CTM`. -/
def ultrapowerCTM (M : CTM.{u}) {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M.carrier)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) : CTM.{u} where
  carrier := ultrapowerCarrier M.carrier hκM hWκ hlamM hU
  model := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  countable := M.countable.mono (ultrapowerCarrier_subset hκM hWκ hlamM hU)

end InternalUltrapower

/-! ## Section 5: Structural Properties (`crit = κ`, `j_U κ > λ`, `λ`-Closure, Factoring) -/

section UltrapowerStructure

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Elementary embeddings preserve `∈`, `=`, `⊆`, pairs, ordinals, and cardinals. -/
theorem ultrapowerEmb_mem_iff {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) :
    ultrapowerEmb M hκM hWκ hlamM hU x ∈ ultrapowerEmb M hκM hWκ hlamM hU y ↔ x ∈ y := by
  let ρ : ℕ → ZFSet.{u} := fun | 0 => x | _ => y
  have hρ : ∀ i, ρ i ∈ M := fun | 0 => hx | _ + 1 => hy
  exact (ultrapowerEmb_elementary hκM hWκ hlamM hU (.mem 0 1) ρ hρ).symm

theorem ultrapowerEmb_inj {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M)
    (heq : ultrapowerEmb M hκM hWκ hlamM hU x = ultrapowerEmb M hκM hWκ hlamM hU y) : x = y := by
  let ρ : ℕ → ZFSet.{u} := fun | 0 => x | _ => y
  have hρ : ∀ i, ρ i ∈ M := fun | 0 => hx | _ + 1 => hy
  exact (ultrapowerEmb_elementary hκM hWκ hlamM hU (.eq 0 1) ρ hρ).mpr heq

theorem ultrapowerEmb_isOrdinal {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    ZFSet.IsOrdinal (ultrapowerEmb M hκM hWκ hlamM hU α) := by
  have h := (ultrapowerEmb_elementary hκM hWκ hlamM hU (isOrdinal 0)
    (fun _ => α) (fun _ => hαM)).mp ((realize_isOrdinal TransitiveModel.trans hαM).mpr hαOrd)
  exact (realize_isOrdinal (isTransitiveClass_ultrapowerCarrier hκM hWκ hlamM hU)
    (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hαM)).mp h

/-- For every ordinal `α ∈ M`, `α ⊆ j_U α` (and hence `α ∈ N_U`). -/
theorem ord_subset_ultrapowerEmb {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    α ⊆ ultrapowerEmb M hκM hWκ hlamM hU α := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro β hβα
    have hβM := TransitiveModel.trans hαM hβα
    have hβOrd := hαOrd.mem hβα
    have hβSub : β ⊆ ultrapowerEmb M hκM hWκ hlamM hU β := ih β hβα hβM hβOrd
    have hjlt : ultrapowerEmb M hκM hWκ hlamM hU β ∈ ultrapowerEmb M hκM hWκ hlamM hU α :=
      (ultrapowerEmb_mem_iff hκM hWκ hlamM hU hβM hαM).mpr hβα
    have hjαOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hαM hαOrd
    have hjβOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hβM hβOrd
    rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hjβOrd with hlt | heq | hgt
    · exact hjαOrd.isTransitive.mem_trans hlt hjlt
    · exact heq ▸ hjlt
    · exact (ZFSet.mem_irrefl _ (hβSub hgt)).elim

theorem ord_mem_ultrapowerCarrier {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    α ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  have hjαOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hαM hαOrd
  have hsub := ord_subset_ultrapowerEmb hκM hWκ hlamM hU hαM hαOrd
  rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hjαOrd with hlt | heq | hgt
  · exact isTransitiveClass_ultrapowerCarrier hκM hWκ hlamM hU
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hαM) hlt
  · exact heq ▸ ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hαM
  · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim

/-- **`j_U α = α` for every `α ∈ κ`**. -/
theorem j_U_eq_self_of_lt_kappa {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hlamM : lam ∈ M) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {α : ZFSet.{u}} (hακ : α ∈ κ) :
    ultrapowerEmb M hκM hWκ hlamM hU α = α := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    have hαM := TransitiveModel.trans hκM hακ
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    ext w
    constructor
    · intro hw
      rw [ultrapowerEmb_eq hκM hWκ hlamM hU hαM, mem_ultCollapse] at hw
      obtain ⟨z, hz, rfl⟩ := hw
      induction z using Quotient.inductionOn with
      | _ g =>
        have hAU : ultMemSet M κ lam g.val (constUltFun hκM hlamM hαM).val ∈ U := hz
        -- Partition `A = { x ∈ P | apply g x ∈ α }` into `α`-many fibers `F(β) = { x | g(x) = β }`.
        let P := pKappaLambdaIn M κ lam
        let Q := TransitiveModel.powersetIn M P
        have hQM := TransitiveModel.powersetIn_mem hPM
        let F := ZFSet.sep (fun p => ∃ β ∈ α, ∃ B ∈ Q, p = ZFSet.pair β B ∧
            ∀ x ∈ P, x ∈ B ↔ apply g.val x = β) (ZFSet.prod α Q)
        have hFM : F ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              -- `0=p, 1=α, 2=Q, 3=P, 4=g`
              ∃ β ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair β B ∧
                ∀ x ∈ ρ 3, x ∈ B ↔ ZFSet.pair x β ∈ ρ 4) :=
            PureDelta0.bex 1 (PureDelta0.bex 3
              ((PureDelta0.isPair 1 0 2).and
                (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (PureDelta0.pair_mem 0 2 7)))))
          have hD1 := hRaw.toDefinable1 (M := M) [α, Q, P, g.val] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl
            · exact hαM
            · exact hQM
            · exact hPM
            · exact g.property.1)
          refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
            (TransitiveModel.prod_mem hαM hQM)
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]
          refine exists_congr fun β => and_congr_right fun _ =>
            exists_congr fun B => and_congr_right fun _ => and_congr_right fun _ =>
            forall_congr' fun x => imp_congr_right fun hxP => iff_congr Iff.rfl ?_
          exact ⟨fun hp => apply_eq_of_mem g.property.2.1 hp,
            fun happ => happ ▸ pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact hxP)⟩
        have hFFunc : ZFSet.IsFunc α Q F := by
          refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
          have hβM := TransitiveModel.trans hαM hβ
          let B := ultEqSet M κ lam g.val (constUltFun hκM hlamM hβM).val
          have hBM : B ∈ M := ultEqSet_mem hκM hlamM g.property.1 g.property.2.1 g.property.2.2
            (constUltFun hκM hlamM hβM).property.1 (constUltFun hκM hlamM hβM).property.2.1
            (constUltFun hκM hlamM hβM).property.2.2
          have hBQ : B ∈ Q := (TransitiveModel.mem_powersetIn hPM).mpr ⟨hBM, ZFSet.sep_subset⟩
          refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hBQ⟩,
            β, hβ, B, hBQ, rfl, fun x hxP => by
              change x ∈ ultEqSet M κ lam g.val (constUltFun hκM hlamM hβM).val ↔ _
              rw [ultEqSet, constUltFun, ZFSet.mem_sep, and_iff_right hxP,
                apply_mkConstFunc hxP]⟩, fun B' hB' => ?_⟩
          obtain ⟨_, _, _, B'', hB''Q, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          have hBsub := ((TransitiveModel.mem_powersetIn hPM).mp hB''Q).2
          ext x; simp only [B, ultEqSet, constUltFun, ZFSet.mem_sep]
          exact ⟨fun hx => ⟨hBsub hx, by
              rw [apply_mkConstFunc (hBsub hx)]; exact (hiff x (hBsub hx)).mp hx⟩,
            fun ⟨hxP, happ⟩ => (hiff x hxP).mpr (by rwa [apply_mkConstFunc hxP] at happ)⟩
        have hCovEq : ZFSet.sep (fun x => ∃ β ∈ α, x ∈ apply F β) P =
            ultMemSet M κ lam g.val (constUltFun hκM hlamM hαM).val := by
          ext x; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
          refine and_congr_right fun hxP => ?_
          rw [apply_mkConstFunc hxP]
          constructor
          · rintro ⟨β, hβα, hxF⟩
            have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
              ((dom_eq_of_isFunc hFFunc).symm ▸ hβα)
            obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            rw [(hiff x hxP).mp hxF]; exact hβα
          · intro hgx
            refine ⟨apply g.val x, hgx, ?_⟩
            have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
              ((dom_eq_of_isFunc hFFunc).symm ▸ hgx)
            obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            exact (hiff x hxP).mpr rfl
        obtain ⟨β, hβα, hBU⟩ :=
          hU.exists_mem_of_sUnion_mem hκM hlamM hακ hFM hFFunc (hCovEq.symm ▸ hAU)
        have hβM := TransitiveModel.trans hαM hβα
        have hBEq : apply F β = ultEqSet M κ lam g.val (constUltFun hκM hlamM hβM).val := by
          have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
            ((dom_eq_of_isFunc hFFunc).symm ▸ hβα)
          obtain ⟨_, _, _, B'', hB''Q, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          have hBsub := ((TransitiveModel.mem_powersetIn hPM).mp hB''Q).2
          ext x; simp only [ultEqSet, constUltFun, ZFSet.mem_sep]
          exact ⟨fun hx => ⟨hBsub hx, by
              rw [apply_mkConstFunc (hBsub hx)]; exact (hiff x (hBsub hx)).mp hx⟩,
            fun ⟨hxP, happ⟩ => (hiff x hxP).mpr (by rwa [apply_mkConstFunc hxP] at happ)⟩
        have hQuotEq : Quotient.mk (ultSetoid M hκM hlamM hU) g =
            Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hβM) :=
          Quotient.sound (by change ultEqSet M κ lam g.val _ ∈ U; rwa [← hBEq])
        rw [hQuotEq, ← ultrapowerEmb_eq hκM hWκ hlamM hU hβM,
          ih β hβα (hκOrd.isTransitive.mem_trans hβα hακ)]
        exact hβα
    · intro hwα
      have hwκ := hκOrd.isTransitive.mem_trans hwα hακ
      have hwM := TransitiveModel.trans hκM hwκ
      rw [← ih w hwα hwκ]
      exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU hwM hαM).mpr hwα

/-- If every `V_α^M` (`α ∈ κ`) has size `< κ`, then `j_U x = x` for every `x ∈ V_κ^M`. -/
theorem j_U_eq_self_of_mem_vStageIn {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ)
    (hlamM : lam ∈ M) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {x : ZFSet.{u}} (hxV : x ∈ vStageIn M κ) :
    ultrapowerEmb M hκM hWκ hlamM hU x = x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    obtain ⟨hxM, hxrk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hxV
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    ext w
    constructor
    · intro hw
      rw [ultrapowerEmb_eq hκM hWκ hlamM hU hxM, mem_ultCollapse] at hw
      obtain ⟨z, hz, rfl⟩ := hw
      induction z using Quotient.inductionOn with
      | _ g =>
        have hAU : ultMemSet M κ lam g.val (constUltFun hκM hlamM hxM).val ∈ U := hz
        rcases ZFSet.eq_empty_or_nonempty x with rfl | ⟨y₀, hy₀⟩
        · exfalso
          have hEmpty : ultMemSet M κ lam g.val (constUltFun hκM hlamM hxM).val = ∅ := by
            ext t; simp only [ultMemSet, constUltFun, ZFSet.mem_sep, ZFSet.notMem_empty,
              iff_false, not_and]
            intro htP hmem; rw [apply_mkConstFunc htP] at hmem; exact ZFSet.notMem_empty _ hmem
          exact hU.empty_notMem (hEmpty ▸ hAU)
        · -- `x ⊆ V_{x.rank}^M` and `x.rank.toZFSet ∈ κ`, so `x` is the image of some `γ ∈ κ`!
          let α := x.rank.toZFSet
          have hακ : α ∈ κ := by
            rw [← hκOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hxrk, rfl⟩
          have hαM := TransitiveModel.trans hκM hακ
          have hxSubVα : x ⊆ vStageIn M α := fun y hyx =>
            (mem_vStageIn_iff hαM (hκOrd.mem hακ)).mpr
              ⟨TransitiveModel.trans hxM hyx, by
                rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hyx⟩
          obtain ⟨γ, hγκ, hVαγ⟩ := hSmallV α hακ
          have hγM := TransitiveModel.trans hκM hγκ
          have hxγ : HasInjectionIn M x γ :=
            hasInjectionIn_trans hxM (vStageIn_mem hαM) hγM
              (hasInjectionIn_of_subset hxM hxSubVα) hVαγ
          obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hxM hγM hy₀ hxγ
          let P := pKappaLambdaIn M κ lam
          let Q := TransitiveModel.powersetIn M P
          have hQM := TransitiveModel.powersetIn_mem hPM
          let F := ZFSet.sep (fun p => ∃ ξ ∈ γ, ∃ B ∈ Q, p = ZFSet.pair ξ B ∧
              ∀ t ∈ P, t ∈ B ↔ apply g.val t = apply e ξ) (ZFSet.prod γ Q)
          have hFM : F ∈ M := by
            have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
                -- `0=p, 1=γ, 2=Q, 3=P, 4=g, 5=e`
                ∃ ξ ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair ξ B ∧
                  ∀ t ∈ ρ 3, t ∈ B ↔ ∃ y ∈ ran (ρ 5),
                    ZFSet.pair ξ y ∈ ρ 5 ∧ ZFSet.pair t y ∈ ρ 4) :=
              PureDelta0.bex 1 (PureDelta0.bex 3
                ((PureDelta0.isPair 1 0 2).and
                  (PureDelta0.ball 5
                    ((PureDelta0.mem 0 1).iff
                      (PureDelta0.bex_ran 8
                        ((PureDelta0.pair_mem 3 0 9).and (PureDelta0.pair_mem 1 0 8)))))))
            have hD1 := hRaw.toDefinable1 (M := M) [γ, Q, P, g.val, e] (fun z hz => by
              simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl | rfl | rfl
              · exact hγM
              · exact hQM
              · exact hPM
              · exact g.property.1
              · exact heM)
            refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
              (TransitiveModel.prod_mem hγM hQM)
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]
            refine exists_congr fun ξ => and_congr_right fun hξ =>
              exists_congr fun B => and_congr_right fun _ => and_congr_right fun _ =>
              forall_congr' fun t => imp_congr_right fun htP => iff_congr Iff.rfl ?_
            have heFn := isFunction_of_isFunc heFunc
            have heDom := dom_eq_of_isFunc heFunc
            constructor
            · rintro ⟨y, _, hξy, hty⟩
              rw [apply_eq_of_mem g.property.2.1 hty, apply_eq_of_mem heFn hξy]
            · intro happ
              have hp := pair_apply_mem heFn (heDom.symm ▸ hξ)
              exact ⟨apply e ξ, mem_ran.mpr ⟨ξ, hp⟩, hp,
                happ ▸ pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact htP)⟩
          have hFFunc : ZFSet.IsFunc γ Q F := by
            refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
            have hyM := TransitiveModel.trans hxM (apply_mem_codomain heFunc hξ)
            let B := ultEqSet M κ lam g.val (constUltFun hκM hlamM hyM).val
            have hBM := ultEqSet_mem hκM hlamM g.property.1 g.property.2.1 g.property.2.2
              (constUltFun hκM hlamM hyM).property.1 (constUltFun hκM hlamM hyM).property.2.1
              (constUltFun hκM hlamM hyM).property.2.2
            have hBQ : B ∈ Q := (TransitiveModel.mem_powersetIn hPM).mpr ⟨hBM, ZFSet.sep_subset⟩
            refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hBQ⟩,
              ξ, hξ, B, hBQ, rfl, fun t htP => by
                change t ∈ ultEqSet M κ lam g.val (constUltFun hκM hlamM hyM).val ↔ _
                rw [ultEqSet, constUltFun, ZFSet.mem_sep, and_iff_right htP,
                  apply_mkConstFunc htP]⟩, fun B' hB' => ?_⟩
            obtain ⟨_, _, _, B'', hB''Q, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            have hBsub := ((TransitiveModel.mem_powersetIn hPM).mp hB''Q).2
            ext t; simp only [B, ultEqSet, constUltFun, ZFSet.mem_sep]
            exact ⟨fun ht => ⟨hBsub ht, by
                rw [apply_mkConstFunc (hBsub ht)]; exact (hiff t (hBsub ht)).mp ht⟩,
              fun ⟨htP, happ⟩ => (hiff t htP).mpr (by rwa [apply_mkConstFunc htP] at happ)⟩
          have hCovEq : ZFSet.sep (fun t => ∃ ξ ∈ γ, t ∈ apply F ξ) P =
              ultMemSet M κ lam g.val (constUltFun hκM hlamM hxM).val := by
            ext t; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
            refine and_congr_right fun htP => ?_
            rw [apply_mkConstFunc htP]
            constructor
            · rintro ⟨ξ, hξγ, htF⟩
              have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
                ((dom_eq_of_isFunc hFFunc).symm ▸ hξγ)
              obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              rw [(hiff t htP).mp htF]; exact apply_mem_codomain heFunc hξγ
            · intro hgx
              obtain ⟨ξ, hξγ, hξy⟩ := heSurj (apply g.val t) hgx
              refine ⟨ξ, hξγ, ?_⟩
              have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
                ((dom_eq_of_isFunc hFFunc).symm ▸ hξγ)
              obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              exact (hiff t htP).mpr (apply_eq_of_mem (isFunction_of_isFunc heFunc) hξy).symm
          obtain ⟨ξ, hξγ, hBU⟩ :=
            hU.exists_mem_of_sUnion_mem hκM hlamM hγκ hFM hFFunc (hCovEq.symm ▸ hAU)
          let y := apply e ξ
          have hyx : y ∈ x := apply_mem_codomain heFunc hξγ
          have hyM := TransitiveModel.trans hxM hyx
          have hBEq : apply F ξ = ultEqSet M κ lam g.val (constUltFun hκM hlamM hyM).val := by
            have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
              ((dom_eq_of_isFunc hFFunc).symm ▸ hξγ)
            obtain ⟨_, _, _, B'', hB''Q, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            have hBsub := ((TransitiveModel.mem_powersetIn hPM).mp hB''Q).2
            ext t; simp only [ultEqSet, constUltFun, ZFSet.mem_sep]
            exact ⟨fun ht => ⟨hBsub ht, by
                rw [apply_mkConstFunc (hBsub ht)]; exact (hiff t (hBsub ht)).mp ht⟩,
              fun ⟨htP, happ⟩ => (hiff t htP).mpr (by rwa [apply_mkConstFunc htP] at happ)⟩
          have hQuotEq : Quotient.mk (ultSetoid M hκM hlamM hU) g =
              Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hyM) :=
            Quotient.sound (by change ultEqSet M κ lam g.val _ ∈ U; rwa [← hBEq])
          rw [hQuotEq, ← ultrapowerEmb_eq hκM hWκ hlamM hU hyM,
            ih y hyx ((mem_vStageIn_iff hκM hκOrd).mpr
              ⟨hyM, (ZFSet.rank_lt_of_mem hyx).trans hxrk⟩)]
          exact hyx
    · intro hwx
      have hwM := TransitiveModel.trans hxM hwx
      have hwV : w ∈ vStageIn M κ :=
        (mem_vStageIn_iff hκM hκOrd).mpr ⟨hwM, (ZFSet.rank_lt_of_mem hwx).trans hxrk⟩
      rw [← ih w hwx hwV]
      exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU hwM hxM).mpr hwx

/-- Identity element `x ↦ x` in `UltFun M κ lam`. -/
def idUltFun {κ lam : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M) : UltFun M κ lam :=
  ⟨idFunc (pKappaLambdaIn M κ lam), idFunc_mem (pKappaLambdaIn_mem hκM hlamM),
   isFunction_of_isFunc (isBijection_idFunc _).1.1, dom_eq_of_isFunc (isBijection_idFunc _).1.1⟩

theorem apply_idUltFun {κ lam x : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hx : x ∈ pKappaLambdaIn M κ lam) :
    apply (idUltFun (M := M) hκM hlamM).val x = x :=
  apply_eq_of_mem (idUltFun (M := M) hκM hlamM).property.2.1 (pair_mem_idFunc.mpr ⟨hx, rfl⟩)

/-- The collapse of `[id]_U` is `j_U '' λ`: `w ∈ ultCollapse ⟦id⟧ ↔ ∃ α ∈ λ, w = j_U α`. -/
theorem mem_ultCollapse_idUltFun {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {w : ZFSet.{u}} :
    w ∈ ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (idUltFun hκM hlamM)) ↔
      ∃ α ∈ lam, w = ultrapowerEmb M hκM hWκ hlamM hU α := by
  rw [mem_ultCollapse]
  constructor
  · rintro ⟨z, hz, rfl⟩
    induction z using Quotient.inductionOn with
    | _ g =>
      have hAU : ultMemSet M κ lam g.val (idUltFun hκM hlamM).val ∈ U := hz
      let A := ultMemSet M κ lam g.val (idUltFun hκM hlamM).val
      have hAM := (hU.mem_subset_pKappaLambda hκM hlamM hAU).1
      let g' := restrict g.val A
      have hg'M : g' ∈ M := restrict_mem g.property.1 hAM
      have hg'Func : ZFSet.IsFunc A lam g' := by
        refine ⟨fun p hp => ?_, fun x hxA => ?_⟩
        · obtain ⟨hpg, x, hxA, y, rfl⟩ := mem_restrict.mp hp
          have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hxA).1
          have hyx : y ∈ x := by
            have h1 := (ZFSet.mem_sep.mp hxA).2
            rw [apply_idUltFun hκM hlamM hxP, apply_eq_of_mem g.property.2.1 hpg] at h1
            exact h1
          exact ZFSet.pair_mem_prod.mpr ⟨hxA, ((mem_pKappaLambdaIn hlamM).mp hxP).2.1 hyx⟩
        · have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hxA).1
          refine ⟨apply g.val x, pair_mem_restrict.mpr
            ⟨pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact hxP), hxA⟩,
            fun y hy => (apply_eq_of_mem g.property.2.1 (pair_mem_restrict.mp hy).1).symm⟩
      have hreg : ∀ x ∈ A, apply g' x ∈ x := fun x hxA => by
        have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hxA).1
        rw [apply_restrict g.property.2.1 (by rw [g.property.2.2]; exact hxP) hxA]
        have h1 := (ZFSet.mem_sep.mp hxA).2
        rwa [apply_idUltFun hκM hlamM hxP] at h1
      obtain ⟨α, hαlam, hCU⟩ := hU.normal A hAU g' hg'M hg'Func hreg
      have hαM := TransitiveModel.trans hlamM hαlam
      have hEqU : ultEqSet M κ lam g.val (constUltFun hκM hlamM hαM).val ∈ U := by
        refine hU.mem_of_superset hκM hlamM hCU
          (ultEqSet_mem hκM hlamM g.property.1 g.property.2.1 g.property.2.2
            (constUltFun hκM hlamM hαM).property.1 (constUltFun hκM hlamM hαM).property.2.1
            (constUltFun hκM hlamM hαM).property.2.2) ZFSet.sep_subset fun x hxC => ?_
        obtain ⟨hxA, happ⟩ := ZFSet.mem_sep.mp hxC
        have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hxA).1
        refine ZFSet.mem_sep.mpr ⟨hxP, ?_⟩
        rw [constUltFun, apply_mkConstFunc hxP, ← happ,
          apply_restrict g.property.2.1 (by rw [g.property.2.2]; exact hxP) hxA]
      have hQEq : Quotient.mk (ultSetoid M hκM hlamM hU) g =
          Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hαM) :=
        Quotient.sound hEqU
      exact ⟨α, hαlam, by rw [hQEq, ultrapowerEmb_eq hκM hWκ hlamM hU hαM]⟩
  · rintro ⟨α, hαlam, rfl⟩
    have hαM := TransitiveModel.trans hlamM hαlam
    refine ⟨Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hαM), ?_,
      (ultrapowerEmb_eq hκM hWκ hlamM hU hαM).symm⟩
    have hEq : ultMemSet M κ lam (constUltFun hκM hlamM hαM).val (idUltFun hκM hlamM).val =
        ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M κ lam) := by
      ext x; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
      refine and_congr_right fun hxP => ?_
      rw [apply_mkConstFunc hxP, apply_idUltFun hκM hlamM hxP]
    change ultMemSet M κ lam (constUltFun hκM hlamM hαM).val (idUltFun hκM hlamM).val ∈ U
    rw [hEq]
    exact hU.fine α hαlam

private theorem isBijection_invFunc {A B f : ZFSet.{u}} (hf : IsBijection A B f) :
    IsBijection B A (invFunc A B f) ∧
    (∀ a ∈ A, apply (invFunc A B f) (apply f a) = a) := by
  have hfFn := isFunction_of_isFunc hf.1.1
  have hfDom := dom_eq_of_isFunc hf.1.1
  have hInvFunc : ZFSet.IsFunc B A (invFunc A B f) := by
    refine ⟨ZFSet.sep_subset, fun b hb => ?_⟩
    obtain ⟨a, haA, hab⟩ := hf.2.2 b hb
    refine ⟨a, pair_mem_invFunc.mpr ⟨haA, hb, hab⟩, fun a' ha' => ?_⟩
    obtain ⟨ha'A, _, ha'b⟩ := pair_mem_invFunc.mp ha'
    exact hf.1.2 a' ha'A a haA b hb ha'b hab
  refine ⟨⟨⟨hInvFunc, fun b₁ _ b₂ _ a _ h1 h2 =>
      hfFn.2 a b₁ b₂ (pair_mem_invFunc.mp h1).2.2 (pair_mem_invFunc.mp h2).2.2⟩,
    hInvFunc, fun a haA => ⟨apply f a, apply_mem_codomain hf.1.1 haA,
      pair_mem_invFunc.mpr ⟨haA, apply_mem_codomain hf.1.1 haA,
        pair_apply_mem hfFn (hfDom.symm ▸ haA)⟩⟩⟩, fun a haA => ?_⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hInvFunc)
    (pair_mem_invFunc.mpr ⟨haA, apply_mem_codomain hf.1.1 haA,
      pair_apply_mem hfFn (hfDom.symm ▸ haA)⟩)

/-- **`ordCollapse (ultCollapse ⟦id⟧)` sends `j_U α` to `α` for all `α ∈ λ`**, so `ordType S = λ`,
the graph `{(α, j_U α) | α ∈ λ}` belongs to `N_U`, and **`λ ∈ j_U κ`**! -/
theorem ultrapower_idCollapse_and_j_kappa_gt_lambda {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    let N := ultrapowerCarrier M hκM hWκ hlamM hU
    let j := ultrapowerEmb M hκM hWκ hlamM hU
    let S := ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (idUltFun hκM hlamM))
    (∀ α ∈ lam, ordCollapse S (j α) = α) ∧
    ordType S = lam ∧
    (∃ e ∈ N, IsBijection lam S e ∧ ∀ α ∈ lam, apply e α = j α) ∧
    lam ∈ j κ := by
  intro N j S
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hSN : S ∈ N := ⟨_, rfl⟩
  have hSOrd : ∀ w ∈ S, ZFSet.IsOrdinal w := fun w hw => by
    obtain ⟨α, hα, rfl⟩ := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mp hw
    exact ultrapowerEmb_isOrdinal hκM hWκ hlamM hU (TransitiveModel.trans hlamM hα) (hlamOrd.mem hα)
  have hCol : ∀ α ∈ lam, ordCollapse S (j α) = α := by
    intro α hα
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have hαM := TransitiveModel.trans hlamM hα
      ext z
      rw [mem_ordCollapse]
      constructor
      · rintro ⟨y, hyj, hyS, rfl⟩
        obtain ⟨β, hβlam, rfl⟩ := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mp hyS
        have hβα : β ∈ α :=
          (ultrapowerEmb_mem_iff hκM hWκ hlamM hU (TransitiveModel.trans hlamM hβlam) hαM).mp hyj
        rw [ih β hβα hβlam]
        exact hβα
      · intro hzα
        have hzlam := hlamOrd.isTransitive.mem_trans hzα hα
        have hzM := TransitiveModel.trans hlamM hzlam
        refine ⟨j z, (ultrapowerEmb_mem_iff hκM hWκ hlamM hU hzM hαM).mpr hzα,
          (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mpr ⟨z, hzlam, rfl⟩, ih z hzα hzlam⟩
  have hOTEq : ordType S = lam := by
    ext α; rw [mem_ordType]
    constructor
    · rintro ⟨w, hwS, rfl⟩
      obtain ⟨β, hβlam, rfl⟩ := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mp hwS
      rwa [hCol β hβlam]
    · intro hα
      exact ⟨j α, (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mpr ⟨α, hα, rfl⟩, hCol α hα⟩
  obtain ⟨hOTN, c, hcN, hcBij, hcApp⟩ := ordCollapse_graph_mem (M := N) hSN hSOrd
  rw [hOTEq] at hOTN hcBij
  let e := invFunc S lam c
  have heN : e ∈ N := invFunc_mem (M := N) hSN hOTN hcN
  obtain ⟨heBij, heInv⟩ := isBijection_invFunc hcBij
  have heApp : ∀ α ∈ lam, apply e α = j α := fun α hα => by
    have hjaS : j α ∈ S := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mpr ⟨α, hα, rfl⟩
    have h1 := heInv (j α) hjaS
    rwa [hcApp (j α) hjaS, hCol α hα] at h1
  -- Finally prove `lam ∈ j κ`!
  -- By Łoś on `idUltFun` and `constUltFun κ`, `∃ γ ∈ j κ, HasInjectionIn N S γ`.
  have hSInjN : ∃ γ ∈ j κ, HasInjectionIn N S γ := by
    let φ : ZFFormula := bex 1 (hasInjectionF 1 0)
    let ρ : ℕ → UltFun M κ lam := fun | 0 => idUltFun hκM hlamM | _ => constUltFun hκM hlamM hκM
    have hAll : ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x))
        (pKappaLambdaIn M κ lam) = pKappaLambdaIn M κ lam := by
      ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]
      intro hxP
      have hMT := TransitiveModel.trans (M := M)
      rw [realize_bex_of_transitive hMT (by simp only [constUltFun, apply_mkConstFunc hxP, hκM, ρ])]
      simp only [ρ, constUltFun, apply_mkConstFunc hxP]
      obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
      refine ⟨γ, hγκ, ?_⟩
      rw [realize_hasInjectionF hMT
        (by simpa only [envCons_succ, apply_idUltFun hκM hlamM hxP] using hxM) (hMT hκM hγκ)]
      simpa only [envCons_succ, apply_idUltFun hκM hlamM hxP, envCons_zero] using hxγ
    have hN := (realize_ultrapowerCarrier_iff_los hκM hWκ hlamM hU φ ρ).mpr
      (by rw [hAll]; exact hU.top_mem)
    have hNT := TransitiveModel.trans (M := N)
    rw [realize_bex_of_transitive hNT (by
      simpa [ρ, ultrapowerEmb_eq hκM hWκ hlamM hU hκM] using
        ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM)] at hN
    obtain ⟨γ, hγjκ, hInj⟩ := hN
    have hγjκ' : γ ∈ j κ := by simpa [ρ, j, ultrapowerEmb_eq hκM hWκ hlamM hU hκM] using hγjκ
    rw [realize_hasInjectionF hNT (by simpa [ρ, S] using hSN)
      (hNT (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM) hγjκ')] at hInj
    exact ⟨γ, hγjκ', hInj⟩
  obtain ⟨γ, hγjκ, hSγ⟩ := hSInjN
  have hjκN : j κ ∈ N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hγN : γ ∈ N := TransitiveModel.trans hjκN hγjκ
  have hlamγ : HasInjectionIn N lam γ :=
    hasInjectionIn_trans (M := N) hOTN hSN hγN ⟨e, heN, heBij.1⟩ hSγ
  have hjκCard : IsCardinalIn N (j κ) := by
    have hMCard : Realize M (.and (isOrdinal 0) (ball 0 (.not (hasInjectionF 1 0))))
        (fun _ => κ) := by
      rw [realize_and, realize_isOrdinal TransitiveModel.trans hκM,
        realize_ball_of_transitive TransitiveModel.trans hκM]
      refine ⟨hκCard.1, fun α hα => ?_⟩
      rw [realize_not, realize_hasInjectionF TransitiveModel.trans (by simpa using hκM)
        (TransitiveModel.trans hκM hα)]
      exact hκCard.2 α hα
    have hNCard := (ultrapowerEmb_elementary hκM hWκ hlamM hU _ _ (fun _ => hκM)).mp hMCard
    rw [realize_and, realize_isOrdinal TransitiveModel.trans hjκN,
      realize_ball_of_transitive TransitiveModel.trans hjκN] at hNCard
    refine ⟨hNCard.1, fun α hα => ?_⟩
    have h := hNCard.2 α hα
    rw [realize_not, realize_hasInjectionF TransitiveModel.trans (by simpa using hjκN)
      (TransitiveModel.trans hjκN hα)] at h
    exact h
  have hlamLt : lam ∈ j κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hlamOrd hjκCard.1 with hlt | heq | hgt
    · exact hlt
    · exact (hjκCard.2 γ hγjκ (heq ▸ hlamγ)).elim
    · exact (hjκCard.2 γ hγjκ (hasInjectionIn_trans (M := N) hjκN hOTN hγN
        (hasInjectionIn_of_subset (M := N) hjκN (hlamOrd.isTransitive _ hgt)) hlamγ)).elim
  exact ⟨hCol, hOTEq, ⟨e, heN, heBij, heApp⟩, hlamLt⟩

theorem j_U_kappa_gt_lambda {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    lam ∈ ultrapowerEmb M hκM hWκ hlamM hU κ :=
  (ultrapower_idCollapse_and_j_kappa_gt_lambda hκM hWκ hκCard hlamM hlamOrd hU).2.2.2

/-- First-order formula expressing `IsFunction v_f`. -/
def ZFFormula.isFunctionF (f : ℕ) : ZFFormula :=
  .and (ball f (bex 0 (bex 0 (bex 2 (bex 0 (isPair 2 0 4))))))
    (ball f (ball 0 (ball 0 (ball 2 (ball 0
      ((isPair 2 0 4).imp (ball (f + 5) (ball 0 (ball 0 ((isPair 5 0 2).imp (.eq 3 0)))))))))))

theorem realize_isFunctionF {f : ℕ} {ρ : ℕ → ZFSet.{u}} (hfM : ρ f ∈ M) :
    Realize M (isFunctionF f) ρ ↔ IsFunction (ρ f) := by
  have hT := TransitiveModel.trans (M := M)
  unfold isFunctionF IsFunction
  rw [realize_and, realize_ball_of_transitive hT hfM, realize_ball_of_transitive hT hfM]
  refine and_congr ?_ ?_
  · refine forall_congr' fun p => imp_congr_right fun hpf => ?_
    have hpM := hT hfM hpf
    rw [realize_bex_of_transitive hT hpM]
    constructor
    · rintro ⟨u, hup, hu⟩
      rw [realize_bex_of_transitive hT (hT hpM hup)] at hu
      obtain ⟨a, hau, ha⟩ := hu
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hpM)] at ha
      obtain ⟨v, hvp, hv⟩ := ha
      rw [realize_bex_of_transitive hT (hT hpM hvp)] at hv
      obtain ⟨b, _, hb⟩ := hv
      rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hpM)] at hb
      exact ⟨a, b, hb⟩
    · rintro ⟨a, b, rfl⟩
      refine ⟨{a}, ZFSet.mem_pair.mpr (Or.inl rfl), ?_⟩
      rw [realize_bex_of_transitive hT (hT hpM (ZFSet.mem_pair.mpr (Or.inl rfl)))]
      refine ⟨a, ZFSet.mem_singleton.mpr rfl, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hpM)]
      refine ⟨{a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
      rw [realize_bex_of_transitive hT (hT hpM (ZFSet.mem_pair.mpr (Or.inr rfl)))]
      exact ⟨b, ZFSet.mem_pair.mpr (Or.inr rfl),
        (realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hpM)).mpr rfl⟩
  · constructor
    · intro h a b₁ b₂ h1 h2
      have hp1M := hT hfM h1
      have hp2M := hT hfM h2
      have h' := h (ZFSet.pair a b₁) h1
      rw [realize_ball_of_transitive hT hp1M] at h'
      have h' := h' {a} (ZFSet.mem_pair.mpr (Or.inl rfl))
      rw [realize_ball_of_transitive hT (hT hp1M (ZFSet.mem_pair.mpr (Or.inl rfl)))] at h'
      have h' := h' a (ZFSet.mem_singleton.mpr rfl)
      rw [realize_ball_of_transitive hT (by simpa using hp1M)] at h'
      have h' := h' {a, b₁} (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_ball_of_transitive hT (hT hp1M (ZFSet.mem_pair.mpr (Or.inr rfl)))] at h'
      have h' := h' b₁ (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_imp, realize_isPair hT (by simpa using hp1M)] at h'
      have h' := h' rfl
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hfM)] at h'
      have h' := h' (ZFSet.pair a b₂) h2
      rw [realize_ball_of_transitive hT hp2M] at h'
      have h' := h' {a, b₂} (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_ball_of_transitive hT (hT hp2M (ZFSet.mem_pair.mpr (Or.inr rfl)))] at h'
      have h' := h' b₂ (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_imp, realize_isPair hT (by simpa using hp2M), realize_eq] at h'
      exact h' rfl
    · intro h p₁ hp₁
      have hp1M := hT hfM hp₁
      rw [realize_ball_of_transitive hT hp1M]; intro u₁ hu₁
      rw [realize_ball_of_transitive hT (hT hp1M hu₁)]; intro a _
      rw [realize_ball_of_transitive hT (by simpa using hp1M)]; intro v₁ hv₁
      rw [realize_ball_of_transitive hT (hT hp1M hv₁)]; intro b₁ _
      rw [realize_imp, realize_isPair hT (by simpa using hp1M)]; intro heq₁
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hfM)]; intro p₂ hp₂
      have hp2M := hT hfM hp₂
      rw [realize_ball_of_transitive hT hp2M]; intro v₂ hv₂
      rw [realize_ball_of_transitive hT (hT hp2M hv₂)]; intro b₂ _
      rw [realize_imp, realize_isPair hT (by simpa using hp2M), realize_eq]; intro heq₂
      exact h a b₁ b₂ (heq₁ ▸ hp₁) (heq₂ ▸ hp₂)

/-- First-order formula expressing `v_d = dom v_f`. -/
def ZFFormula.isDomF (f d : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (d + 1)).iff (memDomF 0 (f + 1)))

theorem realize_isDomF {f d : ℕ} {ρ : ℕ → ZFSet.{u}} (hfM : ρ f ∈ M) (hdM : ρ d ∈ M) :
    Realize M (isDomF f d) ρ ↔ ρ d = dom (ρ f) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isDomF, realize_all]
  constructor
  · intro hall
    ext a
    constructor
    · intro had
      have h := hall a (hT hdM had)
      rw [realize_iff, realize_mem, realize_memDomF (by simpa only [envCons_succ] using hfM)] at h
      exact h.mp had
    · intro haDom
      have h := hall a (hT (dom_mem hfM) haDom)
      rw [realize_iff, realize_mem, realize_memDomF (by simpa only [envCons_succ] using hfM)] at h
      exact h.mpr haDom
  · intro heq a _
    rw [realize_iff, realize_mem, realize_memDomF (by simpa only [envCons_succ] using hfM)]
    simp only [envCons_zero, envCons_succ, heq]

/-- First-order formula expressing `v_V = vStageIn M v_α` (for an ordinal `ρ α ∈ M`). -/
def ZFFormula.isVStageF (α V : ℕ) : ZFFormula :=
  .ex (.and (isSucc (α + 1) 0)
    (.ex (.and (isFunctionF 0)
      (.and (isDomF 0 1)
        (.and (ball 1 (all ((ZFFormula.ex (.and (pairMemF 2 0 3) (.mem 1 0))).iff
            (bex 1 (.ex (.and (pairMemF 1 0 4) (subset 2 0)))))))
          (pairMemF (α + 2) (V + 2) 0))))))

theorem realize_isVStageF {α V : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hαM : ρ α ∈ M) (hαOrd : ZFSet.IsOrdinal (ρ α)) (_hVM : ρ V ∈ M) :
    Realize M (isVStageF α V) ρ ↔ ρ V = vStageIn M (ρ α) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isVStageF, realize_ex]
  constructor
  · rintro ⟨s, hsM, hSucc, r, hrM, hrFn, hrDom, hStep, hPair⟩
    rw [realize_isSucc hT (by simpa only [envCons_succ] using hαM) hsM] at hSucc
    simp only [envCons_zero, envCons_succ] at hSucc
    rw [realize_isFunctionF hrM] at hrFn
    rw [realize_isDomF hrM (by simpa only [envCons_succ, envCons_zero] using hsM)] at hrDom
    rw [realize_pairMemF hrM] at hPair
    simp only [envCons_zero, envCons_succ] at hrDom hPair
    rw [realize_ball_of_transitive hT (by simpa using hsM)] at hStep
    have hsOrd : ZFSet.IsOrdinal s := hSucc ▸ ZFSet.isOrdinal_succ hαOrd
    have hEq : ∀ β, β ∈ s → apply r β = vStageIn M β := by
      intro β
      induction β using ZFSet.inductionOn with
      | h β ih =>
        intro hβs
        have hβM := hT hsM hβs
        have hβOrd := hsOrd.mem hβs
        have hStepβ := hStep β hβs
        rw [realize_all] at hStepβ
        have hAppβM : apply r β ∈ M := apply_mem hrM hβM
        ext y
        rw [mem_vStageIn_iff hβM hβOrd]
        constructor
        · intro hyApp
          have hyM := hT hAppβM hyApp
          have hyStep := hStepβ y hyM
          rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hβM)] at hyStep
          have hLHS : ∃ v ∈ M, Realize M (.and (pairMemF 2 0 3) (.mem 1 0))
              (envCons v (envCons y (envCons β (envCons r (envCons s ρ))))) := by
            refine ⟨apply r β, hAppβM, ?_⟩
            rw [realize_and, realize_pairMemF (by simpa using hrM), realize_mem]
            exact ⟨pair_apply_mem hrFn (hrDom.symm ▸ hβs), hyApp⟩
          obtain ⟨η, hηβ, hη⟩ := hyStep.mp hLHS
          rw [realize_ex] at hη
          obtain ⟨u, _, hu⟩ := hη
          rw [realize_and, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hrM),
            realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hyM)] at hu
          have hηs := hsOrd.isTransitive.mem_trans hηβ hβs
          have huEq : u = vStageIn M η := (apply_eq_of_mem hrFn hu.1).symm.trans (ih η hηβ hηs)
          refine ⟨hyM, ?_⟩
          have hyLe : y.rank ≤ η.rank := by
            rw [ZFSet.rank_le_iff]; intro z hzy
            exact ((mem_vStageIn_iff (hT hβM hηβ) (hβOrd.mem hηβ)).mp (huEq ▸ hu.2 hzy)).2
          exact lt_of_le_of_lt hyLe (ZFSet.rank_lt_of_mem hηβ)
        · rintro ⟨hyM, hyrk⟩
          have hyStep := hStepβ y hyM
          rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hβM)] at hyStep
          let η := y.rank.toZFSet
          have hηβ : η ∈ β := by
            rw [← hβOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨y.rank, hyrk, rfl⟩
          have hηs := hsOrd.isTransitive.mem_trans hηβ hβs
          have hηM := hT hβM hηβ
          have hRHS : ∃ η ∈ β, Realize M (.ex (.and (pairMemF 1 0 4) (subset 2 0)))
              (envCons η (envCons y (envCons β (envCons r (envCons s ρ))))) := by
            refine ⟨η, hηβ, ?_⟩
            rw [realize_ex]
            refine ⟨apply r η, apply_mem hrM hηM, ?_⟩
            rw [realize_and, realize_pairMemF (by simpa using hrM),
              realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hyM)]
            refine ⟨pair_apply_mem hrFn (hrDom.symm ▸ hηs), fun z hzy => ?_⟩
            dsimp only [envCons_zero, envCons_succ]
            rw [ih η hηβ hηs, mem_vStageIn_iff hηM (hβOrd.mem hηβ)]
            exact ⟨hT hyM hzy, by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hzy⟩
          obtain ⟨v, _, hv⟩ := hyStep.mpr hRHS
          rw [realize_and, realize_pairMemF (by simpa using hrM), realize_mem] at hv
          exact (apply_eq_of_mem hrFn hv.1) ▸ hv.2
    have hαs : ρ α ∈ s := hSucc.symm ▸ ZFSet.mem_insert _ _
    exact (apply_eq_of_mem hrFn hPair).symm.trans (hEq (ρ α) hαs)
  · intro heq
    let s := insert (ρ α) (ρ α)
    have hsM : s ∈ M := TransitiveModel.insert_mem hαM hαM
    have hsOrd : ZFSet.IsOrdinal s := ZFSet.isOrdinal_succ hαOrd
    let r := wfRecGraph (vStageStep M) s
    have hrM : r ∈ M := wfRecGraph_mem (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep hsM
    have hrFn : IsFunction r := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
      · obtain ⟨β, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨β, vStageIn M β, rfl⟩
      · obtain ⟨β₁, _, h1'⟩ := mem_wfRecGraph.mp h1
        obtain ⟨β₂, _, h2'⟩ := mem_wfRecGraph.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2'
        rfl
    have hrDom : dom r = s := by
      ext β; rw [mem_dom]
      constructor
      · rintro ⟨w, hw⟩; obtain ⟨β', hβ', hp⟩ := mem_wfRecGraph.mp hw
        exact (ZFSet.pair_inj.mp hp).1 ▸ hβ'
      · intro hβ; exact ⟨vStageIn M β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩⟩
    have hrApp : ∀ β ∈ s, apply r β = vStageIn M β := fun β hβ =>
      apply_eq_of_mem hrFn (mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩)
    refine ⟨s, hsM, (realize_isSucc hT (by simpa only [envCons_succ] using hαM) hsM).mpr rfl,
      r, hrM, (realize_isFunctionF hrM).mpr hrFn,
      (realize_isDomF hrM (by simpa using hsM)).mpr hrDom.symm, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hsM)]
      intro β hβs
      have hβM := hT hsM hβs
      have hβOrd := hsOrd.mem hβs
      rw [realize_all]
      intro y hyM
      rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hβM)]
      constructor
      · rintro ⟨v, _, hv⟩
        rw [realize_and, realize_pairMemF (by simpa using hrM), realize_mem] at hv
        have hvEq : v = vStageIn M β := (apply_eq_of_mem hrFn hv.1).symm.trans (hrApp β hβs)
        obtain ⟨_, hyrk⟩ := (mem_vStageIn_iff hβM hβOrd).mp (hvEq ▸ hv.2)
        let η := y.rank.toZFSet
        have hηβ : η ∈ β := by
          rw [← hβOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨y.rank, hyrk, rfl⟩
        have hηs := hsOrd.isTransitive.mem_trans hηβ hβs
        refine ⟨η, hηβ, ?_⟩
        rw [realize_ex]
        refine ⟨vStageIn M η, vStageIn_mem (hT hβM hηβ), ?_⟩
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hrM),
          realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hyM)]
        exact ⟨mem_wfRecGraph.mpr ⟨η, hηs, rfl⟩, fun z hzy =>
          (mem_vStageIn_iff (hT hβM hηβ) (hβOrd.mem hηβ)).mpr
            ⟨hT hyM hzy, by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hzy⟩⟩
      · rintro ⟨η, hηβ, hη⟩
        rw [realize_ex] at hη
        obtain ⟨u, _, hu⟩ := hη
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hrM),
          realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hyM)] at hu
        have hηs := hsOrd.isTransitive.mem_trans hηβ hβs
        have huEq : u = vStageIn M η := (apply_eq_of_mem hrFn hu.1).symm.trans (hrApp η hηs)
        have hyrk : y.rank < β.rank := by
          have hle : y.rank ≤ η.rank := by
            rw [ZFSet.rank_le_iff]; intro z hzy
            exact ((mem_vStageIn_iff (hT hβM hηβ) (hβOrd.mem hηβ)).mp (huEq ▸ hu.2 hzy)).2
          exact lt_of_le_of_lt hle (ZFSet.rank_lt_of_mem hηβ)
        refine ⟨vStageIn M β, vStageIn_mem hβM, ?_⟩
        rw [realize_and, realize_pairMemF (by simpa using hrM), realize_mem]
        exact ⟨mem_wfRecGraph.mpr ⟨β, hβs, rfl⟩, (mem_vStageIn_iff hβM hβOrd).mpr ⟨hyM, hyrk⟩⟩
    · rw [realize_pairMemF hrM]
      simp only [envCons_zero, envCons_succ, heq]
      exact mem_wfRecGraph.mpr ⟨ρ α, ZFSet.mem_insert _ _, rfl⟩

/-- `j_U (vStageIn M α) = vStageIn N_U (j_U α)` for every ordinal `α ∈ M`. -/
theorem ultrapowerEmb_vStageIn {κ lam U α : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    letI : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    ultrapowerEmb M hκM hWκ hlamM hU (vStageIn M α) =
      vStageIn (ultrapowerCarrier M hκM hWκ hlamM hU) (ultrapowerEmb M hκM hWκ hlamM hU α) := by
  let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
    transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  let ρ : ℕ → ZFSet.{u} := fun | 0 => α | _ => vStageIn M α
  have hρ : ∀ i, ρ i ∈ M := fun | 0 => hαM | _ + 1 => vStageIn_mem hαM
  have hM : Realize M (isVStageF 0 1) ρ := (realize_isVStageF hαM hαOrd (vStageIn_mem hαM)).mpr rfl
  have hN := (ultrapowerEmb_elementary hκM hWκ hlamM hU (isVStageF 0 1) ρ hρ).mp hM
  exact (realize_isVStageF (M := ultrapowerCarrier M hκM hWκ hlamM hU)
    (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hαM)
    (ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hαM hαOrd)
    (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU (vStageIn_mem hαM))).mp hN

private theorem ultrapower_lambda_closed_choose_reps {κ lam U s V π : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hsM : s ∈ M) (hsFn : IsFunction s) (hsDom : dom s = lam)
    (hVM : V ∈ M) (hπM : π ∈ M)
    (hπ : IsUltCollapseApprox (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) π)
    (hRepEx : ∀ α ∈ lam, ∃ g ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V,
      apply π g = apply s α) :
    ∃ G ∈ M, ZFSet.IsFunc lam (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) G ∧
      ∀ α ∈ lam, apply G α ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V ∧
        apply π (apply G α) = apply s α := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let D := TransitiveModel.funsIn M P V
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  obtain ⟨μ, hμM, hμOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hDM
  let G := ZFSet.sep (fun p => ∃ α ∈ lam, ∃ g ∈ D, p = ZFSet.pair α g ∧
      ∃ y ∈ ran s, ZFSet.pair α y ∈ s ∧ ZFSet.pair g y ∈ π ∧
      ∃ ξ ∈ μ, ZFSet.pair ξ g ∈ e ∧
        ∀ η ∈ ξ, ∀ g' ∈ D, ZFSet.pair η g' ∈ e → ZFSet.pair g' y ∉ π) (ZFSet.prod lam D)
  have hGM : G ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=lam, 2=D, 3=s, 4=π, 5=μ, 6=e`
        ∃ α ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair α g ∧
          ∃ y ∈ ran (ρ 3), ZFSet.pair α y ∈ ρ 3 ∧ ZFSet.pair g y ∈ ρ 4 ∧
          ∃ ξ ∈ ρ 5, ZFSet.pair ξ g ∈ ρ 6 ∧
            ∀ η ∈ ξ, ∀ g' ∈ ρ 2, ZFSet.pair η g' ∈ ρ 6 → ZFSet.pair g' y ∉ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_ran 5
            ((PureDelta0.pair_mem 2 0 6).and
              ((PureDelta0.pair_mem 1 0 7).and
                (PureDelta0.bex 8
                  ((PureDelta0.pair_mem 0 2 10).and
                    (PureDelta0.ball 0 (PureDelta0.ball 7
                      ((PureDelta0.pair_mem 1 0 12).imp
                        (PureDelta0.pair_mem 0 3 10).not))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [lam, D, s, π, μ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hlamM hDM)
  have hGFunc : ZFSet.IsFunc lam D G := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    have hps := pair_apply_mem hsFn (hsDom.symm ▸ hα)
    have hyRan : apply s α ∈ ran s := mem_ran.mpr ⟨α, hps⟩
    obtain ⟨g₀, hg₀D, hg₀Eq⟩ := hRepEx α hα
    obtain ⟨ξ₀, hξ₀μ, hξ₀g₀⟩ := heSurj g₀ hg₀D
    let E : Set Ordinal.{u} := { rk | ∃ ξ ∈ μ, rk = ξ.rank ∧ ∃ g ∈ D,
      ZFSet.pair ξ g ∈ e ∧ ZFSet.pair g (apply s α) ∈ π }
    have hpg₀ : ZFSet.pair g₀ (apply s α) ∈ π :=
      hg₀Eq ▸ pair_apply_mem hπ.1 (by rw [hπ.2.1]; exact hg₀D)
    obtain ⟨ξ, hξμ, hξr, g, hgD, hξg, hgy⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) E
        ⟨ξ₀.rank, ξ₀, hξ₀μ, rfl, g₀, hg₀D, hξ₀g₀, hpg₀⟩
    have hMin : ∀ η ∈ ξ, ∀ g' ∈ D, ZFSet.pair η g' ∈ e → ZFSet.pair g' (apply s α) ∉ π :=
      fun η hη g' hg' hηg' hg'y =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) E
          ⟨η, hμOrd.isTransitive.mem_trans hη hξμ, rfl, g', hg', hηg', hg'y⟩
          (hξr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hgD⟩, α, hα, g, hgD, rfl,
      apply s α, hyRan, hps, hgy, ξ, hξμ, hξg, hMin⟩, fun g₁ hg₁ => ?_⟩
    obtain ⟨_, _, _, _, _, hp, y₁, _, hαy₁, hg₁y₁, ξ₁, hξ₁μ, hξ₁g₁, hMin₁⟩ := ZFSet.mem_sep.mp hg₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hyEq : y₁ = apply s α := (apply_eq_of_mem hsFn hαy₁).symm
    subst hyEq
    have hg₁D : g₁ ∈ D := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hg₁)).2
    have hξEq : ξ₁ = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hμOrd.mem hξ₁μ) (hμOrd.mem hξμ) with
        hlt | heq | hgt
      · exact (hMin ξ₁ hlt g₁ hg₁D hξ₁g₁ hg₁y₁).elim
      · exact heq
      · exact (hMin₁ ξ hgt g hgD hξg hgy).elim
    subst hξEq
    exact (isFunction_of_isFunc heFunc).2 ξ₁ g₁ g hξ₁g₁ hξg
  refine ⟨G, hGM, hGFunc, fun α hα => ?_⟩
  have hpg := pair_apply_mem (isFunction_of_isFunc hGFunc) ((dom_eq_of_isFunc hGFunc).symm ▸ hα)
  obtain ⟨_, _, _, _, _, hp, y, _, hαy, hgy, _⟩ := ZFSet.mem_sep.mp hpg
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨apply_mem_codomain hGFunc hα,
    (apply_eq_of_mem hπ.1 hgy).trans (apply_eq_of_mem hsFn hαy).symm⟩

private theorem ultrapower_lambda_closed_build_H {κ lam V G : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hVM : V ∈ M) (hGM : G ∈ M)
    (hGFunc : ZFSet.IsFunc lam (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) G) :
    ∃ H : UltFun M κ lam,
      ∀ x ∈ pKappaLambdaIn M κ lam, ZFSet.IsFunc x V (apply H.val x) ∧
        ∀ α ∈ x, ZFSet.pair α (apply (apply G α) x) ∈ apply H.val x := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let D := TransitiveModel.funsIn M P V
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  let W := TransitiveModel.powersetIn M (ZFSet.prod lam V)
  have hWM : W ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hlamM hVM)
  let H := ZFSet.sep (fun p => ∃ x ∈ P, ∃ f ∈ W, p = ZFSet.pair x f ∧
      ZFSet.IsFunc x V f ∧ ∀ α ∈ x, ∀ y ∈ V, ZFSet.pair α y ∈ f ↔
        ∃ g ∈ D, ZFSet.pair α g ∈ G ∧ ZFSet.pair x y ∈ g) (ZFSet.prod P W)
  have hHM : H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=P, 2=W, 3=V, 4=D, 5=G`
        ∃ x ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair x f ∧ ZFSet.IsFunc x (ρ 3) f ∧
          ∀ α ∈ x, ∀ y ∈ ρ 3, ZFSet.pair α y ∈ f ↔
            ∃ g ∈ ρ 4, ZFSet.pair α g ∈ ρ 5 ∧ ZFSet.pair x y ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.isFunc 1 5 0).and
            (PureDelta0.ball 1 (PureDelta0.ball 6
              ((PureDelta0.pair_mem 1 0 2).iff
                (PureDelta0.bex 8
                  ((PureDelta0.pair_mem 2 0 10).and (PureDelta0.pair_mem 4 1 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [P, W, V, D, G] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hPM hWM)
  have hHFunc : ZFSet.IsFunc P W H := by
    refine ⟨ZFSet.sep_subset, fun x hxP => ?_⟩
    have hxM := TransitiveModel.trans hPM hxP
    have hxSub : x ⊆ lam := ((mem_pKappaLambdaIn hlamM).mp hxP).2.1
    let fx := ZFSet.sep (fun p => ∃ α ∈ x, ∃ y ∈ V, p = ZFSet.pair α y ∧
        ∃ g ∈ D, ZFSet.pair α g ∈ G ∧ ZFSet.pair x y ∈ g) (ZFSet.prod x V)
    have hfxM : fx ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=p, 1=x, 2=V, 3=D, 4=G`
          ∃ α ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair α y ∧
            ∃ g ∈ ρ 3, ZFSet.pair α g ∈ ρ 4 ∧ ZFSet.pair (ρ 1) y ∈ g) :=
        PureDelta0.bex 1 (PureDelta0.bex 3
          ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 4 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := M) [x, V, D, G] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hxM hVM)
    have hfxW : fx ∈ W := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hlamM hVM)).mpr
      ⟨hfxM, fun p hp => by
        obtain ⟨α, hαx, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hxSub hαx, hyV⟩⟩
    have hfxFunc : ZFSet.IsFunc x V fx := by
      refine ⟨ZFSet.sep_subset, fun α hαx => ?_⟩
      have hαlam := hxSub hαx
      have hgD : apply G α ∈ D := apply_mem_codomain hGFunc hαlam
      have hgF := ((TransitiveModel.mem_funsIn hPM hVM).mp hgD).2
      have hαg := pair_apply_mem (isFunction_of_isFunc hGFunc)
        (by rw [dom_eq_of_isFunc hGFunc]; exact hαlam)
      have hyV := apply_mem_codomain hgF hxP
      have hxy := pair_apply_mem (isFunction_of_isFunc hgF)
        (by rw [dom_eq_of_isFunc hgF]; exact hxP)
      refine ⟨apply (apply G α) x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαx, hyV⟩,
        α, hαx, _, hyV, rfl, apply G α, hgD, hαg, hxy⟩, fun y₁ hy₁ => ?_⟩
      obtain ⟨_, _, _, _, _, hp, g₁, _, hαg₁, hxy₁⟩ := ZFSet.mem_sep.mp hy₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hgEq : g₁ = apply G α := (apply_eq_of_mem (isFunction_of_isFunc hGFunc) hαg₁).symm
      subst hgEq
      exact (apply_eq_of_mem (isFunction_of_isFunc hgF) hxy₁).symm
    have hfxIff : ∀ α ∈ x, ∀ y ∈ V, ZFSet.pair α y ∈ fx ↔
        ∃ g ∈ D, ZFSet.pair α g ∈ G ∧ ZFSet.pair x y ∈ g := fun α hαx y hyV => by
      simp only [fx, ZFSet.mem_sep, ZFSet.pair_mem_prod, hαx, hyV, true_and]
      constructor
      · rintro ⟨_, _, _, _, hp, hrest⟩; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hrest
      · intro hrest; exact ⟨α, hαx, y, hyV, rfl, hrest⟩
    refine ⟨fx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hfxW⟩,
      x, hxP, fx, hfxW, rfl, hfxFunc, hfxIff⟩, fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hf'Func, hf'Iff⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    ext p
    constructor
    · intro hp'
      obtain ⟨α, hαx, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (hf'Func.1 hp')
      exact (hfxIff α hαx y hyV).mpr ((hf'Iff α hαx y hyV).mp hp')
    · intro hp'
      obtain ⟨α, hαx, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (hfxFunc.1 hp')
      exact (hf'Iff α hαx y hyV).mpr ((hfxIff α hαx y hyV).mp hp')
  refine ⟨⟨H, hHM, isFunction_of_isFunc hHFunc, dom_eq_of_isFunc hHFunc⟩, fun x hxP => ?_⟩
  have hHpx := pair_apply_mem (isFunction_of_isFunc hHFunc)
    (by rw [dom_eq_of_isFunc hHFunc]; exact hxP)
  obtain ⟨_, _, _, _, _, hp, hfFunc, hfIff⟩ := ZFSet.mem_sep.mp hHpx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  refine ⟨hfFunc, fun α hαx => ?_⟩
  have hαlam := ((mem_pKappaLambdaIn hlamM).mp hxP).2.1 hαx
  have hgD : apply G α ∈ D := apply_mem_codomain hGFunc hαlam
  have hgF := ((TransitiveModel.mem_funsIn hPM hVM).mp hgD).2
  refine (hfIff α hαx _ (apply_mem_codomain hgF hxP)).mpr ⟨apply G α, hgD,
    pair_apply_mem (isFunction_of_isFunc hGFunc) (by rw [dom_eq_of_isFunc hGFunc]; exact hαlam),
    pair_apply_mem (isFunction_of_isFunc hgF) (by rw [dom_eq_of_isFunc hgF]; exact hxP)⟩

/-- **`λ`-Closure of the Ultrapower (`ultrapower_lambda_closed`)**: every function `s ∈ M` with
domain `λ` and all values in `N_U` belongs to `N_U`! -/
theorem ultrapower_lambda_closed {κ lam U s : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hsM : s ∈ M) (hsFn : IsFunction s) (hsDom : dom s = lam)
    (hsVal : ∀ α ∈ lam, apply s α ∈ ultrapowerCarrier M hκM hWκ hlamM hU) :
    s ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let γ := insert (ran s).rank.toZFSet (ran s).rank.toZFSet
  have hγM : γ ∈ M :=
    TransitiveModel.insert_mem (rank_toZFSet_mem (ran_mem hsM)) (rank_toZFSet_mem (ran_mem hsM))
  have hγOrd : ZFSet.IsOrdinal γ := ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)
  let V := vStageIn M γ
  have hVM : V ∈ M := vStageIn_mem hγM
  have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hγM hγOrd).mpr
    ⟨TransitiveModel.empty_mem M, by
      rw [ZFSet.rank_empty]
      have hpos : (∅ : ZFSet.{u}) ∈ γ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hγOrd with h | h | h
        · exact h
        · exfalso
          have hm : (ran s).rank.toZFSet ∈ γ := ZFSet.mem_insert _ _
          rw [← h] at hm; exact ZFSet.notMem_empty _ hm
        · exact (ZFSet.notMem_empty _ h).elim
      exact ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem hpos⟩
  have hVTrans : V.IsTransitive := fun a ha b hba => by
    obtain ⟨haM, hark⟩ := (mem_vStageIn_iff hγM hγOrd).mp ha
    exact (mem_vStageIn_iff hγM hγOrd).mpr
      ⟨TransitiveModel.trans haM hba, (ZFSet.rank_lt_of_mem hba).trans hark⟩
  let D := TransitiveModel.funsIn M P V
  obtain ⟨π, hπM, hπ⟩ := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).1
  have hRepEx : ∀ α ∈ lam, ∃ g ∈ D, apply π g = apply s α := fun α hα => by
    have hyN : apply s α ∈ N := hsVal α hα
    have hyRan : apply s α ∈ ran s := mem_ran.mpr ⟨α, pair_apply_mem hsFn (hsDom.symm ▸ hα)⟩
    have hyrk : (apply s α).rank < γ.rank :=
      (ZFSet.rank_lt_of_mem hyRan).trans (by
        have := ZFSet.rank_lt_of_mem (ZFSet.mem_insert (ran s).rank.toZFSet (ran s).rank.toZFSet)
        rwa [Ordinal.rank_toZFSet] at this)
    have hjγOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hγM hγOrd
    have hyjγ : (apply s α).rank < (ultrapowerEmb M hκM hWκ hlamM hU γ).rank := by
      have hsub := ord_subset_ultrapowerEmb hκM hWκ hlamM hU hγM hγOrd
      rcases ZFSet.IsOrdinal.mem_trichotomous hγOrd hjγOrd with hlt | heq | hgt
      · exact hyrk.trans (ZFSet.rank_lt_of_mem hlt)
      · exact heq ▸ hyrk
      · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
    have hyjV : apply s α ∈ ultrapowerEmb M hκM hWκ hlamM hU V := by
      rw [ultrapowerEmb_vStageIn hκM hWκ hlamM hU hγM hγOrd,
        mem_vStageIn_iff (M := N) (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hγM) hjγOrd]
      exact ⟨hyN, hyjγ⟩
    rw [ultrapowerEmb_eq hκM hWκ hlamM hU hVM, mem_ultCollapse] at hyjV
    obtain ⟨z, hz, hzy⟩ := hyjV
    induction z using Quotient.inductionOn with
    | _ g =>
      have hAU : ultMemSet M κ lam g.val (constUltFun hκM hlamM hVM).val ∈ U := hz
      have hInV : ∀ x ∈ ultMemSet M κ lam g.val (constUltFun hκM hlamM hVM).val,
          apply g.val x ∈ V := fun x hx => by
        have h1 := (ZFSet.mem_sep.mp hx).2
        rwa [constUltFun, apply_mkConstFunc (ZFSet.mem_sep.mp hx).1] at h1
      obtain ⟨g', hg'D, hg'Eq⟩ :=
        exists_funsIn_equiv_of_mem_range hκM hlamM hU hVM h0V g hAU hInV
      refine ⟨g'.val, hg'D, ?_⟩
      rw [← ultCollapse_eq_apply_approx hκM hWκ hlamM hU hVM hVTrans h0V hπ g' hg'D,
        Quotient.sound hg'Eq, hzy]
  obtain ⟨G, hGM, hGFunc, hGApp⟩ :=
    ultrapower_lambda_closed_choose_reps hκM hlamM hsM hsFn hsDom hVM hπM hπ hRepEx
  obtain ⟨Hf, hHProp⟩ := ultrapower_lambda_closed_build_H hκM hlamM hVM hGM hGFunc
  let hN := ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) Hf)
  have hhNN : hN ∈ N := ⟨_, rfl⟩
  let S := ultCollapse hκM hWκ hlamM hU
    (Quotient.mk (ultSetoid M hκM hlamM hU) (idUltFun hκM hlamM))
  have hhNFunc : ZFSet.IsFunc S (ultrapowerEmb M hκM hWκ hlamM hU V) hN := by
    let ρ : ℕ → UltFun M κ lam := fun | 0 => idUltFun hκM hlamM
                                      | 1 => constUltFun hκM hlamM hVM
                                      | _ => Hf
    have hAll : ZFSet.sep (fun x => Realize M (isFunc 0 1 2) (fun i => apply (ρ i).val x)) P =
        P := by
      ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]; intro hxP
      have h0M : apply (ρ 0).val x ∈ M := by
        change apply (idUltFun hκM hlamM).val x ∈ M
        rw [apply_idUltFun hκM hlamM hxP]; exact TransitiveModel.trans hPM hxP
      have h1M : apply (ρ 1).val x ∈ M := by
        change apply (mkConstFunc (pKappaLambdaIn M κ lam) V) x ∈ M
        rw [apply_mkConstFunc hxP]; exact hVM
      have h2M : apply (ρ 2).val x ∈ M := apply_mem Hf.property.1 (TransitiveModel.trans hPM hxP)
      rw [realize_isFunc TransitiveModel.trans h0M h1M h2M]
      change ZFSet.IsFunc (apply (idUltFun hκM hlamM).val x)
        (apply (mkConstFunc (pKappaLambdaIn M κ lam) V) x) (apply Hf.val x)
      rw [apply_idUltFun hκM hlamM hxP, apply_mkConstFunc hxP]
      exact (hHProp x hxP).1
    have hR := (realize_ultrapowerCarrier_iff_los hκM hWκ hlamM hU (isFunc 0 1 2) ρ).mpr
      (by rw [hAll]; exact hU.top_mem)
    have h0N : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (ρ 0)) ∈ N :=
      ⟨_, rfl⟩
    have h1N : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (ρ 1)) ∈ N :=
      ⟨_, rfl⟩
    have h2N : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (ρ 2)) ∈ N :=
      ⟨_, rfl⟩
    rw [realize_isFunc (M := N) TransitiveModel.trans h0N h1N h2N] at hR
    change ZFSet.IsFunc S
      (ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU)
        (constUltFun hκM hlamM hVM))) hN at hR
    rwa [← ultrapowerEmb_eq hκM hWκ hlamM hU hVM] at hR
  have hhNVal : ∀ α ∈ lam, ZFSet.pair (ultrapowerEmb M hκM hWκ hlamM hU α) (apply s α) ∈ hN := by
    intro α hα
    have hαM := TransitiveModel.trans hlamM hα
    have hgD := (hGApp α hα).1
    have hgF := ((TransitiveModel.mem_funsIn hPM hVM).mp hgD).2
    let gf : UltFun M κ lam := ⟨apply G α, ((TransitiveModel.mem_funsIn hPM hVM).mp hgD).1,
      isFunction_of_isFunc hgF, dom_eq_of_isFunc hgF⟩
    have hgfCol : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) gf) =
        apply s α := by
      rw [ultCollapse_eq_apply_approx hκM hWκ hlamM hU hVM hVTrans h0V hπ gf hgD]
      exact (hGApp α hα).2
    let ρ : ℕ → UltFun M κ lam := fun | 0 => constUltFun hκM hlamM hαM | 1 => gf | _ => Hf
    have hFineU := hU.fine α hα
    have hPairU : ZFSet.sep (fun x => Realize M (pairMemF 0 1 2) (fun i => apply (ρ i).val x)) P ∈
        U := by
      refine hU.mem_of_superset hκM hlamM hFineU ?_ ZFSet.sep_subset fun x hxF => ?_
      · have hD := definable_realize_apply (M := M) (pairMemF 0 1 2) 0
          (fun i => (ρ i).val) (fun i => (ρ i).property.1)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]) hPM
      · obtain ⟨hxP, hαx⟩ := ZFSet.mem_sep.mp hxF
        refine ZFSet.mem_sep.mpr ⟨hxP, ?_⟩
        rw [realize_pairMemF (apply_mem Hf.property.1 (TransitiveModel.trans hPM hxP))]
        change ZFSet.pair (apply (mkConstFunc (pKappaLambdaIn M κ lam) α) x)
          (apply (apply G α) x) ∈ apply Hf.val x
        rw [apply_mkConstFunc hxP]
        exact (hHProp x hxP).2 α hαx
    have hR := (realize_ultrapowerCarrier_iff_los hκM hWκ hlamM hU (pairMemF 0 1 2) ρ).mpr hPairU
    rw [realize_pairMemF (M := N) hhNN] at hR
    change ZFSet.pair (ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU)
      (constUltFun hκM hlamM hαM)))
      (ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) gf)) ∈ hN at hR
    rwa [← ultrapowerEmb_eq hκM hWκ hlamM hU hαM, hgfCol] at hR
  obtain ⟨_, _, ⟨eN, heNN, heNBij, heNApp⟩, _⟩ :=
    ultrapower_idCollapse_and_j_kappa_gt_lambda hκM hWκ hκCard hlamM hlamOrd hU
  have hlamN : lam ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hlamM hlamOrd
  have hSN : S ∈ N := ⟨_, rfl⟩
  have hjVN : ultrapowerEmb M hκM hWκ hlamM hU V ∈ N :=
    ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hVM
  let s' := compFunc lam S (ultrapowerEmb M hκM hWκ hlamM hU V) eN hN
  have hs'N : s' ∈ N := compFunc_mem (M := N) hlamN hSN hjVN heNN hhNN
  have hs'Eq : s' = s := by
    have hs'Func : ZFSet.IsFunc lam (ultrapowerEmb M hκM hWκ hlamM hU V) s' :=
      isFunc_compFunc heNBij.1.1 hhNFunc
    ext p
    constructor
    · intro hp
      obtain ⟨α, hα, z, hzV, rfl⟩ := ZFSet.mem_prod.mp (hs'Func.1 hp)
      obtain ⟨_, _, w, hwS, hαw, hwz⟩ := pair_mem_compFunc.mp hp
      have hwEq : w = ultrapowerEmb M hκM hWκ hlamM hU α :=
        (apply_eq_of_mem (isFunction_of_isFunc heNBij.1.1) hαw).symm.trans (heNApp α hα)
      have hzEq : z = apply s α :=
        (isFunction_of_isFunc hhNFunc).2 _ z (apply s α) (hwEq ▸ hwz) (hhNVal α hα)
      rw [hzEq]
      exact pair_apply_mem hsFn (hsDom.symm ▸ hα)
    · intro hp
      obtain ⟨α, y, rfl⟩ := hsFn.1 p hp
      have hα : α ∈ lam := hsDom ▸ mem_dom.mpr ⟨y, hp⟩
      have hyEq : y = apply s α := (apply_eq_of_mem hsFn hp).symm
      rw [hyEq]
      have hjaS : ultrapowerEmb M hκM hWκ hlamM hU α ∈ S :=
        (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mpr ⟨α, hα, rfl⟩
      have hyjV : apply s α ∈ ultrapowerEmb M hκM hWκ hlamM hU V :=
        (ZFSet.pair_mem_prod.mp (hhNFunc.1 (hhNVal α hα))).2
      exact pair_mem_compFunc.mpr ⟨hα, hyjV, ultrapowerEmb M hκM hWκ hlamM hU α, hjaS,
        heNApp α hα ▸ pair_apply_mem (isFunction_of_isFunc heNBij.1.1)
          ((dom_eq_of_isFunc heNBij.1.1).symm ▸ hα),
        hhNVal α hα⟩
  exact hs'Eq ▸ hs'N

/-- Corollary of `λ`-closure: any `X ∈ M` with `X ⊆ N_U` and `HasInjectionIn M X lam`
lies in `N_U`. -/
theorem subset_mem_ultrapower_of_hasInjectionIn {κ lam U X : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hXM : X ∈ M) (hXSub : ∀ y ∈ X, y ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hXInj : HasInjectionIn M X lam) :
    X ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x₀, hx₀⟩
  · exact TransitiveModel.empty_mem N
  · obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hXM hlamM hx₀ hXInj
    have hsN : s ∈ N := ultrapower_lambda_closed hκM hWκ hκCard hlamM hlamOrd hU hsM
      (isFunction_of_isFunc hsFunc) (dom_eq_of_isFunc hsFunc)
      (fun α hα => hXSub _ (apply_mem_codomain hsFunc hα))
    have hRanEq : ran s = X := by
      ext y; rw [mem_ran]
      exact ⟨fun ⟨α, hαy⟩ => (ZFSet.pair_mem_prod.mp (hsFunc.1 hαy)).2,
        fun hy => let ⟨α, _, hαy⟩ := hsSurj y hy; ⟨α, hαy⟩⟩
    exact hRanEq ▸ ran_mem (M := N) hsN

/-- **Agreement of `N_U` with `M` on `H(λ^+)^M`**: `heredCardLtIn M (cardSuccIn M lam) ⊆ N_U`. -/
theorem heredCardLtIn_subset_ultrapower {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    ∀ x ∈ heredCardLtIn M (cardSuccIn M lam), x ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  intro x
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro hx
    have hθM := cardSuccIn_mem (M := M) hlamM
    have hθCard := isCardinalIn_cardSuccIn (M := M) hlamM
    obtain ⟨hxM, α, hαθ, htcInj⟩ := (mem_heredCardLtIn hθM hθCard).mp hx
    have hxSub : ∀ y ∈ x, y ∈ ultrapowerCarrier M hκM hWκ hlamM hU := fun y hyx =>
      ih y hyx (heredCardLtIn_isTransitive hθM hθCard x hx hyx)
    have hxInj : HasInjectionIn M x lam :=
      hasInjectionIn_trans hxM (tc_mem hxM) hlamM (hasInjectionIn_of_subset hxM (subset_tc x))
        (hasInjectionIn_trans (tc_mem hxM) (TransitiveModel.trans hθM hαθ) hlamM htcInj
          (hasInjectionIn_of_mem_cardSuccIn hlamM hαθ))
    exact subset_mem_ultrapower_of_hasInjectionIn hκM hWκ hκCard hlamM hlamOrd hU hxM hxSub hxInj

/-! ### Restricted Ultrafilter `U₀` and Factor Embedding `k : N_{U₀} ≺ N_U` -/

/-- The projection function `x ↦ x ∩ lam₀` from `P_κ(λ)^M` to `P_κ(λ₀)^M`. -/
def projUltFun {κ lam lam₀ : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) :
    UltFun M κ lam := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let g := ZFSet.sep (fun p => ∃ x ∈ P, ∃ y ∈ P₀, p = ZFSet.pair x y ∧ y = x ∩ lam₀)
    (ZFSet.prod P P₀)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=P, 2=P₀, 3=lam₀`
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y ∧
          (∀ z ∈ y, z ∈ x ∧ z ∈ ρ 3) ∧ (∀ z ∈ x, z ∈ ρ 3 → z ∈ y)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
            (PureDelta0.ball 1 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [P, P₀, lam₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hPM hP₀M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun x => and_congr_right fun _ =>
      exists_congr fun y => and_congr_right fun _ => and_congr_right fun _ => ?_
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_inter]; exact ⟨h1 z, fun ⟨h1', h2'⟩ => h2 z h1' h2'⟩
    · intro heq; rw [heq]; exact ⟨fun z hz => ZFSet.mem_inter.mp hz,
        fun z h1 h2 => ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩
  have hgFunc : ZFSet.IsFunc P P₀ g := by
    refine ⟨ZFSet.sep_subset, fun x hxP => ?_⟩
    obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
    have hInterM : x ∩ lam₀ ∈ M := TransitiveModel.inter_mem hxM hlam₀M
    have hInterP₀ : x ∩ lam₀ ∈ P₀ := (mem_pKappaLambdaIn hlam₀M).mpr
      ⟨hInterM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ, hγκ,
        hasInjectionIn_trans hInterM hxM (TransitiveModel.trans hκM hγκ)
          (hasInjectionIn_of_subset hInterM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
    refine ⟨x ∩ lam₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hInterP₀⟩,
      x, hxP, x ∩ lam₀, hInterP₀, rfl, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hyEq⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hyEq
  exact ⟨g, hgM, isFunction_of_isFunc hgFunc, dom_eq_of_isFunc hgFunc⟩

theorem apply_projUltFun {κ lam lam₀ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hx : x ∈ pKappaLambdaIn M κ lam) :
    apply (projUltFun (M := M) hκM hlamM hlam₀M).val x = x ∩ lam₀ := by
  have hp := pair_apply_mem (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
    (by rw [(projUltFun (M := M) hκM hlamM hlam₀M).property.2.2]; exact hx)
  dsimp only [projUltFun] at hp
  obtain ⟨_, _, _, _, _, hpeq, hyEq⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
  exact hyEq

/-- `ultCollapse ⟦projUltFun⟧ = j_U '' lam₀`. -/
theorem mem_ultCollapse_projUltFun {κ lam lam₀ U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {w : ZFSet.{u}} :
    w ∈ ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (projUltFun hκM hlamM hlam₀M)) ↔
      ∃ α ∈ lam₀, w = ultrapowerEmb M hκM hWκ hlamM hU α := by
  rw [mem_ultCollapse]
  constructor
  · rintro ⟨z, hz, rfl⟩
    induction z using Quotient.inductionOn with
    | _ g =>
      have hAU : ultMemSet M κ lam g.val (projUltFun hκM hlamM hlam₀M).val ∈ U := hz
      have hInId : ultMemSet M κ lam g.val (idUltFun hκM hlamM).val ∈ U := by
        refine hU.mem_of_superset hκM hlamM hAU
          (ultMemSet_mem hκM hlamM g.property.1 g.property.2.1 g.property.2.2
            (idUltFun hκM hlamM).property.1 (idUltFun hκM hlamM).property.2.1
            (idUltFun hκM hlamM).property.2.2) ZFSet.sep_subset fun x hx => ?_
        obtain ⟨hxP, hmem⟩ := ZFSet.mem_sep.mp hx
        rw [apply_projUltFun hκM hlamM hlam₀M hxP, ZFSet.mem_inter] at hmem
        exact ZFSet.mem_sep.mpr ⟨hxP, by rw [apply_idUltFun hκM hlamM hxP]; exact hmem.1⟩
      have hwId : ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) g) ∈
          ultCollapse hκM hWκ hlamM hU
            (Quotient.mk (ultSetoid M hκM hlamM hU) (idUltFun hκM hlamM)) :=
        (ultCollapse_mem_iff hκM hWκ hlamM hU).mpr hInId
      obtain ⟨α, hαlam, hαEq⟩ := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mp hwId
      have hαM := TransitiveModel.trans hlamM hαlam
      have hQEq : Quotient.mk (ultSetoid M hκM hlamM hU) g =
          Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hαM) :=
        ultCollapse_injective hκM hWκ hlamM hU
          (hαEq.trans (ultrapowerEmb_eq hκM hWκ hlamM hU hαM))
      have hEqU : ultEqSet M κ lam g.val (constUltFun hκM hlamM hαM).val ∈ U :=
        Quotient.exact hQEq
      obtain ⟨x, hx⟩ := hU.nonempty_of_mem (hU.inter_mem _ hAU _ hEqU)
      obtain ⟨hx1, hx2⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨hxP, hmem⟩ := ZFSet.mem_sep.mp hx1
      have happ := (ZFSet.mem_sep.mp hx2).2
      rw [constUltFun, apply_mkConstFunc hxP] at happ
      rw [apply_projUltFun hκM hlamM hlam₀M hxP, happ, ZFSet.mem_inter] at hmem
      exact ⟨α, hmem.2, hαEq⟩
  · rintro ⟨α, hαlam₀, rfl⟩
    have hαM := TransitiveModel.trans hlam₀M hαlam₀
    refine ⟨Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hαM), ?_,
      (ultrapowerEmb_eq hκM hWκ hlamM hU hαM).symm⟩
    have hEq : ultMemSet M κ lam (constUltFun hκM hlamM hαM).val
        (projUltFun hκM hlamM hlam₀M).val =
        ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M κ lam) := by
      ext x; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
      refine and_congr_right fun hxP => ?_
      rw [apply_mkConstFunc hxP, apply_projUltFun hκM hlamM hlam₀M hxP, ZFSet.mem_inter,
        and_iff_left hαlam₀]
    change ultMemSet M κ lam (constUltFun hκM hlamM hαM).val
      (projUltFun hκM hlamM hlam₀M).val ∈ U
    rw [hEq]
    exact hU.fine α (hsub hαlam₀)

/-- The restricted ultrafilter `U₀ = { A ∈ 𝒫^M(P_κ(λ₀)^M) | { x ∈ P_κ(λ)^M | x ∩ λ₀ ∈ A } ∈ U }`. -/
def restrictedUltrafilter (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ lam U lam₀ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A => ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) ∈ U)
    (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₀))

theorem mem_restrictedUltrafilter {κ lam U lam₀ A : ZFSet.{u}} :
    A ∈ restrictedUltrafilter M κ lam U lam₀ ↔
      A ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₀) ∧
      ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) ∈ U := by
  unfold restrictedUltrafilter; rw [ZFSet.mem_sep]

/-- Characterization of `U₀` via the ultrapower embedding:
`A ∈ U₀ ↔ A ∈ 𝒫^M(P_κ(λ₀)^M) ∧ j_U '' λ₀ ∈ j_U A`. -/
theorem mem_restrictedUltrafilter_iff_jImage {κ lam U lam₀ A : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hAP : A ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₀)) :
    A ∈ restrictedUltrafilter M κ lam U lam₀ ↔
      ultCollapse hκM hWκ hlamM hU
        (Quotient.mk (ultSetoid M hκM hlamM hU) (projUltFun hκM hlamM hlam₀M)) ∈
      ultrapowerEmb M hκM hWκ hlamM hU A := by
  have hAM := ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlam₀M)).mp hAP).1
  rw [mem_restrictedUltrafilter, and_iff_right hAP,
    ultrapowerEmb_eq hκM hWκ hlamM hU hAM, ultCollapse_mem_iff hκM hWκ hlamM hU]
  change ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) ∈ U ↔
    ultMemSet M κ lam (projUltFun hκM hlamM hlam₀M).val (constUltFun hκM hlamM hAM).val ∈ U
  have hEq : ultMemSet M κ lam (projUltFun hκM hlamM hlam₀M).val (constUltFun hκM hlamM hAM).val =
      ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) := by
    ext x; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
    refine and_congr_right fun hxP => ?_
    rw [apply_projUltFun hκM hlamM hlam₀M hxP, apply_mkConstFunc hxP]
  rw [hEq]

theorem restrictedUltrafilter_mem {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    restrictedUltrafilter M κ lam U lam₀ ∈ M := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM : pr ∈ M := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=U, 2=P, 3=pr`
      ∃ B ∈ ρ 1, ∀ x ∈ ρ 2, x ∈ B ↔ ∃ y ∈ ρ 0, ZFSet.pair x y ∈ ρ 3) :=
    PureDelta0.bex 1 (PureDelta0.ball 3
      ((PureDelta0.mem 0 1).iff (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 6))))
  have hD1 := hRaw.toDefinable1 (M := M) [U, P, pr] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact hU.mem
    · exact hPM
    · exact hprM)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.powersetIn_mem hP₀M)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  have hChar : ∀ x ∈ P, (∃ y ∈ ρ 0, ZFSet.pair x y ∈ pr) ↔ x ∩ lam₀ ∈ ρ 0 := fun x hxP => by
    constructor
    · rintro ⟨y, hy, hxy⟩
      have hyEq : y = x ∩ lam₀ :=
        (apply_eq_of_mem (projUltFun hκM hlamM hlam₀M).property.2.1 hxy).symm.trans
          (apply_projUltFun hκM hlamM hlam₀M hxP)
      exact hyEq ▸ hy
    · intro hmem
      refine ⟨x ∩ lam₀, hmem, ?_⟩
      rw [← apply_projUltFun hκM hlamM hlam₀M hxP]
      exact pair_apply_mem (projUltFun hκM hlamM hlam₀M).property.2.1
        (by rw [(projUltFun hκM hlamM hlam₀M).property.2.2]; exact hxP)
  constructor
  · rintro ⟨B, hBU, hBiff⟩
    have hBEq : B = ZFSet.sep (fun x => x ∩ lam₀ ∈ ρ 0) P := by
      have hBsub := (hU.mem_subset_pKappaLambda hκM hlamM hBU).2
      ext x; rw [ZFSet.mem_sep]
      exact ⟨fun hxB => ⟨hBsub hxB, (hChar x (hBsub hxB)).mp ((hBiff x (hBsub hxB)).mp hxB)⟩,
        fun ⟨hxP, hm⟩ => (hBiff x hxP).mpr ((hChar x hxP).mpr hm)⟩
    exact hBEq ▸ hBU
  · intro hSepU
    exact ⟨ZFSet.sep (fun x => x ∩ lam₀ ∈ ρ 0) P, hSepU, fun x hxP => by
      rw [ZFSet.mem_sep, and_iff_right hxP, hChar x hxP]⟩

private theorem restrictedUltrafilter_pull_mem {κ lam lam₀ A : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hAM : A ∈ M) :
    ZFSet.sep (fun x => x ∩ lam₀ ∈ A) (pKappaLambdaIn M κ lam) ∈ M := by
  let P := pKappaLambdaIn M κ lam
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hprFn := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
  have hprDom := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2) :=
    PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
  have hD1 := hRaw.toDefinable1 (M := M) [A, pr] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have hEq : ZFSet.sep (fun x => x ∩ lam₀ ∈ A) P =
      ZFSet.sep (fun x => ∃ y ∈ A, ZFSet.pair x y ∈ pr) P := by
    ext x; rw [ZFSet.mem_sep, ZFSet.mem_sep]; refine and_congr_right fun hxP => ?_
    constructor
    · intro hmem; refine ⟨x ∩ lam₀, hmem, ?_⟩
      rw [← apply_projUltFun hκM hlamM hlam₀M hxP]
      exact pair_apply_mem hprFn (by rw [hprDom]; exact hxP)
    · rintro ⟨y, hy, hxy⟩
      have hyEq : y = x ∩ lam₀ :=
        (apply_eq_of_mem hprFn hxy).symm.trans (apply_projUltFun hκM hlamM hlam₀M hxP)
      exact hyEq ▸ hy
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    hPM

private theorem restrictedUltrafilter_kappa_complete {κ lam U lam₀ γ g : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hγκ : γ ∈ κ) (hgM : g ∈ M)
    (hgFunc : ZFSet.IsFunc γ (restrictedUltrafilter M κ lam U lam₀) g) :
    ZFSet.sep (fun y => ∀ ξ ∈ γ, y ∈ apply g ξ) (pKappaLambdaIn M κ lam₀) ∈
      restrictedUltrafilter M κ lam U lam₀ := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hprFn := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
  have hprDom := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.2
  have hγM := TransitiveModel.trans hκM hγκ
  let g' := ZFSet.sep (fun p => ∃ ξ ∈ γ, ∃ B ∈ U, p = ZFSet.pair ξ B ∧
      ∀ x ∈ P, x ∈ B ↔ ∃ A ∈ ran g, ZFSet.pair ξ A ∈ g ∧ ∃ y ∈ A, ZFSet.pair x y ∈ pr)
    (ZFSet.prod γ U)
  have hg'M : g' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=γ, 2=U, 3=P, 4=g, 5=pr`
        ∃ ξ ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair ξ B ∧
          ∀ x ∈ ρ 3, x ∈ B ↔ ∃ A ∈ ran (ρ 4), ZFSet.pair ξ A ∈ ρ 4 ∧
            ∃ y ∈ A, ZFSet.pair x y ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.ball 5
            ((PureDelta0.mem 0 1).iff
              (PureDelta0.bex_ran 7
                ((PureDelta0.pair_mem 3 0 8).and
                  (PureDelta0.bex 0 (PureDelta0.pair_mem 2 0 10))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [γ, U, P, g, pr] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hγM
      · exact hU.mem
      · exact hPM
      · exact hgM
      · exact hprM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hγM hU.mem)
  have hg'Func : ZFSet.IsFunc γ U g' := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hAU₀ := apply_mem_codomain hgFunc hξ
    have hBU := (mem_restrictedUltrafilter.mp hAU₀).2
    have hgFn := isFunction_of_isFunc hgFunc
    have hgDom := dom_eq_of_isFunc hgFunc
    have hChar : ∀ x ∈ P,
        (∃ A ∈ ran g, ZFSet.pair ξ A ∈ g ∧ ∃ y ∈ A, ZFSet.pair x y ∈ pr) ↔
        x ∩ lam₀ ∈ apply g ξ := fun x hxP => by
      constructor
      · rintro ⟨A, _, hξA, y, hyA, hxy⟩
        have hAEq : A = apply g ξ := (apply_eq_of_mem hgFn hξA).symm
        have hyEq : y = x ∩ lam₀ :=
          (apply_eq_of_mem hprFn hxy).symm.trans (apply_projUltFun hκM hlamM hlam₀M hxP)
        exact hAEq ▸ hyEq ▸ hyA
      · intro hmem
        have hξA := pair_apply_mem hgFn (hgDom.symm ▸ hξ)
        refine ⟨apply g ξ, mem_ran.mpr ⟨ξ, hξA⟩, hξA, x ∩ lam₀, hmem, ?_⟩
        rw [← apply_projUltFun hκM hlamM hlam₀M hxP]
        exact pair_apply_mem hprFn (by rw [hprDom]; exact hxP)
    refine ⟨ZFSet.sep (fun x => x ∩ lam₀ ∈ apply g ξ) P,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hBU⟩, ξ, hξ, _, hBU, rfl,
        fun x hxP => by rw [ZFSet.mem_sep, and_iff_right hxP, hChar x hxP]⟩,
      fun B' hB' => ?_⟩
    obtain ⟨_, _, _, B'', hB''U, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hBsub := (hU.mem_subset_pKappaLambda hκM hlamM hB''U).2
    ext x; rw [ZFSet.mem_sep]
    exact ⟨fun hx => ⟨hBsub hx, (hChar x (hBsub hx)).mp ((hiff x (hBsub hx)).mp hx)⟩,
      fun ⟨hxP, hm⟩ => (hiff x hxP).mpr ((hChar x hxP).mpr hm)⟩
  have hInterU := hU.kappa_complete γ hγκ g' hg'M hg'Func
  have hSepM : ZFSet.sep (fun y => ∀ ξ ∈ γ, y ∈ apply g ξ) P₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ ξ ∈ ρ 1, ∀ A ∈ ran (ρ 2), ZFSet.pair ξ A ∈ ρ 2 → ρ 0 ∈ A) :=
      PureDelta0.ball 1 (PureDelta0.ball_ran 3
        ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.mem 2 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [γ, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hP₀M
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]
    refine forall_congr' fun ξ => imp_congr_right fun hξ => ?_
    have hgFn := isFunction_of_isFunc hgFunc
    have hgDom := dom_eq_of_isFunc hgFunc
    exact ⟨fun h => h (apply g ξ) (mem_ran.mpr ⟨ξ, pair_apply_mem hgFn (hgDom.symm ▸ hξ)⟩)
        (pair_apply_mem hgFn (hgDom.symm ▸ hξ)),
      fun h A _ hξA => (apply_eq_of_mem hgFn hξA).symm ▸ h⟩
  refine mem_restrictedUltrafilter.mpr
    ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hSepM, ZFSet.sep_subset⟩, ?_⟩
  refine hU.mem_of_superset hκM hlamM hInterU
    (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hSepM) ZFSet.sep_subset fun x hx => ?_
  obtain ⟨hxP, hall⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨hxM, _, γ', hγ'κ, hxγ'⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
  have hIM := TransitiveModel.inter_mem hxM hlam₀M
  have hIP₀ : x ∩ lam₀ ∈ P₀ := (mem_pKappaLambdaIn hlam₀M).mpr
    ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ', hγ'κ,
      hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγ'κ)
        (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ'⟩
  refine ZFSet.mem_sep.mpr ⟨hxP, ZFSet.mem_sep.mpr ⟨hIP₀, fun ξ hξ => ?_⟩⟩
  have hpg' := pair_apply_mem (isFunction_of_isFunc hg'Func)
    ((dom_eq_of_isFunc hg'Func).symm ▸ hξ)
  obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpg'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨A, _, hξA, y, hyA, hxy⟩ := (hiff x hxP).mp (hall ξ hξ)
  have hAEq : A = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξA).symm
  have hyEq : y = x ∩ lam₀ :=
    (apply_eq_of_mem hprFn hxy).symm.trans (apply_projUltFun hκM hlamM hlam₀M hxP)
  exact hAEq ▸ hyEq ▸ hyA

private theorem restrictedUltrafilter_normal {κ lam U lam₀ A g : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hAU₀ : A ∈ restrictedUltrafilter M κ lam U lam₀)
    (hgM : g ∈ M) (hgFunc : ZFSet.IsFunc A lam₀ g)
    (hreg : ∀ y ∈ A, apply g y ∈ y) :
    ∃ α ∈ lam₀, ZFSet.sep (fun y => apply g y = α) A ∈ restrictedUltrafilter M κ lam U lam₀ := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hprFn := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
  have hprDom := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.2
  have hAP₀ := (mem_restrictedUltrafilter.mp hAU₀).1
  have hAM := ((TransitiveModel.mem_powersetIn hP₀M).mp hAP₀).1
  have hA'U := (mem_restrictedUltrafilter.mp hAU₀).2
  let A' := ZFSet.sep (fun x => x ∩ lam₀ ∈ A) P
  have hA'M : A' ∈ M := restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hAM
  let g' := compFunc A' A lam (restrict pr A') g
  have hg'M : g' ∈ M := compFunc_mem hA'M hAM hlamM (restrict_mem hprM hA'M) hgM
  have hprA'Func : ZFSet.IsFunc A' A (restrict pr A') := by
    refine ⟨fun p hp => ?_, fun x hxA' => ?_⟩
    · obtain ⟨hprp, x, hxA', y, rfl⟩ := mem_restrict.mp hp
      have hxP := (ZFSet.mem_sep.mp hxA').1
      have hyEq : y = x ∩ lam₀ :=
        (apply_eq_of_mem hprFn hprp).symm.trans (apply_projUltFun hκM hlamM hlam₀M hxP)
      exact ZFSet.pair_mem_prod.mpr ⟨hxA', hyEq ▸ (ZFSet.mem_sep.mp hxA').2⟩
    · have hxP := (ZFSet.mem_sep.mp hxA').1
      refine ⟨x ∩ lam₀, pair_mem_restrict.mpr
        ⟨apply_projUltFun hκM hlamM hlam₀M hxP ▸ pair_apply_mem hprFn (by rw [hprDom]; exact hxP),
          hxA'⟩, fun y hy =>
        (apply_eq_of_mem hprFn (pair_mem_restrict.mp hy).1).symm.trans
          (apply_projUltFun hκM hlamM hlam₀M hxP)⟩
  have hgFuncLam : ZFSet.IsFunc A lam g :=
    ⟨fun p hp => by
      obtain ⟨y, hyA, α, hα, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hyA, hsub hα⟩, hgFunc.2⟩
  have hg'Func : ZFSet.IsFunc A' lam g' := isFunc_compFunc hprA'Func hgFuncLam
  have hg'App : ∀ x ∈ A', apply g' x = apply g (x ∩ lam₀) := fun x hxA' => by
    have hxP := (ZFSet.mem_sep.mp hxA').1
    have hxA := (ZFSet.mem_sep.mp hxA').2
    refine apply_eq_of_mem (isFunction_of_isFunc hg'Func) (pair_mem_compFunc.mpr
      ⟨hxA', hsub (apply_mem_codomain hgFunc hxA), x ∩ lam₀, hxA,
        pair_mem_restrict.mpr ⟨apply_projUltFun hκM hlamM hlam₀M hxP ▸
          pair_apply_mem hprFn (by rw [hprDom]; exact hxP), hxA'⟩,
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hxA)⟩)
  have hreg' : ∀ x ∈ A', apply g' x ∈ x := fun x hxA' => by
    rw [hg'App x hxA']
    exact (ZFSet.mem_inter.mp (hreg (x ∩ lam₀) (ZFSet.mem_sep.mp hxA').2)).1
  obtain ⟨α, hαlam, hCU⟩ := hU.normal A' hA'U g' hg'M hg'Func hreg'
  obtain ⟨x₀, hx₀C⟩ := hU.nonempty_of_mem hCU
  obtain ⟨hx₀A', hx₀Eq⟩ := ZFSet.mem_sep.mp hx₀C
  have hαlam₀ : α ∈ lam₀ := by
    rw [← hx₀Eq, hg'App x₀ hx₀A']
    exact apply_mem_codomain hgFunc (ZFSet.mem_sep.mp hx₀A').2
  have hαM := TransitiveModel.trans hlam₀M hαlam₀
  have hFiberM : ZFSet.sep (fun y => apply g y = α) A ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
      PureDelta0.pair_mem 0 1 2
    have hD1 := hRaw.toDefinable1 (M := M) [α, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    have hEq : ZFSet.sep (fun y => apply g y = α) A =
        ZFSet.sep (fun y => ZFSet.pair y α ∈ g) A := by
      ext y; rw [ZFSet.mem_sep, ZFSet.mem_sep]; refine and_congr_right fun hyA => ?_
      exact ⟨fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hgFunc)
          ((dom_eq_of_isFunc hgFunc).symm ▸ hyA),
        fun h => apply_eq_of_mem (isFunction_of_isFunc hgFunc) h⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hAM
  refine ⟨α, hαlam₀, mem_restrictedUltrafilter.mpr
    ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr
      ⟨hFiberM, fun y hy => ((TransitiveModel.mem_powersetIn hP₀M).mp hAP₀).2
        (ZFSet.mem_sep.mp hy).1⟩, ?_⟩⟩
  refine hU.mem_of_superset hκM hlamM hCU
    (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hFiberM) ZFSet.sep_subset fun x hxC => ?_
  obtain ⟨hxA', happ⟩ := ZFSet.mem_sep.mp hxC
  exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hxA').1,
    ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hxA').2, (hg'App x hxA').symm.trans happ⟩⟩

/-- The restricted ultrafilter `U₀` is a normal, fine, `κ`-complete ultrafilter on `P_κ(λ₀)^M`. -/
theorem isNormalFineKappaCompleteUltrafilterIn_restricted {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    IsNormalFineKappaCompleteUltrafilterIn M κ lam₀ (restrictedUltrafilter M κ lam U lam₀) := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  refine
    { mem := restrictedUltrafilter_mem hκM hlamM hlam₀M hU
      subset_powerset := fun A hA => (mem_restrictedUltrafilter.mp hA).1
      empty_notMem := fun h0 => by
        have h := (mem_restrictedUltrafilter.mp h0).2
        have hEq : ZFSet.sep (fun x => x ∩ lam₀ ∈ (∅ : ZFSet.{u})) P = ∅ := by ext x; simp only [
            ZFSet.notMem_empty, ZFSet.mem_sep, and_false]
        exact hU.empty_notMem (hEq ▸ h)
      top_mem := mem_restrictedUltrafilter.mpr
        ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hP₀M, fun _ h => h⟩, by
          have hEq : ZFSet.sep (fun x => x ∩ lam₀ ∈ P₀) P = P := by
            ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]; intro hxP
            obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
            have hIM := TransitiveModel.inter_mem hxM hlam₀M
            exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2,
              γ, hγκ, hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
                (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
          rw [hEq]; exact hU.top_mem⟩
      upward := fun A hA B hB hAB => mem_restrictedUltrafilter.mpr ⟨hB, by
        have hBM := ((TransitiveModel.mem_powersetIn hP₀M).mp hB).1
        exact hU.mem_of_superset hκM hlamM (mem_restrictedUltrafilter.mp hA).2
          (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hBM) ZFSet.sep_subset fun x hx =>
            ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hx).1, hAB (ZFSet.mem_sep.mp hx).2⟩⟩
      inter_mem := fun A hA B hB => mem_restrictedUltrafilter.mpr
        ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr
          ⟨TransitiveModel.inter_mem
            ((TransitiveModel.mem_powersetIn hP₀M).mp (mem_restrictedUltrafilter.mp hA).1).1
            ((TransitiveModel.mem_powersetIn hP₀M).mp (mem_restrictedUltrafilter.mp hB).1).1,
           fun z hz => ((TransitiveModel.mem_powersetIn hP₀M).mp
             (mem_restrictedUltrafilter.mp hA).1).2 (ZFSet.mem_inter.mp hz).1⟩, by
          have hEq : ZFSet.sep (fun x => x ∩ lam₀ ∈ A ∩ B) P =
              ZFSet.sep (fun x => x ∩ lam₀ ∈ A) P ∩ ZFSet.sep (fun x => x ∩ lam₀ ∈ B) P := by
            ext x; simp only [ZFSet.mem_sep, ZFSet.mem_inter]; tauto
          rw [hEq]
          exact hU.inter_mem _ (mem_restrictedUltrafilter.mp hA).2
            _ (mem_restrictedUltrafilter.mp hB).2⟩
      ultra := fun A hA => by
        have hAM := ((TransitiveModel.mem_powersetIn hP₀M).mp hA).1
        rcases hU.ultra (ZFSet.sep (fun x => x ∩ lam₀ ∈ A) P)
          ((TransitiveModel.mem_powersetIn hPM).mpr
            ⟨restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hAM, ZFSet.sep_subset⟩) with
          h1 | h2
        · exact Or.inl (mem_restrictedUltrafilter.mpr ⟨hA, h1⟩)
        · right
          refine mem_restrictedUltrafilter.mpr
            ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr
              ⟨TransitiveModel.sdiff_mem hP₀M hAM, fun _ h => (ZFSet.mem_sdiff.mp h).1⟩, ?_⟩
          refine hU.mem_of_superset hκM hlamM h2
            (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M
              (TransitiveModel.sdiff_mem hP₀M hAM)) ZFSet.sep_subset fun x hx => ?_
          obtain ⟨hxP, hnot⟩ := ZFSet.mem_sdiff.mp hx
          obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
          have hIM := TransitiveModel.inter_mem hxM hlam₀M
          have hIP₀ : x ∩ lam₀ ∈ P₀ := (mem_pKappaLambdaIn hlam₀M).mpr
            ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ, hγκ,
              hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
                (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
          exact ZFSet.mem_sep.mpr ⟨hxP, ZFSet.mem_sdiff.mpr
            ⟨hIP₀, fun hmem => hnot (ZFSet.mem_sep.mpr ⟨hxP, hmem⟩)⟩⟩
      fine := fun α hα => by
        have hαM := TransitiveModel.trans hlam₀M hα
        have hSepM : ZFSet.sep (fun y => α ∈ y) P₀ ∈ M := by
          have hD1 := (PureDelta0.mem 1 0).toDefinable1 (M := M) [α] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hαM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hP₀M
        refine mem_restrictedUltrafilter.mpr
          ⟨(TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hSepM, ZFSet.sep_subset⟩, ?_⟩
        refine hU.mem_of_superset hκM hlamM (hU.fine α (hsub hα))
          (restrictedUltrafilter_pull_mem hκM hlamM hlam₀M hSepM) ZFSet.sep_subset fun x hx => ?_
        obtain ⟨hxP, hαx⟩ := ZFSet.mem_sep.mp hx
        obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
        have hIM := TransitiveModel.inter_mem hxM hlam₀M
        have hIP₀ : x ∩ lam₀ ∈ P₀ := (mem_pKappaLambdaIn hlam₀M).mpr
          ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ, hγκ,
            hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
              (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
        exact ZFSet.mem_sep.mpr ⟨hxP, ZFSet.mem_sep.mpr ⟨hIP₀, ZFSet.mem_inter.mpr ⟨hαx, hα⟩⟩⟩
      kappa_complete := fun γ hγκ g hgM hgFunc =>
        restrictedUltrafilter_kappa_complete hκM hlamM hlam₀M hU hγκ hgM hgFunc
      normal := fun A hAU₀ g hgM hgFunc hreg =>
        restrictedUltrafilter_normal hκM hlamM hlam₀M hsub hU hAU₀ hgM hgFunc hreg }

/-- Pullback of a function `g ∈ UltFun M κ lam₀` along `x ↦ x ∩ lam₀` into `UltFun M κ lam`. -/
def pullbackUltFun {κ lam lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (g : UltFun M κ lam₀) : UltFun M κ lam := by
  let P := pKappaLambdaIn M κ lam
  let P₀ := pKappaLambdaIn M κ lam₀
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  let pr := (projUltFun (M := M) hκM hlamM hlam₀M).val
  have hprM := (projUltFun (M := M) hκM hlamM hlam₀M).property.1
  have hprFn := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.1
  have hprDom := (projUltFun (M := M) hκM hlamM hlam₀M).property.2.2
  have hprFunc : ZFSet.IsFunc P P₀ pr := by
    refine ⟨fun p hp => ?_, fun x hxP => ?_⟩
    · dsimp only [pr, projUltFun] at hp; exact ZFSet.sep_subset hp
    · refine ⟨apply pr x, pair_apply_mem hprFn (by rw [hprDom]; exact hxP),
        fun y hy => (apply_eq_of_mem hprFn hy).symm⟩
  have hgFunc : ZFSet.IsFunc P₀ (ran g.val) g.val := by
    refine ⟨fun p hp => ?_, fun a ha => ?_⟩
    · obtain ⟨a, b, rfl⟩ := g.property.2.1.1 p hp
      exact ZFSet.pair_mem_prod.mpr ⟨by
          change a ∈ pKappaLambdaIn M κ lam₀; rw [← g.property.2.2]; exact mem_dom.mpr ⟨b, hp⟩,
        mem_ran.mpr ⟨a, hp⟩⟩
    · exact ⟨apply g.val a, pair_apply_mem g.property.2.1 (g.property.2.2.symm ▸ ha),
        fun b hb => (apply_eq_of_mem g.property.2.1 hb).symm⟩
  let f := compFunc P P₀ (ran g.val) pr g.val
  have hfM : f ∈ M := compFunc_mem hPM hP₀M (ran_mem g.property.1) hprM g.property.1
  have hfFunc : ZFSet.IsFunc P (ran g.val) f := isFunc_compFunc hprFunc hgFunc
  exact ⟨f, hfM, isFunction_of_isFunc hfFunc, dom_eq_of_isFunc hfFunc⟩

theorem apply_pullbackUltFun {κ lam lam₀ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M)
    (g : UltFun M κ lam₀) (hx : x ∈ pKappaLambdaIn M κ lam) :
    apply (pullbackUltFun hκM hlamM hlam₀M g).val x = apply g.val (x ∩ lam₀) := by
  have hx0 : x ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
    obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hx
    have hIM := TransitiveModel.inter_mem hxM hlam₀M
    exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun z hz => (ZFSet.mem_inter.mp hz).2, γ, hγκ,
      hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
        (hasInjectionIn_of_subset hIM fun z hz => (ZFSet.mem_inter.mp hz).1) hxγ⟩
  have hprp : ZFSet.pair x (x ∩ lam₀) ∈ (projUltFun (M := M) hκM hlamM hlam₀M).val := by
    rw [← apply_projUltFun hκM hlamM hlam₀M hx]
    exact pair_apply_mem (projUltFun hκM hlamM hlam₀M).property.2.1
      (by rw [(projUltFun hκM hlamM hlam₀M).property.2.2]; exact hx)
  have hgp : ZFSet.pair (x ∩ lam₀) (apply g.val (x ∩ lam₀)) ∈ g.val :=
    pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact hx0)
  have hmem : ZFSet.pair x (apply g.val (x ∩ lam₀)) ∈ (pullbackUltFun hκM hlamM hlam₀M g).val := by
    dsimp only [pullbackUltFun]
    exact pair_mem_compFunc.mpr ⟨hx, mem_ran.mpr ⟨_, hgp⟩, x ∩ lam₀, hx0, hprp, hgp⟩
  exact apply_eq_of_mem (pullbackUltFun hκM hlamM hlam₀M g).property.2.1 hmem

open Classical in
/-- The natural factor embedding `k : N_{U₀} → N_U` sending `ultCollapse_{U₀} ⟦g⟧` to
`ultCollapse_U ⟦g ∘ proj⟧`. -/
def factorEmb (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (x : ZFSet.{u}) : ZFSet.{u} :=
  let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
  if hx : x ∈ ultrapowerCarrier M hκM hWκ hlam₀M hU₀ then
    ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU)
        (pullbackUltFun hκM hlamM hlam₀M (Quotient.out (Classical.choose hx))))
  else ∅

theorem factorEmb_ultCollapse {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (g : UltFun M κ lam₀) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    factorEmb M hκM hWκ hlamM hlam₀M hsub hU
      (ultCollapse hκM hWκ hlam₀M hU₀ (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) g)) =
    ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (pullbackUltFun hκM hlamM hlam₀M g)) := by
  classical
  intro hU₀
  set x := ultCollapse hκM hWκ hlam₀M hU₀ (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) g)
  have hx : x ∈ ultrapowerCarrier M hκM hWκ hlam₀M hU₀ := ⟨_, rfl⟩
  simp only [factorEmb, hx, ↓reduceDIte]
  let g' := Quotient.out (Classical.choose hx)
  have hQEq : Quotient.mk (ultSetoid M hκM hlam₀M hU₀) g' =
      Quotient.mk (ultSetoid M hκM hlam₀M hU₀) g :=
    ultCollapse_injective hκM hWκ hlam₀M hU₀
      ((congrArg (ultCollapse hκM hWκ hlam₀M hU₀) (Quotient.out_eq _)).trans
        (Classical.choose_spec hx))
  have hEqU₀ : ultEqSet M κ lam₀ g'.val g.val ∈ restrictedUltrafilter M κ lam U lam₀ :=
    Quotient.exact hQEq
  have hPullU := (mem_restrictedUltrafilter.mp hEqU₀).2
  have hEqU : ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M g').val
      (pullbackUltFun hκM hlamM hlam₀M g).val ∈ U := by
    have hSetEq : ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M g').val
        (pullbackUltFun hκM hlamM hlam₀M g).val =
        ZFSet.sep (fun z => z ∩ lam₀ ∈ ultEqSet M κ lam₀ g'.val g.val)
          (pKappaLambdaIn M κ lam) := by
      ext z; simp only [ultEqSet, ZFSet.mem_sep]
      refine and_congr_right fun hzP => ?_
      have hz0 : z ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
        obtain ⟨hzM, _, γ, hγκ, hzγ⟩ := (mem_pKappaLambdaIn hlamM).mp hzP
        have hIM := TransitiveModel.inter_mem hzM hlam₀M
        exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun w hw => (ZFSet.mem_inter.mp hw).2, γ, hγκ,
          hasInjectionIn_trans hIM hzM (TransitiveModel.trans hκM hγκ)
            (hasInjectionIn_of_subset hIM fun w hw => (ZFSet.mem_inter.mp hw).1) hzγ⟩
      rw [apply_pullbackUltFun hκM hlamM hlam₀M g' hzP,
        apply_pullbackUltFun hκM hlamM hlam₀M g hzP, and_iff_right hz0]
    rw [hSetEq]; exact hPullU
  exact congrArg (ultCollapse hκM hWκ hlamM hU) (Quotient.sound hEqU)

theorem factorEmb_mem_carrier {κ lam U lam₀ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hx : x ∈ ultrapowerCarrier M hκM hWκ hlam₀M
      (isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU)) :
    factorEmb M hκM hWκ hlamM hlam₀M hsub hU x ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  obtain ⟨q, rfl⟩ := hx
  induction q using Quotient.inductionOn with
  | _ g =>
    rw [factorEmb_ultCollapse hκM hWκ hlamM hlam₀M hsub hU g]
    exact ⟨_, rfl⟩

theorem factorEmb_elementary {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ ultrapowerCarrier M hκM hWκ hlam₀M
      (isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU)) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    Realize (ultrapowerCarrier M hκM hWκ hlam₀M hU₀) φ ρ ↔
      Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ
        (factorEmb M hκM hWκ hlamM hlam₀M hsub hU ∘ ρ) := by
  intro hU₀
  let gρ : ℕ → UltFun M κ lam₀ := fun i => Quotient.out (Classical.choose (hρ i))
  have hρEq : ρ = fun i =>
      ultCollapse hκM hWκ hlam₀M hU₀ (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) (gρ i)) := by
    funext i
    rw [Quotient.out_eq, Classical.choose_spec (hρ i)]
  have hkρEq : factorEmb M hκM hWκ hlamM hlam₀M hsub hU ∘ ρ = fun i => ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (pullbackUltFun hκM hlamM hlam₀M (gρ i))) := by
    funext i; rw [Function.comp_apply, hρEq]
    exact factorEmb_ultCollapse hκM hWκ hlamM hlam₀M hsub hU (gρ i)
  rw [hkρEq, hρEq,
    realize_ultrapowerCarrier_iff_los hκM hWκ hlam₀M hU₀ φ gρ,
    realize_ultrapowerCarrier_iff_los hκM hWκ hlamM hU φ
      (fun i => pullbackUltFun hκM hlamM hlam₀M (gρ i))]
  have hP₀M := pKappaLambdaIn_mem (M := M) hκM hlam₀M
  have hSepM : ZFSet.sep (fun y => Realize M φ (fun i => apply (gρ i).val y))
      (pKappaLambdaIn M κ lam₀) ∈ M := by
    have hD := definable_realize_apply (M := M) φ 0 (fun i => (gρ i).val)
      (fun i => (gρ i).property.1)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]) hP₀M
  rw [mem_restrictedUltrafilter,
    and_iff_right ((TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hSepM, ZFSet.sep_subset⟩)]
  have hSetEq : ZFSet.sep (fun x => x ∩ lam₀ ∈
        ZFSet.sep (fun y => Realize M φ (fun i => apply (gρ i).val y)) (pKappaLambdaIn M κ lam₀))
        (pKappaLambdaIn M κ lam) =
      ZFSet.sep (fun x => Realize M φ (fun i =>
        apply (pullbackUltFun hκM hlamM hlam₀M (gρ i)).val x)) (pKappaLambdaIn M κ lam) := by
    ext x; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hxP => ?_
    have hx0 : x ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
      obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
      have hIM := TransitiveModel.inter_mem hxM hlam₀M
      exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun w hw => (ZFSet.mem_inter.mp hw).2, γ, hγκ,
        hasInjectionIn_trans hIM hxM (TransitiveModel.trans hκM hγκ)
          (hasInjectionIn_of_subset hIM fun w hw => (ZFSet.mem_inter.mp hw).1) hxγ⟩
    rw [and_iff_right hx0]
    exact realize_congr fun i _ => (apply_pullbackUltFun hκM hlamM hlam₀M (gρ i) hxP).symm
  rw [hSetEq]

theorem factorEmb_comp_ultrapowerEmb {κ lam U lam₀ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hlam₀M : lam₀ ∈ M) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (hxM : x ∈ M) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    factorEmb M hκM hWκ hlamM hlam₀M hsub hU (ultrapowerEmb M hκM hWκ hlam₀M hU₀ x) =
      ultrapowerEmb M hκM hWκ hlamM hU x := by
  intro hU₀
  rw [ultrapowerEmb_eq hκM hWκ hlam₀M hU₀ hxM,
    factorEmb_ultCollapse hκM hWκ hlamM hlam₀M hsub hU (constUltFun hκM hlam₀M hxM),
    ultrapowerEmb_eq hκM hWκ hlamM hU hxM]
  refine congrArg (ultCollapse hκM hWκ hlamM hU) (Quotient.sound ?_)
  have hEq : ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M (constUltFun hκM hlam₀M hxM)).val
      (constUltFun hκM hlamM hxM).val = pKappaLambdaIn M κ lam := by
    ext z; rw [ultEqSet, ZFSet.mem_sep, and_iff_left_iff_imp]; intro hzP
    have hz0 : z ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
      obtain ⟨hzM, _, γ, hγκ, hzγ⟩ := (mem_pKappaLambdaIn hlamM).mp hzP
      have hIM := TransitiveModel.inter_mem hzM hlam₀M
      exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun w hw => (ZFSet.mem_inter.mp hw).2, γ, hγκ,
        hasInjectionIn_trans hIM hzM (TransitiveModel.trans hκM hγκ)
          (hasInjectionIn_of_subset hIM fun w hw => (ZFSet.mem_inter.mp hw).1) hzγ⟩
    rw [apply_pullbackUltFun hκM hlamM hlam₀M (constUltFun hκM hlam₀M hxM) hzP,
      constUltFun, constUltFun, apply_mkConstFunc hz0, apply_mkConstFunc hzP]
  change ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M (constUltFun hκM hlam₀M hxM)).val
    (constUltFun hκM hlamM hxM).val ∈ U
  rw [hEq]; exact hU.top_mem

private theorem factorEmb_iso_proj {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hlam₀Ord : ZFSet.IsOrdinal lam₀) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    let N₀ := ultrapowerCarrier M hκM hWκ hlam₀M hU₀
    let j₀ := ultrapowerEmb M hκM hWκ hlam₀M hU₀
    let k := factorEmb M hκM hWκ hlamM hlam₀M hsub hU
    let S₀ := ultCollapse hκM hWκ hlam₀M hU₀
      (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) (idUltFun hκM hlam₀M))
    let S_proj := ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (projUltFun hκM hlamM hlam₀M))
    ∃ e₀ ∈ N₀, IsBijection lam₀ S₀ e₀ ∧ (∀ α ∈ lam₀, apply e₀ α = j₀ α) ∧
      ZFSet.IsOrdinal (k lam₀) ∧ IsBijection (k lam₀) S_proj (k e₀) ∧
      ∀ α ∈ k lam₀, ∀ β ∈ k lam₀, α ∈ β → apply (k e₀) α ∈ apply (k e₀) β := by
  intro hU₀ N₀ j₀ k S₀ S_proj
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N₀ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₀M hU₀
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hkMem : ∀ x ∈ N₀, k x ∈ N := fun x hx =>
    factorEmb_mem_carrier hκM hWκ hlamM hlam₀M hsub hU hx
  have hkElem : ∀ φ ρ, (∀ i, ρ i ∈ N₀) → (Realize N₀ φ ρ ↔ Realize N φ (k ∘ ρ)) := fun φ ρ hρ =>
    factorEmb_elementary hκM hWκ hlamM hlam₀M hsub hU φ ρ hρ
  have hkS₀ : k S₀ = S_proj := by
    change factorEmb M hκM hWκ hlamM hlam₀M hsub hU
      (ultCollapse hκM hWκ hlam₀M hU₀
        (Quotient.mk (ultSetoid M hκM hlam₀M hU₀) (idUltFun hκM hlam₀M))) = S_proj
    rw [factorEmb_ultCollapse hκM hWκ hlamM hlam₀M hsub hU (idUltFun hκM hlam₀M)]
    refine congrArg (ultCollapse hκM hWκ hlamM hU) (Quotient.sound ?_)
    have hEq : ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M (idUltFun hκM hlam₀M)).val
        (projUltFun hκM hlamM hlam₀M).val = pKappaLambdaIn M κ lam := by
      ext z; rw [ultEqSet, ZFSet.mem_sep, and_iff_left_iff_imp]; intro hzP
      have hz0 : z ∩ lam₀ ∈ pKappaLambdaIn M κ lam₀ := by
        obtain ⟨hzM, _, γ, hγκ, hzγ⟩ := (mem_pKappaLambdaIn hlamM).mp hzP
        have hIM := TransitiveModel.inter_mem hzM hlam₀M
        exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hIM, fun w hw => (ZFSet.mem_inter.mp hw).2, γ, hγκ,
          hasInjectionIn_trans hIM hzM (TransitiveModel.trans hκM hγκ)
            (hasInjectionIn_of_subset hIM fun w hw => (ZFSet.mem_inter.mp hw).1) hzγ⟩
      rw [apply_pullbackUltFun hκM hlamM hlam₀M (idUltFun hκM hlam₀M) hzP,
        apply_idUltFun hκM hlam₀M hz0, apply_projUltFun hκM hlamM hlam₀M hzP]
    change ultEqSet M κ lam (pullbackUltFun hκM hlamM hlam₀M (idUltFun hκM hlam₀M)).val
      (projUltFun hκM hlamM hlam₀M).val ∈ U
    rw [hEq]; exact hU.top_mem
  obtain ⟨_, _, ⟨e₀, he₀N₀, he₀Bij, he₀App⟩, _⟩ :=
    ultrapower_idCollapse_and_j_kappa_gt_lambda hκM hWκ hκCard hlam₀M hlam₀Ord hU₀
  have hlam₀N₀ : lam₀ ∈ N₀ := ord_mem_ultrapowerCarrier hκM hWκ hlam₀M hU₀ hlam₀M hlam₀Ord
  have hS₀N₀ : S₀ ∈ N₀ := ⟨_, rfl⟩
  let isoF : ZFFormula :=
    .and (isOrdinal 0)
      (.and (isInjectionF 0 1 2)
        (.and (ball 1 (bex 1 (pairMemF 0 1 4)))
          (ball 0 (ball 1 ((ZFFormula.mem 1 0).imp
            (bex 3 (bex 4 (.and (pairMemF 3 1 6) (.and (pairMemF 2 0 6) (.mem 1 0))))))))))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => lam₀ | 1 => S₀ | _ => e₀
  have hρN₀ : ∀ i, ρ i ∈ N₀ := fun | 0 => hlam₀N₀ | 1 => hS₀N₀ | _ + 2 => he₀N₀
  have hN₀ : Realize N₀ isoF ρ := by
    have hT0 := TransitiveModel.trans (M := N₀)
    dsimp only [isoF]
    rw [realize_and, realize_and, realize_and,
      realize_isOrdinal hT0 hlam₀N₀, realize_isInjectionF hT0 hlam₀N₀ hS₀N₀ he₀N₀,
      realize_ball_of_transitive hT0 hS₀N₀, realize_ball_of_transitive hT0 hlam₀N₀]
    refine ⟨hlam₀Ord, he₀Bij.1, fun w hwS₀ => ?_, fun α hα => ?_⟩
    · rw [realize_bex_of_transitive hT0 (by simpa only [envCons_succ, ρ] using hlam₀N₀)]
      obtain ⟨α, hα, hαw⟩ := he₀Bij.2.2 w hwS₀
      exact ⟨α, hα, (realize_pairMemF (M := N₀) (by simpa [ρ] using he₀N₀)).mpr hαw⟩
    · rw [realize_ball_of_transitive hT0 (by simpa only [envCons_succ, ρ] using hlam₀N₀)]
      intro β hβ
      rw [realize_imp, realize_mem, realize_bex_of_transitive hT0 (by simpa [ρ] using hS₀N₀)]
      intro hαβ
      have hαM := TransitiveModel.trans hlam₀M hα
      have hβM := TransitiveModel.trans hlam₀M hβ
      refine ⟨j₀ α, (mem_ultCollapse_idUltFun hκM hWκ hlam₀M hU₀).mpr ⟨α, hα, rfl⟩, ?_⟩
      rw [realize_bex_of_transitive hT0 (by simpa only [envCons_succ, ρ] using hS₀N₀)]
      refine ⟨j₀ β, (mem_ultCollapse_idUltFun hκM hWκ hlam₀M hU₀).mpr ⟨β, hβ, rfl⟩, ?_⟩
      rw [realize_and, realize_and,
        realize_pairMemF (M := N₀) (by simpa only [envCons_succ, ρ] using he₀N₀),
        realize_pairMemF (M := N₀) (by simpa only [envCons_succ, ρ] using he₀N₀), realize_mem]
      have hαp : ZFSet.pair α (j₀ α) ∈ e₀ := by
        dsimp only [j₀]; rw [← he₀App α hα]
        exact pair_apply_mem (isFunction_of_isFunc he₀Bij.1.1)
          ((dom_eq_of_isFunc he₀Bij.1.1).symm ▸ hα)
      have hβp : ZFSet.pair β (j₀ β) ∈ e₀ := by
        dsimp only [j₀]; rw [← he₀App β hβ]
        exact pair_apply_mem (isFunction_of_isFunc he₀Bij.1.1)
          ((dom_eq_of_isFunc he₀Bij.1.1).symm ▸ hβ)
      exact ⟨hαp, hβp, (ultrapowerEmb_mem_iff hκM hWκ hlam₀M hU₀ hαM hβM).mpr hαβ⟩
  have hN := (hkElem isoF ρ hρN₀).mp hN₀
  have hT := TransitiveModel.trans (M := N)
  have hklam₀N := hkMem lam₀ hlam₀N₀
  have hkS₀N := hkMem S₀ hS₀N₀
  have hke₀N := hkMem e₀ he₀N₀
  dsimp only [isoF] at hN
  rw [realize_and, realize_and, realize_and,
    realize_isOrdinal hT hklam₀N, realize_isInjectionF hT hklam₀N hkS₀N hke₀N,
    realize_ball_of_transitive hT hkS₀N, realize_ball_of_transitive hT hklam₀N] at hN
  simp only [Function.comp_apply, ρ, hkS₀] at hN
  refine ⟨e₀, he₀N₀, he₀Bij, he₀App, hN.1, ⟨hN.2.1, hN.2.1.1, fun w hw => ?_⟩,
    fun α hα β hβ hαβ => ?_⟩
  · have h := hN.2.2.1 w hw
    rw [realize_bex_of_transitive hT (by simpa [ρ] using hklam₀N)] at h
    obtain ⟨α, hα, hpair⟩ := h
    rw [realize_pairMemF (M := N) (by simpa [ρ] using hke₀N)] at hpair
    exact ⟨α, hα, hpair⟩
  · have h1 := hN.2.2.2 α hα
    rw [realize_ball_of_transitive hT (by simpa [ρ] using hklam₀N)] at h1
    have h2 := h1 β hβ
    rw [realize_imp, realize_mem, realize_bex_of_transitive hT (by simpa [ρ] using hkS₀N)] at h2
    obtain ⟨u, _, hu⟩ := h2 hαβ
    rw [realize_bex_of_transitive hT (by simpa [ρ] using hkS₀N)] at hu
    obtain ⟨v, _, hv⟩ := hu
    rw [realize_and, realize_and,
      realize_pairMemF (M := N) (by simpa only [envCons_succ, Function.comp_apply] using hke₀N),
      realize_pairMemF (M := N) (by simpa [ρ] using hke₀N), realize_mem] at hv
    simp only [envCons_zero, envCons_succ, Function.comp_apply] at hv
    rw [apply_eq_of_mem (isFunction_of_isFunc hN.2.1.1) hv.1,
      apply_eq_of_mem (isFunction_of_isFunc hN.2.1.1) hv.2.1]
    exact hv.2.2

private theorem factorEmb_eq_self_on_lam {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hlam₀Ord : ZFSet.IsOrdinal lam₀) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    factorEmb M hκM hWκ hlamM hlam₀M hsub hU lam₀ = lam₀ ∧
    ∀ α ∈ lam₀, factorEmb M hκM hWκ hlamM hlam₀M hsub hU α = α := by
  let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
  let N₀ := ultrapowerCarrier M hκM hWκ hlam₀M hU₀
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let j₀ := ultrapowerEmb M hκM hWκ hlam₀M hU₀
  let j := ultrapowerEmb M hκM hWκ hlamM hU
  let k := factorEmb M hκM hWκ hlamM hlam₀M hsub hU
  let _ : TransitiveModel N₀ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₀M hU₀
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hkMem : ∀ x ∈ N₀, k x ∈ N := fun x hx =>
    factorEmb_mem_carrier hκM hWκ hlamM hlam₀M hsub hU hx
  have hkElem : ∀ φ ρ, (∀ i, ρ i ∈ N₀) → (Realize N₀ φ ρ ↔ Realize N φ (k ∘ ρ)) := fun φ ρ hρ =>
    factorEmb_elementary hκM hWκ hlamM hlam₀M hsub hU φ ρ hρ
  have hkComp : ∀ x ∈ M, k (j₀ x) = j x := fun x hxM =>
    factorEmb_comp_ultrapowerEmb hκM hWκ hlamM hlam₀M hsub hU hxM
  let S_proj := ultCollapse hκM hWκ hlamM hU
    (Quotient.mk (ultSetoid M hκM hlamM hU) (projUltFun hκM hlamM hlam₀M))
  obtain ⟨e₀, he₀N₀, he₀Bij, he₀App, hke₀Ord', hke₀Bij, hke₀Mono⟩ :=
    factorEmb_iso_proj hκM hWκ hκCard hlamM hlam₀M hlam₀Ord hsub hU
  have hlam₀N₀ : lam₀ ∈ N₀ := ord_mem_ultrapowerCarrier hκM hWκ hlam₀M hU₀ hlam₀M hlam₀Ord
  have hke₀Iso : ZFSet.IsOrdinal (k lam₀) ∧ IsBijection (k lam₀) S_proj (k e₀) ∧
      ∀ α ∈ k lam₀, ∀ β ∈ k lam₀, α ∈ β → apply (k e₀) α ∈ apply (k e₀) β :=
    ⟨hke₀Ord', hke₀Bij, hke₀Mono⟩
  have hkOrdEq : k lam₀ = lam₀ ∧ ∀ α ∈ lam₀, apply (k e₀) α = j α := by
    have hke₀Ord : ∀ α ∈ k lam₀, ZFSet.IsOrdinal (apply (k e₀) α) := fun α hα => by
      obtain ⟨β, hβ, hEq⟩ := (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mp
        (apply_mem_codomain hke₀Iso.2.1.1.1 hα)
      exact hEq ▸ ultrapowerEmb_isOrdinal hκM hWκ hlamM hU
        (TransitiveModel.trans hlam₀M hβ) (hlam₀Ord.mem hβ)
    have hStep : ∀ α, α ∈ lam₀ → α ∈ k lam₀ → apply (k e₀) α = j α := by
      intro α
      induction α using ZFSet.inductionOn with
      | h α ih =>
        intro hαl hαk
        have hαM := TransitiveModel.trans hlam₀M hαl
        have hjαOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hαM (hlam₀Ord.mem hαl)
        rcases ZFSet.IsOrdinal.mem_trichotomous (hke₀Ord α hαk) hjαOrd with hlt | heq | hgt
        · exfalso
          obtain ⟨β, hβl, hβEq⟩ := (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mp
            (apply_mem_codomain hke₀Iso.2.1.1.1 hαk)
          have hβα : β ∈ α := (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
            (TransitiveModel.trans hlam₀M hβl) hαM).mp (hβEq ▸ hlt)
          have hβk := hke₀Iso.1.isTransitive.mem_trans hβα hαk
          have hβEq' := ih β hβα hβl hβk
          have hlt' := hke₀Iso.2.2 β hβk α hαk hβα
          rw [hβEq', hβEq] at hlt'
          exact ZFSet.mem_irrefl _ hlt'
        · exact heq
        · exfalso
          have hjαS : j α ∈ S_proj :=
            (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mpr ⟨α, hαl, rfl⟩
          obtain ⟨β, hβk, hβp⟩ := hke₀Iso.2.1.2.2 (j α) hjαS
          have hβEq : apply (k e₀) β = j α :=
            apply_eq_of_mem (isFunction_of_isFunc hke₀Iso.2.1.1.1) hβp
          have hβα : β ∈ α := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hke₀Iso.1.mem hβk) (hlam₀Ord.mem hαl) with
              h | rfl | h
            · exact h
            · exact (ZFSet.mem_irrefl _ (hβEq ▸ hgt)).elim
            · have hlt' := hke₀Iso.2.2 α hαk β hβk h
              rw [hβEq] at hlt'
              exact (ZFSet.mem_irrefl _ (hjαOrd.isTransitive.mem_trans hgt hlt')).elim
          have hβl := hlam₀Ord.isTransitive.mem_trans hβα hαl
          have hβEq' := ih β hβα hβl hβk
          have hlt' : j β ∈ j α := (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
            (TransitiveModel.trans hlam₀M hβl) hαM).mpr hβα
          have hjEq : j β = j α := hβEq'.symm.trans hβEq
          rw [hjEq] at hlt'
          exact ZFSet.mem_irrefl _ hlt'
    have hlamEq : k lam₀ = lam₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hke₀Iso.1 hlam₀Ord with hlt | heq | hgt
      · exfalso
        have hS : j (k lam₀) ∈ S_proj :=
          (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mpr ⟨k lam₀, hlt, rfl⟩
        obtain ⟨β, hβk, hβp⟩ := hke₀Iso.2.1.2.2 _ hS
        have hβl := hlam₀Ord.isTransitive.mem_trans hβk hlt
        have hEq := (hStep β hβl hβk).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc hke₀Iso.2.1.1.1) hβp)
        exact ZFSet.mem_irrefl _ (ultrapowerEmb_inj hκM hWκ hlamM hU
          (TransitiveModel.trans hlam₀M hβl) (TransitiveModel.trans hlam₀M hlt) hEq ▸ hβk)
      · exact heq
      · exfalso
        obtain ⟨β, hβl, hβEq⟩ := (mem_ultCollapse_projUltFun hκM hWκ hlamM hlam₀M hsub hU).mp
          (apply_mem_codomain hke₀Iso.2.1.1.1 hgt)
        have hβk := hke₀Iso.1.isTransitive.mem_trans hβl hgt
        have hEq := (hStep β hβl hβk).trans hβEq.symm
        exact ZFSet.mem_irrefl _ (hke₀Iso.2.1.1.apply_inj hβk hgt hEq ▸ hβl)
    exact ⟨hlamEq, fun α hα => hStep α hα (hlamEq.symm ▸ hα)⟩
  refine ⟨hkOrdEq.1, fun α hα => ?_⟩
  have hαM := TransitiveModel.trans hlam₀M hα
  have hαN₀ : α ∈ N₀ := TransitiveModel.trans hlam₀N₀ hα
  let ρ₁ : ℕ → ZFSet.{u} := fun | 0 => α | 1 => j₀ α | _ => e₀
  have hρ₁ : ∀ i, ρ₁ i ∈ N₀ := fun
    | 0 => hαN₀
    | 1 => ultrapowerEmb_mem_carrier hκM hWκ hlam₀M hU₀ hαM
    | _ + 2 => he₀N₀
  have hN₀ : Realize N₀ (pairMemF 0 1 2) ρ₁ := by
    rw [realize_pairMemF (M := N₀) he₀N₀]
    change ZFSet.pair α (j₀ α) ∈ e₀
    dsimp only [j₀]; rw [← he₀App α hα]
    exact pair_apply_mem (isFunction_of_isFunc he₀Bij.1.1) ((dom_eq_of_isFunc he₀Bij.1.1).symm ▸ hα)
  have hN := (hkElem (pairMemF 0 1 2) ρ₁ hρ₁).mp hN₀
  rw [realize_pairMemF (M := N) (hkMem e₀ he₀N₀)] at hN
  simp only [Function.comp_apply, ρ₁, hkComp α hαM] at hN
  let ρ₂ : ℕ → ZFSet.{u} := fun | 0 => α | _ => lam₀
  have hρ₂ : ∀ i, ρ₂ i ∈ N₀ := fun | 0 => hαN₀ | _ + 1 => hlam₀N₀
  have hkαIn : k α ∈ k lam₀ := (hkElem (.mem 0 1) ρ₂ hρ₂).mp hα
  have happ : apply (k e₀) (k α) = j α :=
    apply_eq_of_mem (isFunction_of_isFunc hke₀Iso.2.1.1.1) hN
  exact hke₀Iso.2.1.1.apply_inj hkαIn (hkOrdEq.1.symm ▸ hα) (happ.trans (hkOrdEq.2 α hα).symm)

private theorem factorEmb_eq_self_of_mem_heredCardLtIn {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlam₀M : lam₀ ∈ M) (hlam₀Ord : ZFSet.IsOrdinal lam₀) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hkLam : factorEmb M hκM hWκ hlamM hlam₀M hsub hU lam₀ = lam₀)
    (hkAlpha : ∀ α ∈ lam₀, factorEmb M hκM hWκ hlamM hlam₀M hsub hU α = α) :
    ∀ x ∈ heredCardLtIn M (cardSuccIn M lam₀),
      factorEmb M hκM hWκ hlamM hlam₀M hsub hU x = x := by
  let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
  let N₀ := ultrapowerCarrier M hκM hWκ hlam₀M hU₀
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let k := factorEmb M hκM hWκ hlamM hlam₀M hsub hU
  let _ : TransitiveModel N₀ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₀M hU₀
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hkMem : ∀ x ∈ N₀, k x ∈ N := fun x hx =>
    factorEmb_mem_carrier hκM hWκ hlamM hlam₀M hsub hU hx
  have hkElem : ∀ φ ρ, (∀ i, ρ i ∈ N₀) → (Realize N₀ φ ρ ↔ Realize N φ (k ∘ ρ)) := fun φ ρ hρ =>
    factorEmb_elementary hκM hWκ hlamM hlam₀M hsub hU φ ρ hρ
  have hlam₀N₀ : lam₀ ∈ N₀ := ord_mem_ultrapowerCarrier hκM hWκ hlam₀M hU₀ hlam₀M hlam₀Ord
  intro x
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro hxH
    have hθM := cardSuccIn_mem (M := M) hlam₀M
    have hθCard := isCardinalIn_cardSuccIn (M := M) hlam₀M
    have hxN₀ : x ∈ N₀ := heredCardLtIn_subset_ultrapower hκM hWκ hκCard hlam₀M hlam₀Ord hU₀ x hxH
    rcases ZFSet.eq_empty_or_nonempty x with rfl | ⟨y₀, hy₀⟩
    · have h0 := (hkElem (isEmpty 0) (fun _ => ∅) (fun _ => hxN₀)).mp
        ((realize_isEmpty (M := N₀) TransitiveModel.trans hxN₀).mpr rfl)
      exact (realize_isEmpty (M := N) TransitiveModel.trans (hkMem ∅ hxN₀)).mp h0
    · obtain ⟨hxM, α, hαθ, htcInj⟩ := (mem_heredCardLtIn hθM hθCard).mp hxH
      have hxInj : HasInjectionIn M x lam₀ :=
        hasInjectionIn_trans hxM (tc_mem hxM) hlam₀M (hasInjectionIn_of_subset hxM (subset_tc x))
          (hasInjectionIn_trans (tc_mem hxM) (TransitiveModel.trans hθM hαθ) hlam₀M htcInj
            (hasInjectionIn_of_mem_cardSuccIn hlam₀M hαθ))
      obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hxM hlam₀M hy₀ hxInj
      have hsN₀ : s ∈ N₀ := ultrapower_lambda_closed hκM hWκ hκCard hlam₀M hlam₀Ord hU₀ hsM
        (isFunction_of_isFunc hsFunc) (dom_eq_of_isFunc hsFunc)
        (fun ξ hξ => heredCardLtIn_subset_ultrapower hκM hWκ hκCard hlam₀M hlam₀Ord hU₀ _
          (heredCardLtIn_isTransitive hθM hθCard x hxH (apply_mem_codomain hsFunc hξ)))
      have hksSurj : IsSurjection lam₀ (k x) (k s) := by
        let surjF : ZFFormula := .and (isFunc 0 1 2) (ball 1 (bex 1 (pairMemF 0 1 4)))
        let ρ : ℕ → ZFSet.{u} := fun | 0 => lam₀ | 1 => x | _ => s
        have hρN₀ : ∀ i, ρ i ∈ N₀ := fun | 0 => hlam₀N₀ | 1 => hxN₀ | _ + 2 => hsN₀
        have hN₀ : Realize N₀ surjF ρ := by
          have hT0 := TransitiveModel.trans (M := N₀)
          dsimp only [surjF]
          rw [realize_and, realize_isFunc hT0 hlam₀N₀ hxN₀ hsN₀,
            realize_ball_of_transitive hT0 hxN₀]
          refine ⟨hsFunc, fun y hy => ?_⟩
          rw [realize_bex_of_transitive hT0 (by simpa only [envCons_succ, ρ] using hlam₀N₀)]
          obtain ⟨ξ, hξ, hξy⟩ := hsSurj y hy
          exact ⟨ξ, hξ, (realize_pairMemF (M := N₀) (by simpa [ρ] using hsN₀)).mpr hξy⟩
        have hN := (hkElem surjF ρ hρN₀).mp hN₀
        have hT := TransitiveModel.trans (M := N)
        dsimp only [surjF] at hN
        rw [realize_and,
          realize_isFunc hT (hkMem lam₀ hlam₀N₀) (hkMem x hxN₀) (hkMem s hsN₀),
          realize_ball_of_transitive hT (hkMem x hxN₀)] at hN
        simp only [Function.comp_apply, ρ, k, hkLam] at hN
        refine ⟨hN.1, fun w hw => ?_⟩
        have h := hN.2 w hw
        rw [realize_bex_of_transitive hT (by simpa [ρ, k, hkLam] using hkMem lam₀ hlam₀N₀)] at h
        obtain ⟨ξ, hξ, hpair⟩ := h
        rw [realize_pairMemF (M := N) (by simpa [ρ] using hkMem s hsN₀)] at hpair
        simp only [envCons_zero, envCons_succ, Function.comp_apply, hkLam] at hξ hpair
        exact ⟨ξ, hξ, hpair⟩
      ext w
      constructor
      · intro hwkx
        obtain ⟨ξ, hξ, hξw⟩ := hksSurj.2 w hwkx
        let y := apply s ξ
        have hyx : y ∈ x := apply_mem_codomain hsFunc hξ
        have hyN₀ : y ∈ N₀ := TransitiveModel.trans hxN₀ hyx
        have hξN₀ : ξ ∈ N₀ := TransitiveModel.trans hlam₀N₀ hξ
        let ρp : ℕ → ZFSet.{u} := fun | 0 => ξ | 1 => y | _ => s
        have hρp : ∀ i, ρp i ∈ N₀ := fun | 0 => hξN₀ | 1 => hyN₀ | _ + 2 => hsN₀
        have hPairN₀ : Realize N₀ (pairMemF 0 1 2) ρp := by
          rw [realize_pairMemF (M := N₀) hsN₀]
          exact pair_apply_mem (isFunction_of_isFunc hsFunc) ((dom_eq_of_isFunc hsFunc).symm ▸ hξ)
        have hPairN := (hkElem (pairMemF 0 1 2) ρp hρp).mp hPairN₀
        rw [realize_pairMemF (M := N) (hkMem s hsN₀)] at hPairN
        simp only [Function.comp_apply, ρp, k, hkAlpha ξ hξ,
          ih y hyx (heredCardLtIn_isTransitive hθM hθCard x hxH hyx)] at hPairN
        have hwEq : w = y := (isFunction_of_isFunc hksSurj.1).2 ξ w y hξw hPairN
        exact hwEq ▸ hyx
      · intro hwx
        have hwN₀ : w ∈ N₀ := TransitiveModel.trans hxN₀ hwx
        let ρm : ℕ → ZFSet.{u} := fun | 0 => w | _ => x
        have hρm : ∀ i, ρm i ∈ N₀ := fun | 0 => hwN₀ | _ + 1 => hxN₀
        have hmem := (hkElem (.mem 0 1) ρm hρm).mp hwx
        simpa [Function.comp_apply, ρm, k,
          ih w hwx (heredCardLtIn_isTransitive hθM hθCard x hxH hwx)] using hmem

/-- **`ultrapower_factor_restriction`**: for `κ ⊆ λ₀ ⊆ λ`, the restricted ultrafilter `U₀` is a
normal fine `κ`-complete ultrafilter on `P_κ(λ₀)^M` in `M`, and the factor embedding
`k : N_{U₀} ≺ N_U` is elementary, satisfies `k ∘ j_{U₀} = j_U`, and fixes every element of
`H(λ₀^+)^M` (as well as `λ₀`). -/
theorem ultrapower_factor_restriction {κ lam U lam₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (_hlamOrd : ZFSet.IsOrdinal lam)
    (hlam₀M : lam₀ ∈ M) (hlam₀Ord : ZFSet.IsOrdinal lam₀) (hsub : lam₀ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    let hU₀ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₀M hsub hU
    let N₀ := ultrapowerCarrier M hκM hWκ hlam₀M hU₀
    let N := ultrapowerCarrier M hκM hWκ hlamM hU
    let j₀ := ultrapowerEmb M hκM hWκ hlam₀M hU₀
    let j := ultrapowerEmb M hκM hWκ hlamM hU
    let k := factorEmb M hκM hWκ hlamM hlam₀M hsub hU
    (∀ x ∈ N₀, k x ∈ N) ∧
    (∀ φ ρ, (∀ i, ρ i ∈ N₀) → (Realize N₀ φ ρ ↔ Realize N φ (k ∘ ρ))) ∧
    (∀ x ∈ M, k (j₀ x) = j x) ∧
    (∀ α ∈ lam₀, k α = α) ∧
    k lam₀ = lam₀ ∧
    (∀ x ∈ heredCardLtIn M (cardSuccIn M lam₀), k x = x) := by
  obtain ⟨hkLam, hkAlpha⟩ :=
    factorEmb_eq_self_on_lam hκM hWκ hκCard hlamM hlam₀M hlam₀Ord hsub hU
  exact ⟨fun _ hx => factorEmb_mem_carrier hκM hWκ hlamM hlam₀M hsub hU hx,
    fun φ ρ hρ => factorEmb_elementary hκM hWκ hlamM hlam₀M hsub hU φ ρ hρ,
    fun _ hxM => factorEmb_comp_ultrapowerEmb hκM hWκ hlamM hlam₀M hsub hU hxM,
    hkAlpha, hkLam,
    factorEmb_eq_self_of_mem_heredCardLtIn hκM hWκ hκCard hlamM hlam₀M hlam₀Ord hsub hU
      hkLam hkAlpha⟩

/-! ### Agreement of `N_U` with `M` on `𝒫`, `funsIn`, `P_κ(λ₁)`, `V_κ`, and Ultrafilters -/

/-- If `B ∈ N_U` and `|B|^M ≤ λ`, then `𝒫^{N_U}(B) = 𝒫^M(B)`. -/
theorem powersetIn_ultrapower_eq {κ lam U B : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hBN : B ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hBInj : HasInjectionIn M B lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    TransitiveModel.powersetIn (ultrapowerCarrier M hκM hWκ hlamM hU) B =
      TransitiveModel.powersetIn M B := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hBM : B ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hBN
  ext x
  rw [TransitiveModel.mem_powersetIn (M := N) hBN, TransitiveModel.mem_powersetIn hBM]
  refine ⟨fun ⟨hxN, hxB⟩ => ⟨ultrapowerCarrier_subset hκM hWκ hlamM hU hxN, hxB⟩,
    fun ⟨hxM, hxB⟩ => ⟨subset_mem_ultrapower_of_hasInjectionIn hκM hWκ hκCard hlamM hlamOrd hU
      hxM (fun y hy => TransitiveModel.trans hBN (hxB hy))
      (hasInjectionIn_trans hxM hBM hlamM (hasInjectionIn_of_subset hxM hxB) hBInj), hxB⟩⟩

/-- If `A, B ∈ N_U` and `|A|^M ≤ λ`, then `funsIn N_U A B = funsIn M A B`. -/
theorem funsIn_ultrapower_eq {κ lam U A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hAN : A ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hBN : B ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hAInj : HasInjectionIn M A lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    TransitiveModel.funsIn (ultrapowerCarrier M hκM hWκ hlamM hU) A B =
      TransitiveModel.funsIn M A B := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hAM : A ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hAN
  have hBM : B ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hBN
  ext f
  rw [TransitiveModel.mem_funsIn (M := N) hAN hBN, TransitiveModel.mem_funsIn hAM hBM]
  refine ⟨fun ⟨hfN, hfF⟩ => ⟨ultrapowerCarrier_subset hκM hWκ hlamM hU hfN, hfF⟩,
    fun ⟨hfM, hfF⟩ => ⟨?_, hfF⟩⟩
  have hfSubN : ∀ p ∈ f, p ∈ N := fun p hp => by
    obtain ⟨a, haA, b, hbB, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hp)
    exact TransitiveModel.pair_mem (M := N)
      (TransitiveModel.trans hAN haA) (TransitiveModel.trans hBN hbB)
  have hfInjA : HasInjectionIn M f A := by
    let proj := ZFSet.sep (fun q => ∃ p ∈ f, ∃ a ∈ A, q = ZFSet.pair p a ∧
        ∃ b ∈ B, p = ZFSet.pair a b) (ZFSet.prod f A)
    have hprojM : proj ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=q, 1=f, 2=A, 3=B`
          ∃ p ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair p a ∧ ∃ b ∈ ρ 3, p = ZFSet.pair a b) :=
        PureDelta0.bex 1 (PureDelta0.bex 3
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [f, A, B] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hfM hAM)
    refine ⟨proj, hprojM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ _ p₂ _ a _ h1 h2 => ?_⟩
    · obtain ⟨a, haA, b, hbB, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hp)
      refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, haA⟩,
        ZFSet.pair a b, hp, a, haA, rfl, b, hbB, rfl⟩, fun a' ha' => ?_⟩
      obtain ⟨_, _, _, _, _, hq, b', _, hp'⟩ := ZFSet.mem_sep.mp ha'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
      exact (ZFSet.pair_inj.mp hp').1.symm
    · obtain ⟨_, _, _, _, _, hq1, b₁, _, hp1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq1
      obtain ⟨_, _, _, _, _, hq2, b₂, _, hp2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq2
      have h1f := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
      have h2f := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1
      rw [hp1] at h1f; rw [hp2] at h2f
      have hb : b₁ = b₂ := (isFunction_of_isFunc hfF).2 a b₁ b₂ h1f h2f
      rw [hp1, hp2, hb]
  exact subset_mem_ultrapower_of_hasInjectionIn hκM hWκ hκCard hlamM hlamOrd hU
    hfM hfSubN (hasInjectionIn_trans hfM hAM hlamM hfInjA hAInj)

/-- If `A, B ∈ N_U` and `|A|^M ≤ λ`, then `HasInjectionIn N_U A B ↔ HasInjectionIn M A B`. -/
theorem hasInjectionIn_ultrapower_iff {κ lam U A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hAN : A ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hBN : B ∈ ultrapowerCarrier M hκM hWκ hlamM hU)
    (hAInj : HasInjectionIn M A lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    HasInjectionIn (ultrapowerCarrier M hκM hWκ hlamM hU) A B ↔ HasInjectionIn M A B := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hAM : A ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hAN
  have hBM : B ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hBN
  constructor
  · rintro ⟨f, hfN, hfInj⟩
    exact ⟨f, ultrapowerCarrier_subset hκM hWκ hlamM hU hfN, hfInj⟩
  · rintro ⟨f, hfM, hfInj⟩
    have hfD : f ∈ TransitiveModel.funsIn N A B := by
      rw [funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hAN hBN hAInj]
      exact (TransitiveModel.mem_funsIn hAM hBM).mpr ⟨hfM, hfInj.1⟩
    exact ⟨f, ((TransitiveModel.mem_funsIn (M := N) hAN hBN).mp hfD).1, hfInj⟩

/-- If `λ₁ ∈ M` is an ordinal with `λ₁ ⊆ λ`, then `P_κ(λ₁)^{N_U} = P_κ(λ₁)^M`. -/
theorem pKappaLambdaIn_ultrapower_eq {κ lam U lam₁ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hlam₁M : lam₁ ∈ M) (hlam₁Ord : ZFSet.IsOrdinal lam₁) (hlam₁Sub : lam₁ ⊆ lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    pKappaLambdaIn (ultrapowerCarrier M hκM hWκ hlamM hU) κ lam₁ = pKappaLambdaIn M κ lam₁ := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hκN : κ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκCard.1
  have hlam₁N : lam₁ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hlam₁M hlam₁Ord
  have hlam₁Inj : HasInjectionIn M lam₁ lam := hasInjectionIn_of_subset hlam₁M hlam₁Sub
  have hPowEq := powersetIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hlam₁N hlam₁Inj
  ext x
  rw [mem_pKappaLambdaIn (M := N) hlam₁N, mem_pKappaLambdaIn hlam₁M]
  constructor
  · rintro ⟨hxN, hxSub, γ, hγκ, hxγ⟩
    have hxM := ultrapowerCarrier_subset hκM hWκ hlamM hU hxN
    have hxInj : HasInjectionIn M x lam :=
      hasInjectionIn_trans hxM hlam₁M hlamM (hasInjectionIn_of_subset hxM hxSub) hlam₁Inj
    exact ⟨hxM, hxSub, γ, hγκ,
      (hasInjectionIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU hxN
        (TransitiveModel.trans hκN hγκ) hxInj).mp hxγ⟩
  · rintro ⟨hxM, hxSub, γ, hγκ, hxγ⟩
    have hxPow : x ∈ TransitiveModel.powersetIn N lam₁ := by
      rw [hPowEq]; exact (TransitiveModel.mem_powersetIn hlam₁M).mpr ⟨hxM, hxSub⟩
    have hxN : x ∈ N := ((TransitiveModel.mem_powersetIn (M := N) hlam₁N).mp hxPow).1
    have hxInj : HasInjectionIn M x lam :=
      hasInjectionIn_trans hxM hlam₁M hlamM (hasInjectionIn_of_subset hxM hxSub) hlam₁Inj
    exact ⟨hxN, hxSub, γ, hγκ,
      (hasInjectionIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU hxN
        (TransitiveModel.trans hκN hγκ) hxInj).mpr hxγ⟩

/-- If every `V_α^M` (`α ∈ κ`) has size `< κ`, then `V_κ^{N_U} = V_κ^M`. -/
theorem vStageIn_ultrapower_eq {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ)
    (hlamM : lam ∈ M) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    vStageIn (ultrapowerCarrier M hκM hWκ hlamM hU) κ = vStageIn M κ := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hκN : κ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκOrd
  ext x
  rw [mem_vStageIn_iff (M := N) hκN hκOrd, mem_vStageIn_iff hκM hκOrd]
  refine ⟨fun ⟨hxN, hrk⟩ => ⟨ultrapowerCarrier_subset hκM hWκ hlamM hU hxN, hrk⟩,
    fun ⟨hxM, hrk⟩ => ⟨?_, hrk⟩⟩
  have hxV : x ∈ vStageIn M κ := (mem_vStageIn_iff hκM hκOrd).mpr ⟨hxM, hrk⟩
  have hFix := j_U_eq_self_of_mem_vStageIn hκM hWκ hκOrd hSmallV hlamM hU hxV
  exact hFix ▸ ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hxM

/-- Agreement of normal fine `κ`-complete ultrafilters on `P_κ(λ₁)` between `M` and `N_U` whenever
`κ ⊆ λ₁ ⊆ λ`, `|P_κ(λ₁)^M|^M ≤ λ`, and `|𝒫^M(P_κ(λ₁)^M)|^M ≤ λ`. -/
theorem isNormalFineKappaCompleteUltrafilterIn_ultrapower_iff {κ lam U lam₁ U₁ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hlam₁M : lam₁ ∈ M) (hlam₁Ord : ZFSet.IsOrdinal lam₁)
    (hκSub : κ ⊆ lam₁) (hlam₁Sub : lam₁ ⊆ lam)
    (hP₁Inj : HasInjectionIn M (pKappaLambdaIn M κ lam₁) lam)
    (hQ₁Inj : HasInjectionIn M (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁)) lam) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    IsNormalFineKappaCompleteUltrafilterIn (ultrapowerCarrier M hκM hWκ hlamM hU) κ lam₁ U₁ ↔
      IsNormalFineKappaCompleteUltrafilterIn M κ lam₁ U₁ := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hκN : κ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκCard.1
  have hlam₁N : lam₁ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hlam₁M hlam₁Ord
  have hP₁Eq : pKappaLambdaIn N κ lam₁ = pKappaLambdaIn M κ lam₁ :=
    pKappaLambdaIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hlam₁M hlam₁Ord hlam₁Sub
  have hP₁N : pKappaLambdaIn M κ lam₁ ∈ N := hP₁Eq ▸ pKappaLambdaIn_mem (M := N) hκN hlam₁N
  have hQ₁Eq : TransitiveModel.powersetIn N (pKappaLambdaIn M κ lam₁) =
      TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁) :=
    powersetIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hP₁N hP₁Inj
  have hQ₁N : TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁) ∈ N :=
    hQ₁Eq ▸ TransitiveModel.powersetIn_mem (M := N) hP₁N
  constructor
  · intro hU₁
    refine
      { mem := ultrapowerCarrier_subset hκM hWκ hlamM hU hU₁.mem
        subset_powerset := fun A hA => hQ₁Eq ▸ hP₁Eq ▸ hU₁.subset_powerset hA
        empty_notMem := hU₁.empty_notMem
        top_mem := hP₁Eq ▸ hU₁.top_mem
        upward := fun A hA B hB hAB => hU₁.upward A hA B (hP₁Eq.symm ▸ hQ₁Eq.symm ▸ hB) hAB
        inter_mem := hU₁.inter_mem
        ultra := fun A hA => by
          have h := hU₁.ultra A (hP₁Eq.symm ▸ hQ₁Eq.symm ▸ hA)
          rwa [hP₁Eq] at h
        fine := fun α hα => hP₁Eq ▸ hU₁.fine α hα
        kappa_complete := fun γ hγκ g hgM hgFunc => by
          have hγN : γ ∈ N := TransitiveModel.trans hκN hγκ
          have hγM : γ ∈ M := TransitiveModel.trans hκM hγκ
          have hγInj : HasInjectionIn M γ lam :=
            hasInjectionIn_of_subset hγM fun z hz =>
              hlam₁Sub (hκSub (hκCard.1.isTransitive _ hγκ hz))
          have hgN : g ∈ N := by
            have hD : g ∈ TransitiveModel.funsIn N γ U₁ := by
              rw [funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hγN hU₁.mem hγInj]
              exact (TransitiveModel.mem_funsIn hγM
                (ultrapowerCarrier_subset hκM hWκ hlamM hU hU₁.mem)).mpr ⟨hgM, hgFunc⟩
            exact ((TransitiveModel.mem_funsIn (M := N) hγN hU₁.mem).mp hD).1
          exact hP₁Eq ▸ hU₁.kappa_complete γ hγκ g hgN hgFunc
        normal := fun A hA g hgM hgFunc hreg => by
          have hAN : A ∈ N := TransitiveModel.trans hU₁.mem hA
          have hAM : A ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU hAN
          have hASub : A ⊆ pKappaLambdaIn M κ lam₁ :=
            ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlam₁M)).mp
              (hQ₁Eq ▸ hP₁Eq ▸ hU₁.subset_powerset hA)).2
          have hAInj : HasInjectionIn M A lam :=
            hasInjectionIn_trans hAM (pKappaLambdaIn_mem hκM hlam₁M) hlamM
              (hasInjectionIn_of_subset hAM hASub) hP₁Inj
          have hgN : g ∈ N := by
            have hD : g ∈ TransitiveModel.funsIn N A lam₁ := by
              rw [funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hAN hlam₁N hAInj]
              exact (TransitiveModel.mem_funsIn hAM hlam₁M).mpr ⟨hgM, hgFunc⟩
            exact ((TransitiveModel.mem_funsIn (M := N) hAN hlam₁N).mp hD).1
          exact hU₁.normal A hA g hgN hgFunc hreg }
  · intro hU₁
    have hU₁N : U₁ ∈ N := subset_mem_ultrapower_of_hasInjectionIn hκM hWκ hκCard hlamM hlamOrd hU
      hU₁.mem (fun A hA => TransitiveModel.trans hQ₁N (hU₁.subset_powerset hA))
      (hasInjectionIn_trans hU₁.mem
        (TransitiveModel.powersetIn_mem (pKappaLambdaIn_mem hκM hlam₁M)) hlamM
        (hasInjectionIn_of_subset hU₁.mem hU₁.subset_powerset) hQ₁Inj)
    refine
      { mem := hU₁N
        subset_powerset := fun A hA => hP₁Eq.symm ▸ hQ₁Eq.symm ▸ hU₁.subset_powerset hA
        empty_notMem := hU₁.empty_notMem
        top_mem := hP₁Eq.symm ▸ hU₁.top_mem
        upward := fun A hA B hB hAB => hU₁.upward A hA B (hQ₁Eq ▸ hP₁Eq ▸ hB) hAB
        inter_mem := hU₁.inter_mem
        ultra := fun A hA => by
          have h := hU₁.ultra A (hQ₁Eq ▸ hP₁Eq ▸ hA)
          rwa [← hP₁Eq] at h
        fine := fun α hα => hP₁Eq.symm ▸ hU₁.fine α hα
        kappa_complete := fun γ hγκ g hgN hgFunc =>
          hP₁Eq.symm ▸ hU₁.kappa_complete γ hγκ g
            (ultrapowerCarrier_subset hκM hWκ hlamM hU hgN) hgFunc
        normal := fun A hA g hgN hgFunc hreg =>
          hU₁.normal A hA g (ultrapowerCarrier_subset hκM hWκ hlamM hU hgN) hgFunc hreg }

end UltrapowerStructure

/-! ## Section 6: Laver's 1978 Diamond Theorem -/

section LaverDiamond

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For `α ⊆ λ`, the projection `x ↦ x ∩ α` collapses to `α` itself in `Ult(M, U)`. -/
theorem ultCollapse_proj_kappa_eq {α lam U : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαOrd : ZFSet.IsOrdinal α)
    (hlamM : lam ∈ M) (hαSub : α ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M α lam U) :
    ultCollapse hαM hWα hlamM hU
      (Quotient.mk (ultSetoid M hαM hlamM hU) (projUltFun hαM hlamM hαM)) = α := by
  ext w
  rw [mem_ultCollapse_projUltFun hαM hWα hlamM hαM hαSub hU]
  constructor
  · rintro ⟨β, hβα, rfl⟩
    rwa [j_U_eq_self_of_lt_kappa hαM hWα hαOrd hlamM hU hβα]
  · intro hwα
    exact ⟨w, hwα, (j_U_eq_self_of_lt_kappa hαM hWα hαOrd hlamM hU hwα).symm⟩

/-- Given `r : α → V_α^M`, the function `laverEvalFun M α lam r : P_α(λ)^M → V_α^M` sends
`z ↦ apply r (z ∩ α)` when `z ∩ α ∈ α`, and `z ↦ ∅` otherwise. -/
def laverEvalFun (M : Set ZFSet.{u}) [TransitiveModel M] (α lam r : ZFSet.{u}) : ZFSet.{u} :=
  let P := pKappaLambdaIn M α lam
  let V := vStageIn M α
  ZFSet.sep (fun p => ∃ z ∈ P, ∃ y ∈ V, p = ZFSet.pair z y ∧
    ((z ∩ α ∈ α ∧ ZFSet.pair (z ∩ α) y ∈ r) ∨ (z ∩ α ∉ α ∧ y = ∅))) (ZFSet.prod P V)

theorem laverEvalFun_mem_funsIn {α lam r : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαOrd : ZFSet.IsOrdinal α)
    (hlamM : lam ∈ M) (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α (vStageIn M α) r) :
    laverEvalFun M α lam r ∈ TransitiveModel.funsIn M (pKappaLambdaIn M α lam) (vStageIn M α) := by
  let P := pKappaLambdaIn M α lam
  let V := vStageIn M α
  have hPM := pKappaLambdaIn_mem (M := M) hαM hlamM
  have hVM := vStageIn_mem (M := M) hαM
  have h0α : (∅ : ZFSet.{u}) ∈ α :=
    hαOrd.isTransitive.mem_trans ZFSet.omega_zero hWα
  have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hαM hαOrd).mpr
    ⟨TransitiveModel.empty_mem M, ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem h0α⟩
  let pr := (projUltFun (M := M) hαM hlamM hαM).val
  have hprM : pr ∈ M := (projUltFun (M := M) hαM hlamM hαM).property.1
  have hprFn := (projUltFun (M := M) hαM hlamM hαM).property.2.1
  have hprDom := (projUltFun (M := M) hαM hlamM hαM).property.2.2
  have hSepM : laverEvalFun M α lam r ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=P, 2=V, 3=α, 4=r, 5=pr`
        ∃ z ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair z y ∧
          ∃ i ∈ ran (ρ 5), ZFSet.pair z i ∈ ρ 5 ∧
            ((i ∈ ρ 3 ∧ ZFSet.pair i y ∈ ρ 4) ∨ (i ∉ ρ 3 ∧ ∀ w ∈ y, w ∈ y ∧ w ∉ y))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_ran 7
            ((PureDelta0.pair_mem 2 0 8).and
              (((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 0 1 7)).or
                ((PureDelta0.mem 0 6).not.and
                  (PureDelta0.ball 1 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 2).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [P, V, α, r, pr] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    unfold laverEvalFun
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hPM hVM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun z => and_congr_right fun hzP =>
      exists_congr fun y => and_congr_right fun _ => and_congr_right fun _ => ?_
    have hEmptyIff : (∀ w ∈ y, w ∈ y ∧ w ∉ y) ↔ y = ∅ := by
      constructor
      · intro h; ext w; simp only [ZFSet.notMem_empty, iff_false]; intro hw; exact (h w hw).2 hw
      · intro h w hw; subst h; exact (ZFSet.notMem_empty _ hw).elim
    constructor
    · rintro ⟨i, _, hzi, hor⟩
      have hiEq : i = z ∩ α :=
        (apply_eq_of_mem hprFn hzi).symm.trans (apply_projUltFun hαM hlamM hαM hzP)
      subst hiEq
      exact hor.imp id fun ⟨h1, h2⟩ => ⟨h1, hEmptyIff.mp h2⟩
    · intro hor
      have hzi : ZFSet.pair z (z ∩ α) ∈ pr := by
        rw [← apply_projUltFun hαM hlamM hαM hzP]
        exact pair_apply_mem hprFn (by rw [hprDom]; exact hzP)
      exact ⟨z ∩ α, mem_ran.mpr ⟨z, hzi⟩, hzi, hor.imp id fun ⟨h1, h2⟩ => ⟨h1, hEmptyIff.mpr h2⟩⟩
  refine (TransitiveModel.mem_funsIn hPM hVM).mpr ⟨hSepM, ?_, fun z hzP => ?_⟩
  · unfold laverEvalFun; exact ZFSet.sep_subset
  · by_cases hi : z ∩ α ∈ α
    · have hyV : apply r (z ∩ α) ∈ V := apply_mem_codomain hrFunc hi
      have hip : ZFSet.pair (z ∩ α) (apply r (z ∩ α)) ∈ r :=
        pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hi)
      refine ⟨apply r (z ∩ α), ?_, fun y' hy' => ?_⟩
      · unfold laverEvalFun
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzP, hyV⟩,
          z, hzP, _, hyV, rfl, Or.inl ⟨hi, hip⟩⟩
      · unfold laverEvalFun at hy'
        obtain ⟨_, _, _, _, _, hp, hor⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases hor with ⟨_, hmem⟩ | ⟨hnot, _⟩
        · exact (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hmem).symm
        · exact (hnot hi).elim
    · refine ⟨∅, ?_, fun y' hy' => ?_⟩
      · unfold laverEvalFun
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzP, h0V⟩,
          z, hzP, ∅, h0V, rfl, Or.inr ⟨hi, rfl⟩⟩
      · unfold laverEvalFun at hy'
        obtain ⟨_, _, _, _, _, hp, hor⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases hor with ⟨hmem, _⟩ | ⟨_, rfl⟩
        · exact (hi hmem).elim
        · rfl

theorem apply_laverEvalFun_of_mem {α lam r z : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαOrd : ZFSet.IsOrdinal α)
    (hlamM : lam ∈ M) (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α (vStageIn M α) r)
    (hzP : z ∈ pKappaLambdaIn M α lam) (hi : z ∩ α ∈ α) :
    apply (laverEvalFun M α lam r) z = apply r (z ∩ α) := by
  have hf := ((TransitiveModel.mem_funsIn (pKappaLambdaIn_mem hαM hlamM) (vStageIn_mem hαM)).mp
    (laverEvalFun_mem_funsIn hαM hWα hαOrd hlamM hrM hrFunc)).2
  have hp := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hzP)
  unfold laverEvalFun at hp
  obtain ⟨_, _, _, _, _, hpeq, hor⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
  rcases hor with ⟨_, hmem⟩ | ⟨hnot, _⟩
  · exact (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hmem).symm
  · exact (hnot hi).elim

/-- **`apply (j_U r) α = apply π (laverEvalFun M α lam r)`** for every Mostowski collapse
approximation `π` on `funsIn M (P_α(λ)^M) (V_α^M)`. -/
theorem apply_ultrapowerEmb_kappa_eq_approx {α lam U r π : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαCard : IsCardinalIn M α)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam) (hαSub : α ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M α lam U)
    (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α (vStageIn M α) r)
    (hπ : IsUltCollapseApprox (pKappaLambdaIn M α lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M α lam) (vStageIn M α)) π) :
    apply (ultrapowerEmb M hαM hWα hlamM hU r) α = apply π (laverEvalFun M α lam r) := by
  let N := ultrapowerCarrier M hαM hWα hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hαM hWα hlamM hU
  let P := pKappaLambdaIn M α lam
  let V := vStageIn M α
  have hPM := pKappaLambdaIn_mem (M := M) hαM hlamM
  have hVM := vStageIn_mem (M := M) hαM
  have h0α : (∅ : ZFSet.{u}) ∈ α := hαCard.1.isTransitive.mem_trans ZFSet.omega_zero hWα
  have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hαM hαCard.1).mpr
    ⟨TransitiveModel.empty_mem M, ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem h0α⟩
  have hVTrans : V.IsTransitive := fun a ha b hba => by
    obtain ⟨haM, hark⟩ := (mem_vStageIn_iff hαM hαCard.1).mp ha
    exact (mem_vStageIn_iff hαM hαCard.1).mpr
      ⟨TransitiveModel.trans haM hba, (ZFSet.rank_lt_of_mem hba).trans hark⟩
  have hEvalD := laverEvalFun_mem_funsIn hαM hWα hαCard.1 hlamM hrM hrFunc
  obtain ⟨hEvalM, hEvalF⟩ := (TransitiveModel.mem_funsIn hPM hVM).mp hEvalD
  let hf : UltFun M α lam := ⟨laverEvalFun M α lam r, hEvalM,
    isFunction_of_isFunc hEvalF, dom_eq_of_isFunc hEvalF⟩
  have hColEq : ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU) hf) =
      apply π (laverEvalFun M α lam r) :=
    ultCollapse_eq_apply_approx hαM hWα hlamM hU hVM hVTrans h0V hπ hf hEvalD
  -- Since `α ⊆ lam ∈ j_U α`, we have `α ∈ j_U α`, so `{ z ∈ P | z ∩ α ∈ α } ∈ U`!
  have hαInJα : α ∈ ultrapowerEmb M hαM hWα hlamM hU α := by
    have hlamLt := j_U_kappa_gt_lambda hαM hWα hαCard hlamM hlamOrd hU
    have hjαOrd := ultrapowerEmb_isOrdinal hαM hWα hlamM hU hαM hαCard.1
    rcases ZFSet.IsOrdinal.mem_trichotomous hαCard.1 hlamOrd with hlt | heq | hgt
    · exact hjαOrd.isTransitive.mem_trans hlt hlamLt
    · exact heq ▸ hlamLt
    · exact (ZFSet.mem_irrefl _ (hαSub hgt)).elim
  have hGoodU : ultMemSet M α lam (projUltFun hαM hlamM hαM).val
      (constUltFun hαM hlamM hαM).val ∈ U := by
    have h1 : ultCollapse hαM hWα hlamM hU
        (Quotient.mk (ultSetoid M hαM hlamM hU) (projUltFun hαM hlamM hαM)) ∈
        ultrapowerEmb M hαM hWα hlamM hU α := by
      rwa [ultCollapse_proj_kappa_eq hαM hWα hαCard.1 hlamM hαSub hU]
    rw [ultrapowerEmb_eq hαM hWα hlamM hU hαM, ultCollapse_mem_iff hαM hWα hlamM hU] at h1
    exact h1
  let ρ : ℕ → UltFun M α lam := fun | 0 => projUltFun hαM hlamM hαM
                                    | 1 => hf
                                    | _ => constUltFun hαM hlamM hrM
  have hPairU : ZFSet.sep (fun z => Realize M (pairMemF 0 1 2) (fun i => apply (ρ i).val z)) P ∈
      U := by
    refine hU.mem_of_superset hαM hlamM hGoodU ?_ ZFSet.sep_subset fun z hzG => ?_
    · have hD := definable_realize_apply (M := M) (pairMemF 0 1 2) 0
        (fun i => (ρ i).val) (fun i => (ρ i).property.1)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero]) hPM
    · obtain ⟨hzP, hmem⟩ := ZFSet.mem_sep.mp hzG
      rw [apply_projUltFun hαM hlamM hαM hzP, constUltFun, apply_mkConstFunc hzP] at hmem
      refine ZFSet.mem_sep.mpr ⟨hzP, ?_⟩
      have h2M : apply (ρ 2).val z ∈ M := by
        change apply (mkConstFunc P r) z ∈ M; rw [apply_mkConstFunc hzP]; exact hrM
      rw [realize_pairMemF h2M]
      change ZFSet.pair (apply (projUltFun hαM hlamM hαM).val z)
        (apply (laverEvalFun M α lam r) z) ∈ apply (mkConstFunc P r) z
      rw [apply_projUltFun hαM hlamM hαM hzP,
        apply_laverEvalFun_of_mem hαM hWα hαCard.1 hlamM hrM hrFunc hzP hmem,
        apply_mkConstFunc hzP]
      exact pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hmem)
  have hR := (realize_ultrapowerCarrier_iff_los hαM hWα hlamM hU (pairMemF 0 1 2) ρ).mpr hPairU
  have hjrN : ultrapowerEmb M hαM hWα hlamM hU r ∈ N :=
    ultrapowerEmb_mem_carrier hαM hWα hlamM hU hrM
  have h2N : ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU) (ρ 2)) ∈ N :=
    ⟨_, rfl⟩
  rw [realize_pairMemF (M := N) h2N] at hR
  change ZFSet.pair
    (ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU)
      (projUltFun hαM hlamM hαM)))
    (ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU) hf)) ∈
    ultCollapse hαM hWα hlamM hU (Quotient.mk (ultSetoid M hαM hlamM hU)
      (constUltFun hαM hlamM hrM)) at hR
  rw [ultCollapse_proj_kappa_eq hαM hWα hαCard.1 hlamM hαSub hU, hColEq,
    ← ultrapowerEmb_eq hαM hWα hlamM hU hrM] at hR
  have hjrFn : IsFunction (ultrapowerEmb M hαM hWα hlamM hU r) := by
    have hMFn : Realize M (isFunctionF 0) (fun _ => r) :=
      (realize_isFunctionF hrM).mpr (isFunction_of_isFunc hrFunc)
    have hNFn := (ultrapowerEmb_elementary hαM hWα hlamM hU (isFunctionF 0)
      (fun _ => r) (fun _ => hrM)).mp hMFn
    exact (realize_isFunctionF (M := N) hjrN).mp hNFn
  exact apply_eq_of_mem hjrFn hR

/-- Internal (Mostowski-collapse) formulation of `apply (j_U r) α = x` inside `M`:
there exists `π ∈ M` satisfying `IsUltCollapseApprox (P_α(λ)^M) U (funsIn M (P_α(λ)^M) (V_α^M)) π`
with `(laverEvalFun M α lam r, x) ∈ π`. -/
def UltApplyAtKappaEq (M : Set ZFSet.{u}) [TransitiveModel M]
    (α lam U r x : ZFSet.{u}) : Prop :=
  ∃ π ∈ M, IsUltCollapseApprox (pKappaLambdaIn M α lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M α lam) (vStageIn M α)) π ∧
    ZFSet.pair (laverEvalFun M α lam r) x ∈ π

theorem ultApplyAtKappaEq_iff_ultrapowerEmb {α lam U r x : ZFSet.{u}}
    (hαM : α ∈ M) (hWα : ZFSet.omega.{u} ∈ α) (hαCard : IsCardinalIn M α)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam) (hαSub : α ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M α lam U)
    (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc α (vStageIn M α) r) :
    UltApplyAtKappaEq M α lam U r x ↔ apply (ultrapowerEmb M hαM hWα hlamM hU r) α = x := by
  have hVM := vStageIn_mem (M := M) hαM
  have hEvalD := laverEvalFun_mem_funsIn hαM hWα hαCard.1 hlamM hrM hrFunc
  constructor
  · rintro ⟨π, _, hπ, hpx⟩
    rw [apply_ultrapowerEmb_kappa_eq_approx hαM hWα hαCard hlamM hlamOrd hαSub hU hrM hrFunc hπ]
    exact apply_eq_of_mem hπ.1 hpx
  · intro heq
    obtain ⟨π, hπM, hπ⟩ := (exists_ultCollapseApprox_and_wf hαM hWα hlamM hU hVM).1
    refine ⟨π, hπM, hπ, ?_⟩
    rw [← heq, apply_ultrapowerEmb_kappa_eq_approx hαM hWα hαCard hlamM hlamOrd hαSub hU
      hrM hrFunc hπ]
    exact pair_apply_mem hπ.1 (by rw [hπ.2.1]; exact hEvalD)

/-- Agreement of `UltApplyAtKappaEq` between `M` and `N_U` when `lam₁ ⊆ lam` and `|P_κ(lam₁)|,
|𝒫^M(P_κ(lam₁))| ≤ lam`. -/
theorem ultApplyAtKappaEq_ultrapower_iff {κ lam U lam₁ U₁ r x : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hlam₁M : lam₁ ∈ M) (hlam₁Ord : ZFSet.IsOrdinal lam₁)
    (hκSub : κ ⊆ lam₁) (hlam₁Sub : lam₁ ⊆ lam)
    (hP₁Inj : HasInjectionIn M (pKappaLambdaIn M κ lam₁) lam)
    (hQ₁Inj : HasInjectionIn M (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁)) lam)
    (hU₁M : IsNormalFineKappaCompleteUltrafilterIn M κ lam₁ U₁)
    (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc κ (vStageIn M κ) r) :
    let _ : TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) :=
      transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
    UltApplyAtKappaEq (ultrapowerCarrier M hκM hWκ hlamM hU) κ lam₁ U₁ r x ↔
      UltApplyAtKappaEq M κ lam₁ U₁ r x := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hκN : κ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκCard.1
  have hlam₁N : lam₁ ∈ N := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hlam₁M hlam₁Ord
  have hP₁Eq : pKappaLambdaIn N κ lam₁ = pKappaLambdaIn M κ lam₁ :=
    pKappaLambdaIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hlam₁M hlam₁Ord hlam₁Sub
  have hP₁N : pKappaLambdaIn M κ lam₁ ∈ N := hP₁Eq ▸ pKappaLambdaIn_mem (M := N) hκN hlam₁N
  have hVEq : vStageIn N κ = vStageIn M κ :=
    vStageIn_ultrapower_eq hκM hWκ hκCard.1 hSmallV hlamM hU
  have hVN : vStageIn M κ ∈ N := hVEq ▸ vStageIn_mem (M := N) hκN
  have hD₁Eq : TransitiveModel.funsIn N (pKappaLambdaIn N κ lam₁) (vStageIn N κ) =
      TransitiveModel.funsIn M (pKappaLambdaIn M κ lam₁) (vStageIn M κ) := by
    rw [hP₁Eq, hVEq]
    exact funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hP₁N hVN hP₁Inj
  have hEvalEq : laverEvalFun N κ lam₁ r = laverEvalFun M κ lam₁ r := by
    unfold laverEvalFun; rw [hP₁Eq, hVEq]
  have hU₁N : IsNormalFineKappaCompleteUltrafilterIn N κ lam₁ U₁ :=
    (isNormalFineKappaCompleteUltrafilterIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU
      hlam₁M hlam₁Ord hκSub hlam₁Sub hP₁Inj hQ₁Inj).mpr hU₁M
  have hrN : r ∈ N := by
    have hrD : r ∈ TransitiveModel.funsIn N κ (vStageIn M κ) := by
      rw [funsIn_ultrapower_eq hκM hWκ hκCard hlamM hlamOrd hU hκN hVN
        (hasInjectionIn_of_subset hκM fun z hz => hlam₁Sub (hκSub hz))]
      exact (TransitiveModel.mem_funsIn hκM (vStageIn_mem hκM)).mpr ⟨hrM, hrFunc⟩
    exact ((TransitiveModel.mem_funsIn (M := N) hκN hVN).mp hrD).1
  have hκCardN : IsCardinalIn N κ := by
    have hMCard : Realize M (.and (isOrdinal 0) (ball 0 (.not (hasInjectionF 1 0))))
        (fun _ => κ) := by
      rw [realize_and, realize_isOrdinal TransitiveModel.trans hκM,
        realize_ball_of_transitive TransitiveModel.trans hκM]
      refine ⟨hκCard.1, fun α hα => ?_⟩
      rw [realize_not, realize_hasInjectionF TransitiveModel.trans (by simpa using hκM)
        (TransitiveModel.trans hκM hα)]
      exact hκCard.2 α hα
    refine ⟨hκCard.1, fun α hα hInjN => ?_⟩
    exact hκCard.2 α hα (let ⟨f, hfN, hf⟩ := hInjN
      ⟨f, ultrapowerCarrier_subset hκM hWκ hlamM hU hfN, hf⟩)
  constructor
  · rintro ⟨π, hπN, hπ, hpx⟩
    refine ⟨π, ultrapowerCarrier_subset hκM hWκ hlamM hU hπN, ?_, hEvalEq ▸ hpx⟩
    rwa [hD₁Eq, hP₁Eq] at hπ
  · intro hM
    obtain ⟨π, hπN, hπ⟩ := (exists_ultCollapseApprox_and_wf (M := N) hκN hWκ hlam₁N hU₁N
      (vStageIn_mem (M := N) hκN)).1
    have hπM : IsUltCollapseApprox (pKappaLambdaIn M κ lam₁) U₁
        (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam₁) (vStageIn M κ)) π := by
      rwa [hD₁Eq, hP₁Eq] at hπ
    have hAppEq : apply (ultrapowerEmb M hκM hWκ hlam₁M hU₁M r) κ = x :=
      (ultApplyAtKappaEq_iff_ultrapowerEmb hκM hWκ hκCard hlam₁M hlam₁Ord hκSub hU₁M hrM hrFunc).mp
        hM
    have hVal : apply π (laverEvalFun M κ lam₁ r) = x :=
      (apply_ultrapowerEmb_kappa_eq_approx hκM hWκ hκCard hlam₁M hlam₁Ord hκSub hU₁M
        hrM hrFunc hπM).symm.trans hAppEq
    have hEvalD : laverEvalFun N κ lam₁ r ∈
        TransitiveModel.funsIn N (pKappaLambdaIn N κ lam₁) (vStageIn N κ) :=
      laverEvalFun_mem_funsIn (M := N) hκN hWκ hκCardN.1 hlam₁N hrN (hVEq.symm ▸ hrFunc)
    refine ⟨π, hπN, hπ, ?_⟩
    rw [← hVal, ← hEvalEq]
    exact pair_apply_mem hπ.1 (by rw [hπ.2.1]; exact hEvalD)

/-- **Laver's diamond function inside `M`**: `f ∈ M` maps `κ → V_κ^M`, and for every `x ∈ M` and
every ordinal `λ ∈ M` with `κ ⊆ λ` and `|tc {x}|^M ≤ λ`, there exists a normal fine `κ`-complete
ultrafilter `U ∈ M` on `P_κ(λ)^M` such that `apply (j_U f) κ = x`. -/
def IsLaverFunctionIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ f : ZFSet.{u}) : Prop :=
  f ∈ M ∧ ZFSet.IsFunc κ (vStageIn M κ) f ∧
  ∀ x ∈ M, ∀ lam ∈ M, ZFSet.IsOrdinal lam → κ ⊆ lam →
    HasInjectionIn M (tc ({x} : ZFSet.{u})) lam →
    ∃ (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
      (U : ZFSet.{u}) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U),
      apply (ultrapowerEmb M hκM hWκ hlamM hU f) κ = x

/-- Semantic counterexample predicate for Laver's recursion: `(lam, x)` witnesses failure of
`r : α → V_α^M` to be a Laver function at `(α, lam, x)`. -/
def IsLaverCounterexampleIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (α r lam x : ZFSet.{u}) : Prop :=
  HasInjectionIn M (tc ({x} : ZFSet.{u})) lam ∧
  ¬ ∃ U, IsNormalFineKappaCompleteUltrafilterIn M α lam U ∧ UltApplyAtKappaEq M α lam U r x

/-! ### First-Order Formulas for Laver's Recursion -/

/-- `v_t = tc {v_x}`. -/
def ZFFormula.isTcSingletonF (x t : ℕ) : ZFFormula :=
  .and (.mem x t)
    (.and (ball t (ball 0 (.mem 0 (t + 2))))
      (all ((ZFFormula.and (.mem (x + 1) 0) (ball 0 (ball 0 (.mem 0 2)))).imp (subset (t + 1) 0))))

theorem realize_isTcSingletonF {x t : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hxM : ρ x ∈ M) (htM : ρ t ∈ M) :
    Realize M (isTcSingletonF x t) ρ ↔ ρ t = tc ({ρ x} : ZFSet.{u}) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isTcSingletonF, realize_and, realize_and, realize_mem,
    realize_ball_of_transitive hT htM, realize_all]
  constructor
  · rintro ⟨hxt, htTr, hMin⟩
    have hTrans : (ρ t).IsTransitive := fun u hu v hvu => by
      have h1 := htTr u hu
      rw [realize_ball_of_transitive hT (hT htM hu)] at h1
      exact h1 v hvu
    have hSub1 : tc ({ρ x} : ZFSet.{u}) ⊆ ρ t :=
      tc_subset_of_isTransitive (fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hxt) hTrans
    have hTcM : tc ({ρ x} : ZFSet.{u}) ∈ M := tc_mem (TransitiveModel.singleton_mem hxM)
    have hMinTc := hMin (tc ({ρ x} : ZFSet.{u})) hTcM
    rw [realize_imp, realize_and, realize_mem, realize_ball_of_transitive hT hTcM,
      realize_subset hT (by simpa only [envCons_succ] using htM)] at hMinTc
    have hSub2 : ρ t ⊆ tc ({ρ x} : ZFSet.{u}) := hMinTc
      ⟨subset_tc ({ρ x} : ZFSet.{u}) (ZFSet.mem_singleton.mpr rfl), fun u hu => by
        rw [realize_ball_of_transitive hT (hT hTcM hu)]
        intro v hvu; exact isTransitive_tc ({ρ x} : ZFSet.{u}) u hu hvu⟩
    exact ZFSet.ext fun z => ⟨fun hz => hSub2 hz, fun hz => hSub1 hz⟩
  · intro heq
    rw [heq]
    refine ⟨subset_tc _ (ZFSet.mem_singleton.mpr rfl), fun u hu => ?_, fun s hsM => ?_⟩
    · rw [realize_ball_of_transitive hT (hT (heq ▸ htM) hu)]
      intro v hvu
      rw [realize_mem]; simp only [envCons_zero, envCons_succ, heq]
      exact isTransitive_tc _ u hu hvu
    · rw [realize_imp, realize_and, realize_mem, realize_ball_of_transitive hT hsM,
        realize_subset hT (by simpa only [envCons_succ] using (heq ▸ htM))]
      rintro ⟨hxs, hsTr⟩
      have hTr : s.IsTransitive := fun u hu v hvu => by
        have h1 := hsTr u hu
        rw [realize_ball_of_transitive hT (hT hsM hu)] at h1
        exact h1 v hvu
      simp only [envCons_zero, envCons_succ, heq]
      exact tc_subset_of_isTransitive (fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hxs) hTr

/-- `v_d = funsIn M v_a v_b`. -/
def ZFFormula.isFunsInF (a b d : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (d + 1)).iff (isFunc (a + 1) (b + 1) 0))

theorem realize_isFunsInF {a b d : ℕ} {ρ : ℕ → ZFSet.{u}}
    (haM : ρ a ∈ M) (hbM : ρ b ∈ M) (hdM : ρ d ∈ M) :
    Realize M (isFunsInF a b d) ρ ↔ ρ d = TransitiveModel.funsIn M (ρ a) (ρ b) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isFunsInF, realize_all]
  constructor
  · intro hall
    ext f
    rw [TransitiveModel.mem_funsIn haM hbM]
    constructor
    · intro hfd
      have h := hall f (hT hdM hfd)
      rw [realize_iff, realize_mem,
        realize_isFunc hT (by simpa using haM) (by simpa using hbM) (hT hdM hfd)] at h
      exact ⟨hT hdM hfd, h.mp hfd⟩
    · rintro ⟨hfM, hfF⟩
      have h := hall f hfM
      rw [realize_iff, realize_mem,
        realize_isFunc hT (by simpa using haM) (by simpa using hbM) hfM] at h
      exact h.mpr hfF
  · intro heq f hfM
    rw [realize_iff, realize_mem,
      realize_isFunc hT (by simpa using haM) (by simpa using hbM) hfM]
    simp only [envCons_zero, envCons_succ, heq, TransitiveModel.mem_funsIn haM hbM,
      and_iff_right hfM]

/-- `v_c = v_a ∩ v_b`. -/
def ZFFormula.isInterF (a b c : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (c + 1)).iff (.and (.mem 0 (a + 1)) (.mem 0 (b + 1))))

theorem realize_isInterF {a b c : ℕ} {ρ : ℕ → ZFSet.{u}}
    (haM : ρ a ∈ M) (hcM : ρ c ∈ M) :
    Realize M (isInterF a b c) ρ ↔ ρ c = ρ a ∩ ρ b := by
  have hT := TransitiveModel.trans (M := M)
  rw [isInterF, realize_all]
  constructor
  · intro hall
    ext z; rw [ZFSet.mem_inter]
    constructor
    · intro hzc
      have h := hall z (hT hcM hzc)
      rw [realize_iff, realize_and, realize_mem, realize_mem, realize_mem] at h
      exact h.mp hzc
    · rintro ⟨hza, hzb⟩
      have h := hall z (hT haM hza)
      rw [realize_iff, realize_and, realize_mem, realize_mem, realize_mem] at h
      exact h.mpr ⟨hza, hzb⟩
  · intro heq z _
    rw [realize_iff, realize_and, realize_mem, realize_mem, realize_mem]
    simp only [envCons_zero, envCons_succ, heq, ZFSet.mem_inter]

/-- `v_h = laverEvalFun M v_α lam v_r` given `v_P = P_α(lam)^M` and `v_V = V_α^M`. -/
def ZFFormula.isLaverEvalFunF (α P V r h : ℕ) : ZFFormula :=
  .and (isFunc P V h)
    (ball P (ball (V + 1) ((pairMemF 1 0 (h + 2)).iff
      (.ex (.and (isInterF 2 (α + 3) 0)
        (.or (.and (.mem 0 (α + 3)) (pairMemF 0 1 (r + 3)))
          (.and (.not (.mem 0 (α + 3))) (isEmpty 1))))))))

theorem realize_isLaverEvalFunF {lam : ZFSet.{u}} {iα iP iV ir ih : ℕ}
    {ρ : ℕ → ZFSet.{u}}
    (hαM : ρ iα ∈ M) (hWα : ZFSet.omega.{u} ∈ ρ iα) (hαOrd : ZFSet.IsOrdinal (ρ iα))
    (hlamM : lam ∈ M)
    (hPDef : ρ iP = pKappaLambdaIn M (ρ iα) lam) (hVDef : ρ iV = vStageIn M (ρ iα))
    (hrM : ρ ir ∈ M) (hrFunc : ZFSet.IsFunc (ρ iα) (vStageIn M (ρ iα)) (ρ ir))
    (hhM : ρ ih ∈ M) :
    Realize M (isLaverEvalFunF iα iP iV ir ih) ρ ↔ ρ ih = laverEvalFun M (ρ iα) lam (ρ ir) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ iP ∈ M := hPDef ▸ pKappaLambdaIn_mem hαM hlamM
  have hVM : ρ iV ∈ M := hVDef ▸ vStageIn_mem hαM
  have hEvalD := laverEvalFun_mem_funsIn hαM hWα hαOrd hlamM hrM hrFunc
  obtain ⟨_, hEvalF⟩ := (TransitiveModel.mem_funsIn (pKappaLambdaIn_mem hαM hlamM)
    (vStageIn_mem hαM)).mp hEvalD
  rw [isLaverEvalFunF, realize_and, realize_isFunc hT hPM hVM hhM,
    realize_ball_of_transitive hT hPM]
  have hBodyIff : ∀ z ∈ ρ iP, ∀ y ∈ ρ iV,
      Realize M (.ex (.and (isInterF 2 (iα + 3) 0)
        (.or (.and (.mem 0 (iα + 3)) (pairMemF 0 1 (ir + 3)))
          (.and (.not (.mem 0 (iα + 3))) (isEmpty 1))))) (envCons y (envCons z ρ)) ↔
      ZFSet.pair z y ∈ laverEvalFun M (ρ iα) lam (ρ ir) := fun z hzP y hyV => by
    have hzM := hT hPM hzP
    have hyM := hT hVM hyV
    rw [realize_ex]
    constructor
    · rintro ⟨i, hiM, hi⟩
      rw [realize_and, realize_isInterF (by simpa only [envCons_succ, envCons_zero] using hzM) hiM,
        realize_or, realize_and, realize_and, realize_mem, realize_not, realize_mem,
        realize_pairMemF (by simpa only [envCons_succ] using hrM),
        realize_isEmpty hT (by simpa only [envCons_succ, envCons_zero] using hyM)] at hi
      simp only [envCons_zero, envCons_succ] at hi
      obtain ⟨rfl, hor⟩ := hi
      unfold laverEvalFun
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hPDef ▸ hzP, hVDef ▸ hyV⟩,
        z, hPDef ▸ hzP, y, hVDef ▸ hyV, rfl, hor⟩
    · intro hmem
      unfold laverEvalFun at hmem
      obtain ⟨_, _, _, _, _, hp, hor⟩ := ZFSet.mem_sep.mp hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      refine ⟨z ∩ ρ iα, TransitiveModel.inter_mem hzM hαM, ?_⟩
      rw [realize_and, realize_isInterF (by simpa using hzM) (TransitiveModel.inter_mem hzM hαM),
        realize_or, realize_and, realize_and, realize_mem, realize_not, realize_mem,
        realize_pairMemF (by simpa only [envCons_succ] using hrM),
        realize_isEmpty hT (by simpa only [envCons_succ, envCons_zero] using hyM)]
      simp only [envCons_zero, envCons_succ]
      exact ⟨trivial, hor⟩
  constructor
  · rintro ⟨hhF, hiff⟩
    ext p
    constructor
    · intro hph
      obtain ⟨z, hzP, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (hhF.1 hph)
      have h1 := hiff z hzP
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hVM)] at h1
      have h2 := h1 y hyV
      rw [realize_iff, realize_pairMemF (by simpa only [envCons_succ] using hhM)] at h2
      simp only [envCons_zero, envCons_succ] at h2
      exact (hBodyIff z hzP y hyV).mp (h2.mp hph)
    · intro hpE
      obtain ⟨z, hzP, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (hEvalF.1 hpE)
      have h1 := hiff z (hPDef.symm ▸ hzP)
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hVM)] at h1
      have h2 := h1 y (by simpa only [envCons_succ, hVDef] using hyV)
      rw [realize_iff, realize_pairMemF (by simpa only [envCons_succ] using hhM)] at h2
      simp only [envCons_zero, envCons_succ] at h2
      exact h2.mpr ((hBodyIff z (hPDef.symm ▸ hzP) y (hVDef.symm ▸ hyV)).mpr hpE)
  · intro heq
    refine ⟨by rw [heq, hPDef, hVDef]; exact hEvalF, fun z hzP => ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hVM)]
    intro y hyV
    rw [realize_iff, realize_pairMemF (by simpa only [envCons_succ] using hhM)]
    simp only [envCons_zero, envCons_succ, heq]
    exact (hBodyIff z hzP y hyV).symm

/-- `ZFSet.sep (fun z => apply v_h z ∈ apply v_g z) v_P ∈ v_U`. -/
def ZFFormula.ultMemInUF (P U h g : ℕ) : ZFFormula :=
  bex U (ball (P + 1) ((ZFFormula.mem 0 1).iff
    (.ex (.and (pairMemF 1 0 (h + 3)) (.ex (.and (pairMemF 2 0 (g + 4)) (.mem 1 0)))))))

theorem realize_ultMemInUF {iP iU ih ig : ℕ} {V : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hUM : ρ iU ∈ M)
    (hUSub : ∀ A ∈ ρ iU, A ⊆ ρ iP)
    (hhM : ρ ih ∈ M) (hhFunc : ZFSet.IsFunc (ρ iP) V (ρ ih))
    (hgM : ρ ig ∈ M) (hgFunc : ZFSet.IsFunc (ρ iP) V (ρ ig)) :
    Realize M (ultMemInUF iP iU ih ig) ρ ↔
      ZFSet.sep (fun z => apply (ρ ih) z ∈ apply (ρ ig) z) (ρ iP) ∈ ρ iU := by
  have hT := TransitiveModel.trans (M := M)
  rw [ultMemInUF, realize_bex_of_transitive hT hUM]
  constructor
  · rintro ⟨A, hAU, hA⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hA
    have hAEq : A = ZFSet.sep (fun z => apply (ρ ih) z ∈ apply (ρ ig) z) (ρ iP) := by
      ext z; rw [ZFSet.mem_sep]
      constructor
      · intro hzA
        have hzP := hUSub A hAU hzA
        have h1 := hA z hzP
        rw [realize_iff, realize_mem, realize_ex] at h1
        obtain ⟨a, _, ha⟩ := h1.mp hzA
        rw [realize_and, realize_pairMemF (by simpa using hhM), realize_ex] at ha
        obtain ⟨hza, b, _, hb⟩ := ha
        rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem] at hb
        simp only [envCons_zero, envCons_succ] at hza hb
        rw [apply_eq_of_mem (isFunction_of_isFunc hhFunc) hza,
          apply_eq_of_mem (isFunction_of_isFunc hgFunc) hb.1]
        exact ⟨hzP, hb.2⟩
      · rintro ⟨hzP, hmem⟩
        have h1 := hA z hzP
        rw [realize_iff, realize_mem, realize_ex] at h1
        refine h1.mpr ⟨apply (ρ ih) z, apply_mem hhM (hT hPM hzP), ?_⟩
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hhM), realize_ex]
        refine ⟨pair_apply_mem (isFunction_of_isFunc hhFunc)
          ((dom_eq_of_isFunc hhFunc).symm ▸ hzP),
          apply (ρ ig) z, apply_mem hgM (hT hPM hzP), ?_⟩
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_mem]
        exact ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
          ((dom_eq_of_isFunc hgFunc).symm ▸ hzP), hmem⟩
    exact hAEq ▸ hAU
  · intro hSepU
    refine ⟨ZFSet.sep (fun z => apply (ρ ih) z ∈ apply (ρ ig) z) (ρ iP), hSepU, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro z hzP
    rw [realize_iff, realize_mem, realize_ex]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, hmem⟩
      refine ⟨apply (ρ ih) z, apply_mem hhM (hT hPM hzP), ?_⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hhM), realize_ex]
      refine ⟨pair_apply_mem (isFunction_of_isFunc hhFunc)
        ((dom_eq_of_isFunc hhFunc).symm ▸ hzP),
        apply (ρ ig) z, apply_mem hgM (hT hPM hzP), ?_⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_mem]
      exact ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((dom_eq_of_isFunc hgFunc).symm ▸ hzP), hmem⟩
    · rintro ⟨a, _, ha⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hhM), realize_ex] at ha
      obtain ⟨hza, b, _, hb⟩ := ha
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_mem] at hb
      simp only [envCons_zero, envCons_succ] at hza hb
      rw [apply_eq_of_mem (isFunction_of_isFunc hhFunc) hza,
        apply_eq_of_mem (isFunction_of_isFunc hgFunc) hb.1]
      exact ⟨hzP, hb.2⟩

/-- `IsUltCollapseApprox v_P v_U v_D v_pi`. -/
def ZFFormula.isUltCollapseApproxF (P U D pi : ℕ) : ZFFormula :=
  .and (isFunctionF pi)
    (.and (isDomF pi D)
      (ball D (all ((ZFFormula.ex (.and (pairMemF 2 0 (pi + 3)) (.mem 1 0))).iff
        (bex (D + 2) (.and (ultMemInUF (P + 3) (U + 3) 0 2) (pairMemF 0 1 (pi + 3))))))))

theorem realize_isUltCollapseApproxF {iP iU iD ipi : ℕ} {V : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hUM : ρ iU ∈ M) (hUSub : ∀ A ∈ ρ iU, A ⊆ ρ iP)
    (hVM : V ∈ M) (hDDef : ρ iD = TransitiveModel.funsIn M (ρ iP) V)
    (hpiM : ρ ipi ∈ M) :
    Realize M (isUltCollapseApproxF iP iU iD ipi) ρ ↔
      IsUltCollapseApprox (ρ iP) (ρ iU) (ρ iD) (ρ ipi) := by
  have hT := TransitiveModel.trans (M := M)
  have hDM : ρ iD ∈ M := hDDef ▸ TransitiveModel.funsIn_mem hPM hVM
  rw [isUltCollapseApproxF, IsUltCollapseApprox, realize_and, realize_and,
    realize_isFunctionF hpiM, realize_isDomF hpiM hDM,
    realize_ball_of_transitive hT hDM]
  refine and_congr_right fun hFn => (and_congr eq_comm Iff.rfl).trans ?_
  refine and_congr_right fun hDom => forall_congr' fun g => imp_congr_right fun hgD => ?_
  have hgF : ZFSet.IsFunc (ρ iP) V g := ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hgD)).2
  have hgM : g ∈ M := hT hDM hgD
  rw [realize_all]
  constructor
  · intro hall w
    constructor
    · intro hwApp
      have hwM : w ∈ M := hT (apply_mem hpiM hgM) hwApp
      have h1 := hall w hwM
      rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hDM)] at h1
      have hLHS : ∃ y ∈ M, Realize M (.and (pairMemF 2 0 (ipi + 3)) (.mem 1 0))
          (envCons y (envCons w (envCons g ρ))) := by
        refine ⟨apply (ρ ipi) g, apply_mem hpiM hgM, ?_⟩
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hpiM), realize_mem]
        exact ⟨pair_apply_mem hFn (hDom.symm ▸ hgD), hwApp⟩
      obtain ⟨h, hhD, hh⟩ := h1.mp hLHS
      have hhM : h ∈ M := hT hDM hhD
      have hhF : ZFSet.IsFunc (ρ iP) V h :=
        ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hhD)).2
      rw [realize_and, realize_ultMemInUF (by simpa using hPM) (by simpa using hUM)
        (by simpa using hUSub) hhM hhF hgM hgF, realize_pairMemF (by simpa using hpiM)] at hh
      exact ⟨h, hhD, hh.1, (apply_eq_of_mem hFn hh.2).symm⟩
    · rintro ⟨h, hhD, hUmem, hwEq⟩
      have hhM : h ∈ M := hT hDM hhD
      have hhF : ZFSet.IsFunc (ρ iP) V h :=
        ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hhD)).2
      have hwM : w ∈ M := hwEq ▸ apply_mem hpiM hhM
      have h1 := hall w hwM
      rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hDM)] at h1
      have hRHS : ∃ h ∈ ρ iD, Realize M (.and (ultMemInUF (iP + 3) (iU + 3) 0 2)
          (pairMemF 0 1 (ipi + 3))) (envCons h (envCons w (envCons g ρ))) := by
        refine ⟨h, hhD, ?_⟩
        rw [realize_and, realize_ultMemInUF (by simpa using hPM) (by simpa using hUM)
          (by simpa using hUSub) hhM hhF hgM hgF, realize_pairMemF (by simpa using hpiM)]
        exact ⟨hUmem, hwEq ▸ pair_apply_mem hFn (hDom.symm ▸ hhD)⟩
      obtain ⟨y, _, hy⟩ := h1.mpr hRHS
      rw [realize_and, realize_pairMemF (by simpa using hpiM), realize_mem] at hy
      exact (apply_eq_of_mem hFn hy.1) ▸ hy.2
  · intro hall w hwM
    rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hDM)]
    constructor
    · rintro ⟨y, _, hy⟩
      rw [realize_and, realize_pairMemF (by simpa using hpiM), realize_mem] at hy
      have hwApp : w ∈ apply (ρ ipi) g := (apply_eq_of_mem hFn hy.1) ▸ hy.2
      obtain ⟨h, hhD, hUmem, hwEq⟩ := (hall w).mp hwApp
      have hhM : h ∈ M := hT hDM hhD
      have hhF : ZFSet.IsFunc (ρ iP) V h :=
        ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hhD)).2
      refine ⟨h, hhD, ?_⟩
      rw [realize_and, realize_ultMemInUF (by simpa using hPM) (by simpa using hUM)
        (by simpa using hUSub) hhM hhF hgM hgF, realize_pairMemF (by simpa using hpiM)]
      exact ⟨hUmem, hwEq ▸ pair_apply_mem hFn (hDom.symm ▸ hhD)⟩
    · rintro ⟨h, hhD, hh⟩
      have hhM : h ∈ M := hT hDM hhD
      have hhF : ZFSet.IsFunc (ρ iP) V h :=
        ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hhD)).2
      rw [realize_and, realize_ultMemInUF (by simpa using hPM) (by simpa using hUM)
        (by simpa using hUSub) hhM hhF hgM hgF, realize_pairMemF (by simpa using hpiM)] at hh
      have hwApp : w ∈ apply (ρ ipi) g :=
        (hall w).mpr ⟨h, hhD, hh.1, (apply_eq_of_mem hFn hh.2).symm⟩
      refine ⟨apply (ρ ipi) g, apply_mem hpiM hgM, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hpiM), realize_mem]
      exact ⟨pair_apply_mem hFn (hDom.symm ▸ hgD), hwApp⟩

/-- `UltApplyAtKappaEq M v_α v_lam v_U v_r v_x`. -/
def ZFFormula.isUltApplyAtKappaEqF (α lam U r x : ℕ) : ZFFormula :=
  .ex (.and (isPKappaLambdaF (α + 1) (lam + 1) 0)
    (.ex (.and (isVStageF (α + 2) 0)
      (.ex (.and (isFunsInF 2 1 0)
        (bex 0 (.and (isLaverEvalFunF (α + 4) 3 2 (r + 4) 0)
          (.ex (.and (isUltCollapseApproxF 4 (U + 5) 2 0) (pairMemF 1 (x + 5) 0))))))))))

theorem realize_isUltApplyAtKappaEqF {iα ilam iU ir ix : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hαM : ρ iα ∈ M) (hWα : ZFSet.omega.{u} ∈ ρ iα) (hαOrd : ZFSet.IsOrdinal (ρ iα))
    (hlamM : ρ ilam ∈ M) (hUM : ρ iU ∈ M)
    (hUSub : ∀ A ∈ ρ iU, A ⊆ pKappaLambdaIn M (ρ iα) (ρ ilam))
    (hrM : ρ ir ∈ M) (hrFunc : ZFSet.IsFunc (ρ iα) (vStageIn M (ρ iα)) (ρ ir)) :
    Realize M (isUltApplyAtKappaEqF iα ilam iU ir ix) ρ ↔
      UltApplyAtKappaEq M (ρ iα) (ρ ilam) (ρ iU) (ρ ir) (ρ ix) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM := pKappaLambdaIn_mem (M := M) hαM hlamM
  have hVM := vStageIn_mem (M := M) hαM
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  rw [isUltApplyAtKappaEqF, UltApplyAtKappaEq]
  constructor
  · rintro ⟨P, hPM', hP, V, hVM', hV, D, hDM', hD, hRest⟩
    rw [realize_isPKappaLambdaF (by simpa using hαM) (by simpa using hlamM) hPM'] at hP
    rw [realize_isVStageF (by simpa using hαM) (by simpa using hαOrd) hVM'] at hV
    rw [realize_isFunsInF (by simpa using hPM') (by simpa using hVM') hDM'] at hD
    simp only [envCons_zero, envCons_succ] at hP hV hD
    rw [realize_bex_of_transitive hT hDM'] at hRest
    obtain ⟨h, hhD, hEval, π, hπM, hApprox, hPair⟩ := hRest
    rw [realize_isLaverEvalFunF (by simpa using hαM) (by simpa using hWα) (by simpa using hαOrd)
      hlamM (by simpa using hP) (by simpa using hV) (by simpa using hrM) (by simpa using hrFunc)
      (hT hDM' hhD)] at hEval
    rw [realize_isUltCollapseApproxF (by simpa using hPM') (by simpa using hUM)
      (by simpa [hP] using hUSub) hVM' (by simpa using hD) hπM] at hApprox
    rw [realize_pairMemF hπM] at hPair
    simp only [envCons_zero, envCons_succ] at hEval hApprox hPair
    rw [hD, hP, hV] at hApprox
    rw [hEval] at hPair
    exact ⟨π, hπM, hApprox, hPair⟩
  · rintro ⟨π, hπM, hπ, hPair⟩
    have hEvalD := laverEvalFun_mem_funsIn hαM hWα hαOrd hlamM hrM hrFunc
    refine ⟨pKappaLambdaIn M (ρ iα) (ρ ilam), hPM,
      (realize_isPKappaLambdaF (by simpa using hαM) (by simpa using hlamM) hPM).mpr rfl,
      vStageIn M (ρ iα), hVM,
      (realize_isVStageF (by simpa using hαM) (by simpa using hαOrd) hVM).mpr rfl,
      TransitiveModel.funsIn M (pKappaLambdaIn M (ρ iα) (ρ ilam)) (vStageIn M (ρ iα)), hDM,
      (realize_isFunsInF (by simpa using hPM) (by simpa using hVM) hDM).mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT hDM]
    refine ⟨laverEvalFun M (ρ iα) (ρ ilam) (ρ ir), hEvalD,
      (realize_isLaverEvalFunF (by simpa using hαM) (by simpa using hWα) (by simpa using hαOrd)
        hlamM rfl rfl (by simpa using hrM) (by simpa using hrFunc)
        (hT hDM hEvalD)).mpr rfl,
      π, hπM, ?_, ?_⟩
    · rw [realize_isUltCollapseApproxF (by simpa using hPM) (by simpa using hUM)
        (by simpa only [envCons_succ, envCons_zero] using hUSub) hVM rfl hπM]
      exact hπ
    · rw [realize_pairMemF hπM]; exact hPair

/-- `IsLaverCounterexampleIn M v_α v_r v_lam v_x`. -/
def ZFFormula.isLaverCounterexampleF (α r lam x : ℕ) : ZFFormula :=
  .and (.ex (.and (isTcSingletonF (x + 1) 0) (hasInjectionF 0 (lam + 1))))
    (.not (.ex (.and (isPKappaLambdaF (α + 1) (lam + 1) 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isNormalFineKappaCompleteUltrafilterF (α + 3) (lam + 3) 2 1 0)
          (isUltApplyAtKappaEqF (α + 3) (lam + 3) 0 (r + 3) (x + 3)))))))))

theorem realize_isLaverCounterexampleF {iα ir ilam ix : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hαM : ρ iα ∈ M) (hWα : ZFSet.omega.{u} ∈ ρ iα) (hαOrd : ZFSet.IsOrdinal (ρ iα))
    (hrM : ρ ir ∈ M) (hrFunc : ZFSet.IsFunc (ρ iα) (vStageIn M (ρ iα)) (ρ ir))
    (hlamM : ρ ilam ∈ M) (hxM : ρ ix ∈ M) :
    Realize M (isLaverCounterexampleF iα ir ilam ix) ρ ↔
      IsLaverCounterexampleIn M (ρ iα) (ρ ir) (ρ ilam) (ρ ix) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM := pKappaLambdaIn_mem (M := M) hαM hlamM
  have hQM := TransitiveModel.powersetIn_mem hPM
  rw [isLaverCounterexampleF, IsLaverCounterexampleIn, realize_and, realize_ex, realize_not]
  refine and_congr ?_ (not_congr ?_)
  · constructor
    · rintro ⟨t, htM, ht, hInj⟩
      rw [realize_isTcSingletonF (by simpa only [envCons_succ] using hxM) htM] at ht
      rw [realize_hasInjectionF hT htM (by simpa only [envCons_succ] using hlamM)] at hInj
      exact ht ▸ hInj
    · intro hInj
      have hTcM := tc_mem (TransitiveModel.singleton_mem hxM)
      exact ⟨tc ({ρ ix} : ZFSet.{u}), hTcM,
        (realize_isTcSingletonF (by simpa only [envCons_succ] using hxM) hTcM).mpr rfl,
        (realize_hasInjectionF hT hTcM (by simpa only [envCons_succ] using hlamM)).mpr hInj⟩
  · constructor
    · rintro ⟨P, hPM', hP, Q, hQM', hQ, U, hUM, hU, hApp⟩
      rw [realize_isPKappaLambdaF (by simpa using hαM) (by simpa using hlamM) hPM'] at hP
      rw [realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hPM') hQM'] at hQ
      simp only [envCons_zero, envCons_succ] at hP hQ
      rw [realize_isNormalFineKappaCompleteUltrafilterF (by simpa using hαM) (by simpa using hlamM)
        hUM (by simpa using hP) (by simpa [hP] using hQ)] at hU
      have hUSub : ∀ A ∈ U, A ⊆ pKappaLambdaIn M (ρ iα) (ρ ilam) := fun A hA =>
        ((TransitiveModel.mem_powersetIn hPM).mp (hU.subset_powerset hA)).2
      rw [realize_isUltApplyAtKappaEqF (by simpa using hαM) (by simpa using hWα)
        (by simpa using hαOrd) (by simpa using hlamM) hUM (by simpa using hUSub)
        (by simpa using hrM) (by simpa using hrFunc)] at hApp
      exact ⟨U, hU, hApp⟩
    · rintro ⟨U, hU, hApp⟩
      have hUSub : ∀ A ∈ U, A ⊆ pKappaLambdaIn M (ρ iα) (ρ ilam) := fun A hA =>
        ((TransitiveModel.mem_powersetIn hPM).mp (hU.subset_powerset hA)).2
      refine ⟨pKappaLambdaIn M (ρ iα) (ρ ilam), hPM,
        (realize_isPKappaLambdaF (by simpa using hαM) (by simpa using hlamM) hPM).mpr rfl,
        TransitiveModel.powersetIn M (pKappaLambdaIn M (ρ iα) (ρ ilam)), hQM,
        (realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hPM) hQM).mpr rfl,
        U, hU.mem,
        (realize_isNormalFineKappaCompleteUltrafilterF (by simpa using hαM) (by simpa using hlamM)
          hU.mem rfl rfl).mpr hU,
        (realize_isUltApplyAtKappaEqF (by simpa using hαM) (by simpa using hWα)
          (by simpa using hαOrd) (by simpa using hlamM) hU.mem (by simpa using hUSub)
          (by simpa using hrM) (by simpa using hrFunc)).mpr hApp⟩

/-- `IsCardinalIn M v_α`. -/
def ZFFormula.isCardinalF (α : ℕ) : ZFFormula :=
  .and (isOrdinal α) (ball α (.not (hasInjectionF (α + 1) 0)))

theorem realize_isCardinalF {iα : ℕ} {ρ : ℕ → ZFSet.{u}} (hαM : ρ iα ∈ M) :
    Realize M (isCardinalF iα) ρ ↔ IsCardinalIn M (ρ iα) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isCardinalF, IsCardinalIn, realize_and, realize_isOrdinal hT hαM,
    realize_ball_of_transitive hT hαM]
  refine and_congr Iff.rfl (forall_congr' fun β => imp_congr_right fun hβ => ?_)
  rw [realize_not, realize_hasInjectionF hT (by simpa only [envCons_succ] using hαM) (hT hαM hβ)]
  simp only [envCons_zero, envCons_succ]

/-- `v_r = restrict v_f v_α`. -/
def ZFFormula.isRestrictF (f α r : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (r + 1)).iff (.and (.mem 0 (f + 1)) (bex (α + 1) (.ex (isPair 1 0 2)))))

theorem realize_isRestrictF {if_ iα ir : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hαM : ρ iα ∈ M) (hrM : ρ ir ∈ M) :
    Realize M (isRestrictF if_ iα ir) ρ ↔ ρ ir = restrict (ρ if_) (ρ iα) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isRestrictF, realize_all]
  have hChar : ∀ p ∈ M, Realize M (.and (.mem 0 (if_ + 1))
      (bex (iα + 1) (.ex (isPair 1 0 2)))) (envCons p ρ) ↔ p ∈ restrict (ρ if_) (ρ iα) := by
    intro p hpM
    rw [realize_and, realize_mem, realize_bex_of_transitive hT (by simpa using hαM), mem_restrict]
    refine and_congr Iff.rfl (exists_congr fun a => and_congr_right fun _ => ?_)
    rw [realize_ex]
    constructor
    · rintro ⟨b, _, hb⟩; rw [realize_isPair hT (by simpa using hpM)] at hb; exact ⟨b, hb⟩
    · rintro ⟨b, rfl⟩
      have hbM : b ∈ M := hT (hT hpM (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact ⟨b, hbM, (realize_isPair hT (by simpa using hpM)).mpr rfl⟩
  constructor
  · intro hall
    ext p
    constructor
    · intro hpr
      have h := hall p (hT hrM hpr)
      rw [realize_iff, realize_mem] at h
      exact (hChar p (hT hrM hpr)).mp (h.mp hpr)
    · intro hpR
      have hpM : p ∈ M := hT hfM (mem_restrict.mp hpR).1
      have h := hall p hpM
      rw [realize_iff, realize_mem] at h
      exact h.mpr ((hChar p hpM).mpr hpR)
  · intro heq p hpM
    rw [realize_iff, realize_mem]
    simp only [envCons_zero, envCons_succ, heq]
    exact (hChar p hpM).symm

/-- First-order specification of Laver's candidate function `v_f` on `v_κ`. -/
def ZFFormula.isLaverSpecF (f κ : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isVStageF (κ + 2) 0)
      (.and (isFunc (κ + 2) 0 (f + 2))
        (ball (κ + 2)
          ((ZFFormula.and (.mem 2 0) (isCardinalF 0)).imp
            (all ((isVStageF 1 0).imp
              (all ((isRestrictF (f + 5) 2 0).imp
                ((isFunc 2 1 0).imp
                  ((bex (κ + 5) (.and (isOrdinal 0)
                    (.and (subset 3 0)
                      (bex 4 (isLaverCounterexampleF 4 2 1 0))))).imp
                    (bex (κ + 5) (.and (isOrdinal 0)
                      (.and (subset 3 0)
                        (.and (ball 0 ((subset 4 0).imp
                          (.not (bex 5 (isLaverCounterexampleF 5 3 1 0)))))
                          (bex 4 (.and (pairMemF 4 0 (f + 7))
                            (isLaverCounterexampleF 4 2 1 0)))))))))))))))))))

theorem realize_isLaverSpecF {f κ : ZFSet.{u}}
    (hfM : f ∈ M) (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) :
    Realize M (isLaverSpecF 0 1) (fun | 0 => f | _ => κ) ↔
      ZFSet.IsFunc κ (vStageIn M κ) f ∧
      ∀ α ∈ κ, ZFSet.omega.{u} ∈ α → IsCardinalIn M α →
        ZFSet.IsFunc α (vStageIn M α) (restrict f α) →
        (∃ lam ∈ κ, ZFSet.IsOrdinal lam ∧ α ⊆ lam ∧
          ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α (restrict f α) lam x) →
        ∃ lam₁ ∈ κ, ZFSet.IsOrdinal lam₁ ∧ α ⊆ lam₁ ∧
          (∀ lam' ∈ lam₁, α ⊆ lam' →
            ¬ ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α (restrict f α) lam' x) ∧
          ∃ y ∈ vStageIn M κ, ZFSet.pair α y ∈ f ∧
            IsLaverCounterexampleIn M α (restrict f α) lam₁ y := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hVkM : vStageIn M κ ∈ M := vStageIn_mem hκM
  let ρ : ℕ → ZFSet.{u} := fun | 0 => f | _ => κ
  have hCeBex : ∀ (α Vα r lam : ZFSet.{u}), α ∈ M → ZFSet.omega.{u} ∈ α → ZFSet.IsOrdinal α →
      r ∈ M → ZFSet.IsFunc α (vStageIn M α) r → lam ∈ M →
      (Realize M (bex 4 (isLaverCounterexampleF 4 2 1 0))
        (envCons lam (envCons r (envCons Vα (envCons α (envCons (vStageIn M κ)
          (envCons ZFSet.omega.{u} ρ)))))) ↔
       ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam x) := by
    intro α Vα r lam hαM hWα hαOrd hrM hrFunc hlamM
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hVkM)]
    refine exists_congr fun x => and_congr_right fun hxVk => ?_
    exact realize_isLaverCounterexampleF (by simpa using hαM) (by simpa using hWα)
      (by simpa using hαOrd) (by simpa using hrM) (by simpa using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlamM) (hT hVkM hxVk)
  have hCeBex7 : ∀ (α Vα r lam₁ lam' : ZFSet.{u}), α ∈ M → ZFSet.omega.{u} ∈ α →
      ZFSet.IsOrdinal α → r ∈ M → ZFSet.IsFunc α (vStageIn M α) r → lam' ∈ M →
      (Realize M (bex 5 (isLaverCounterexampleF 5 3 1 0))
        (envCons lam' (envCons lam₁ (envCons r (envCons Vα (envCons α
          (envCons (vStageIn M κ) (envCons ZFSet.omega.{u} ρ))))))) ↔
       ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam' x) := by
    intro α Vα r lam₁ lam' hαM hWα hαOrd hrM hrFunc hlam'M
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hVkM)]
    refine exists_congr fun x => and_congr_right fun hxVk => ?_
    exact realize_isLaverCounterexampleF (by simpa using hαM) (by simpa using hWα)
      (by simpa using hαOrd) (by simpa using hrM) (by simpa using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlam'M) (hT hVkM hxVk)
  change Realize M (isLaverSpecF 0 1) ρ ↔ _
  rw [isLaverSpecF, realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, Vk, hVkM', hVk, hfFunc, hall⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_isVStageF (by simpa [ρ] using hκM) (by simpa [ρ] using hκOrd) hVkM'] at hVk
    simp only [envCons_zero, envCons_succ, ρ] at hVk; subst hVk
    rw [realize_isFunc hT (by simpa [ρ] using hκM) hVkM (by simpa [ρ] using hfM)] at hfFunc
    rw [realize_ball_of_transitive hT (by simpa [ρ] using hκM)] at hall
    refine ⟨hfFunc, fun α hακ hWα hαCard hrFunc hEx => ?_⟩
    have hαM := hT hκM hακ
    have h1 := hall α hακ
    rw [realize_imp, realize_and, realize_mem, realize_isCardinalF hαM, realize_all] at h1
    have h2 := h1 ⟨hWα, hαCard⟩ (vStageIn M α) (vStageIn_mem hαM)
    rw [realize_imp, realize_isVStageF (by simpa using hαM) (by simpa using hαCard.1)
      (vStageIn_mem hαM), realize_all] at h2
    have hrM : restrict f α ∈ M := restrict_mem hfM hαM
    have h3 := h2 rfl (restrict f α) hrM
    rw [realize_imp, realize_isRestrictF (by simpa [ρ] using hfM) (by simpa using hαM) hrM,
      realize_imp, realize_isFunc hT (by simpa using hαM) (by simpa using vStageIn_mem hαM) hrM,
      realize_imp, realize_bex_of_transitive hT (by simpa [ρ] using hκM),
      realize_bex_of_transitive hT (by simpa only [Nat.reduceAdd, envCons_succ, ρ] using hκM)] at h3
    have hExF : ∃ lam ∈ κ, Realize M (.and (isOrdinal 0) (.and (subset 3 0)
        (bex 4 (isLaverCounterexampleF 4 2 1 0))))
        (envCons lam (envCons (restrict f α) (envCons (vStageIn M α)
          (envCons α (envCons (vStageIn M κ) (envCons ZFSet.omega.{u} ρ)))))) := by
      obtain ⟨lam, hlamκ, hlamOrd, hαlam, hce⟩ := hEx
      refine ⟨lam, hlamκ, ?_⟩
      rw [realize_and, realize_and, realize_isOrdinal hT (hT hκM hlamκ),
        realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hαM),
        hCeBex α (vStageIn M α) (restrict f α) lam hαM hWα hαCard.1 hrM hrFunc (hT hκM hlamκ)]
      exact ⟨hlamOrd, hαlam, hce⟩
    obtain ⟨lam₁, hlam₁κ, hlam₁⟩ := h3 rfl hrFunc hExF
    have hlam₁M := hT hκM hlam₁κ
    rw [realize_and, realize_and, realize_and, realize_isOrdinal hT hlam₁M,
      realize_subset hT (by simpa using hαM), realize_ball_of_transitive hT hlam₁M,
      realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hVkM)] at hlam₁
    obtain ⟨hlam₁Ord, hαlam₁, hMin, y, hyVk, hy⟩ := hlam₁
    rw [realize_and, realize_pairMemF (by simpa only [zero_add, envCons_succ, ρ] using hfM),
      realize_isLaverCounterexampleF (by simpa using hαM) (by simpa using hWα)
        (by simpa using hαCard.1) (by simpa using hrM) (by simpa using hrFunc)
        (by simpa only [envCons_succ, envCons_zero] using hlam₁M) (hT hVkM hyVk)] at hy
    refine ⟨lam₁, hlam₁κ, hlam₁Ord, hαlam₁, fun lam' hlam' hαlam' => ?_, y, hyVk, hy⟩
    have hm := hMin lam' hlam'
    rw [realize_imp, realize_subset hT (by simpa using hαM), realize_not,
      hCeBex7 α (vStageIn M α) (restrict f α) lam₁ lam' hαM hWα hαCard.1 hrM hrFunc
        (hT hlam₁M hlam')] at hm
    exact hm hαlam'
  · rintro ⟨hfFunc, hall⟩
    refine ⟨ZFSet.omega.{u}, hW, (realize_isOmega_iff hT hW).mpr rfl,
      vStageIn M κ, hVkM, (realize_isVStageF (by simpa [ρ] using hκM)
        (by simpa only [Nat.reduceAdd, envCons_succ, ρ] using hκOrd) hVkM).mpr rfl,
      (realize_isFunc hT (by simpa [ρ] using hκM) hVkM (by simpa [ρ] using hfM)).mpr hfFunc, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [Nat.reduceAdd, envCons_succ, ρ] using hκM)]
    intro α hακ
    have hαM := hT hκM hακ
    rw [realize_imp, realize_and, realize_mem, realize_isCardinalF hαM, realize_all]
    rintro ⟨hWα, hαCard⟩ Vα hVαM
    rw [realize_imp, realize_isVStageF (by simpa using hαM) (by simpa using hαCard.1) hVαM,
      realize_all]
    intro hVαEq r hrM
    simp only [envCons_zero, envCons_succ] at hVαEq; subst hVαEq
    rw [realize_imp, realize_isRestrictF (by simpa [ρ] using hfM) (by simpa using hαM) hrM,
      realize_imp, realize_isFunc hT (by simpa using hαM) (by simpa using vStageIn_mem hαM) hrM,
      realize_imp, realize_bex_of_transitive hT (by simpa [ρ] using hκM),
      realize_bex_of_transitive hT (by simpa only [Nat.reduceAdd, envCons_succ, ρ] using hκM)]
    intro hrEq hrFunc hExF
    simp only [envCons_zero, envCons_succ, ρ] at hrEq; subst hrEq
    have hEx : ∃ lam ∈ κ, ZFSet.IsOrdinal lam ∧ α ⊆ lam ∧
        ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α (restrict f α) lam x := by
      obtain ⟨lam, hlamκ, hlam⟩ := hExF
      rw [realize_and, realize_and, realize_isOrdinal hT (hT hκM hlamκ),
        realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hαM),
        hCeBex α (vStageIn M α) (restrict f α) lam hαM hWα hαCard.1 hrM hrFunc
          (hT hκM hlamκ)] at hlam
      exact ⟨lam, hlamκ, hlam⟩
    obtain ⟨lam₁, hlam₁κ, hlam₁Ord, hαlam₁, hMin, y, hyVk, hyp, hyCe⟩ :=
      hall α hακ hWα hαCard hrFunc hEx
    have hlam₁M := hT hκM hlam₁κ
    refine ⟨lam₁, hlam₁κ, ?_⟩
    rw [realize_and, realize_and, realize_and, realize_isOrdinal hT hlam₁M,
      realize_subset hT (by simpa using hαM), realize_ball_of_transitive hT hlam₁M,
      realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hVkM)]
    refine ⟨hlam₁Ord, hαlam₁, fun lam' hlam' => ?_, y, hyVk, ?_⟩
    · rw [realize_imp, realize_subset hT (by simpa using hαM), realize_not,
        hCeBex7 α (vStageIn M α) (restrict f α) lam₁ lam' hαM hWα hαCard.1 hrM hrFunc
          (hT hlam₁M hlam')]
      exact hMin lam' hlam'
    · rw [realize_and, realize_pairMemF (by simpa only [zero_add, envCons_succ, ρ] using hfM),
        realize_isLaverCounterexampleF (by simpa using hαM) (by simpa using hWα)
          (by simpa using hαCard.1) (by simpa using hrM) (by simpa using hrFunc)
          (by simpa only [envCons_succ, envCons_zero] using hlam₁M) (hT hVkM hyVk)]
      exact ⟨hyp, hyCe⟩

/-! ### Laver's Recursion and Proof of `exists_laverFunction_of_supercompact` -/

private def IsActiveLaverStage (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ α r : ZFSet.{u}) : Prop :=
  α ∈ κ ∧ ZFSet.omega.{u} ∈ α ∧ IsCardinalIn M α ∧ ZFSet.IsFunc α (vStageIn M α) r ∧
  ∃ lam ∈ κ, ZFSet.IsOrdinal lam ∧ α ⊆ lam ∧
    ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam x

private def IsLaverChoice (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ γ e α r y : ZFSet.{u}) : Prop :=
  (IsActiveLaverStage M κ α r ∧
    ∃ lam₁ ∈ κ, ZFSet.IsOrdinal lam₁ ∧ α ⊆ lam₁ ∧
      (∀ lam' ∈ lam₁, α ⊆ lam' →
        ¬ ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam' x) ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧ IsLaverCounterexampleIn M α r lam₁ y ∧
        ∀ η ∈ ξ, ∀ y' ∈ vStageIn M κ, ZFSet.pair η y' ∈ e →
          ¬ IsLaverCounterexampleIn M α r lam₁ y') ∨
  (¬ IsActiveLaverStage M κ α r ∧ y = ∅)

private theorem exists_unique_isLaverChoice {κ γ e α r : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hγOrd : ZFSet.IsOrdinal γ)
    (heFunc : ZFSet.IsFunc γ (vStageIn M κ) e)
    (heSurj : ∀ x ∈ vStageIn M κ, ∃ ξ ∈ γ, ZFSet.pair ξ x ∈ e) :
    ∃! y, y ∈ vStageIn M κ ∧ IsLaverChoice M κ γ e α r y := by
  classical
  have h0V : (∅ : ZFSet.{u}) ∈ vStageIn M κ := (mem_vStageIn_iff hκM hκOrd).mpr
    ⟨TransitiveModel.empty_mem M,
      ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem (hκOrd.isTransitive.mem_trans ZFSet.omega_zero hWκ)⟩
  by_cases hAct : IsActiveLaverStage M κ α r
  · have ⟨hακ, hWα, hαCard, hrFunc, lam₀, hlam₀κ, hlam₀Ord, hαlam₀, x₀, hx₀Vk, hx₀Ce⟩ := hAct
    let S₁ : Set Ordinal.{u} := { rk | ∃ lam ∈ κ, rk = lam.rank ∧ ZFSet.IsOrdinal lam ∧
      α ⊆ lam ∧ ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam x }
    obtain ⟨lam₁, hlam₁κ, hlam₁r, hlam₁Ord, hαlam₁, x₁, hx₁Vk, hx₁Ce⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₁
        ⟨lam₀.rank, lam₀, hlam₀κ, rfl, hlam₀Ord, hαlam₀, x₀, hx₀Vk, hx₀Ce⟩
    have hMinLam : ∀ lam' ∈ lam₁, α ⊆ lam' →
        ¬ ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam' x := fun lam' hlam' hαlam' hEx =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₁
        ⟨lam', hκOrd.isTransitive.mem_trans hlam' hlam₁κ, rfl, hlam₁Ord.mem hlam', hαlam', hEx⟩
        (hlam₁r ▸ ZFSet.rank_lt_of_mem hlam')
    obtain ⟨ξ₀, hξ₀γ, hξ₀x₁⟩ := heSurj x₁ hx₁Vk
    let S₂ : Set Ordinal.{u} := { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ y ∈ vStageIn M κ,
      ZFSet.pair ξ y ∈ e ∧ IsLaverCounterexampleIn M α r lam₁ y }
    obtain ⟨ξ, hξγ, hξr, y, hyVk, hξy, hyCe⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₂
        ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, x₁, hx₁Vk, hξ₀x₁, hx₁Ce⟩
    have hMinXi : ∀ η ∈ ξ, ∀ y' ∈ vStageIn M κ, ZFSet.pair η y' ∈ e →
        ¬ IsLaverCounterexampleIn M α r lam₁ y' := fun η hη y' hy' hηy' hy'Ce =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₂
        ⟨η, hγOrd.isTransitive.mem_trans hη hξγ, rfl, y', hy', hηy', hy'Ce⟩
        (hξr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨y, ⟨hyVk, Or.inl ⟨hAct, lam₁, hlam₁κ, hlam₁Ord, hαlam₁, hMinLam,
      ξ, hξγ, hξy, hyCe, hMinXi⟩⟩, fun y' ⟨hy'Vk, hy'Ch⟩ => ?_⟩
    rcases hy'Ch with ⟨_, lam₁', hlam₁'κ, hlam₁'Ord, hαlam₁', hMinLam',
      ξ', hξ'γ, hξ'y', hy'Ce, hMinXi'⟩ | ⟨hNot, _⟩
    · have hLamEq : lam₁' = lam₁ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hlam₁'Ord hlam₁Ord with hlt | heq | hgt
        · exact (hMinLam lam₁' hlt hαlam₁' ⟨y', hy'Vk, hy'Ce⟩).elim
        · exact heq
        · exact (hMinLam' lam₁ hgt hαlam₁ ⟨y, hyVk, hyCe⟩).elim
      subst hLamEq
      have hXiEq : ξ' = ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
          hlt | heq | hgt
        · exact (hMinXi ξ' hlt y' hy'Vk hξ'y' hy'Ce).elim
        · exact heq
        · exact (hMinXi' ξ hgt y hyVk hξy hyCe).elim
      subst hXiEq
      exact (isFunction_of_isFunc heFunc).2 ξ' y' y hξ'y' hξy
    · exact (hNot hAct).elim
  · refine ⟨∅, ⟨h0V, Or.inr ⟨hAct, rfl⟩⟩, fun y' ⟨_, hy'Ch⟩ => ?_⟩
    rcases hy'Ch with ⟨hA, _⟩ | ⟨_, rfl⟩
    · exact (hAct hA).elim
    · rfl

open Classical in
private def laverStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ γ e α r : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ y ∈ vStageIn M κ, IsLaverChoice M κ γ e α r y then Classical.choose h else ∅

private theorem laverStep_spec {κ γ e α r : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hγOrd : ZFSet.IsOrdinal γ)
    (heFunc : ZFSet.IsFunc γ (vStageIn M κ) e)
    (heSurj : ∀ x ∈ vStageIn M κ, ∃ ξ ∈ γ, ZFSet.pair ξ x ∈ e) :
    laverStep M κ γ e α r ∈ vStageIn M κ ∧
    IsLaverChoice M κ γ e α r (laverStep M κ γ e α r) ∧
    ∀ y, y = laverStep M κ γ e α r ↔ IsLaverChoice M κ γ e α r y := by
  classical
  obtain ⟨y₀, ⟨hy₀Vk, hy₀Ch⟩, hy₀Uniq⟩ :=
    exists_unique_isLaverChoice (M := M) (α := α) (r := r) hκM hWκ hκOrd hγOrd heFunc heSurj
  have hex : ∃ y ∈ vStageIn M κ, IsLaverChoice M κ γ e α r y := ⟨y₀, hy₀Vk, hy₀Ch⟩
  have hStepEq : laverStep M κ γ e α r = Classical.choose hex := by simp only [laverStep, hex,
      ↓reduceDIte]
  obtain ⟨hVk, hCh⟩ := Classical.choose_spec hex
  rw [← hStepEq] at hVk hCh
  refine ⟨hVk, hCh, fun y => ⟨fun heq => heq ▸ hCh, fun hyCh => ?_⟩⟩
  have hyVk : y ∈ vStageIn M κ := by
    rcases hyCh with ⟨_, _, _, _, _, _, ξ, hξγ, hξy, _⟩ | ⟨_, rfl⟩
    · exact (ZFSet.pair_mem_prod.mp (heFunc.1 hξy)).2
    · exact (mem_vStageIn_iff hκM hκOrd).mpr
        ⟨TransitiveModel.empty_mem M,
          ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem
            (hκOrd.isTransitive.mem_trans ZFSet.omega_zero hWκ)⟩
  exact (hy₀Uniq y ⟨hyVk, hyCh⟩).trans (hy₀Uniq _ ⟨hVk, hCh⟩).symm

/-- First-order formula for `IsActiveLaverStage` under `interleave ρ σ` with
`0=α, 1=ω, 2=r, 3=κ, 4=y, 5=V_κ, 7=γ, 9=e`. -/
private def ZFFormula.isActiveLaverStageF : ZFFormula :=
  .and (.mem 0 3)
    (.and (.mem 1 0)
      (.and (isCardinalF 0)
        (.ex (.and (isVStageF 1 0)
          (.and (isFunc 1 0 3)
            (bex 4 (.and (isOrdinal 0)
              (.and (subset 2 0)
                (bex 7 (isLaverCounterexampleF 3 5 1 0))))))))))

/-- First-order formula for `IsLaverChoice` under `interleave ρ σ` with
`0=α, 1=ω, 2=r, 3=κ, 4=y, 5=V_κ, 7=γ, 9=e`. -/
private def ZFFormula.isLaverChoiceF : ZFFormula :=
  .or
    (.and isActiveLaverStageF
      (bex 3 (.and (isOrdinal 0)
        (.and (subset 1 0)
          (.and (ball 0 ((subset 2 0).imp
            (.not (bex 7 (isLaverCounterexampleF 3 5 1 0)))))
            (bex 8 (.and (pairMemF 0 6 11)
              (.and (isLaverCounterexampleF 2 4 1 6)
                (ball 0 (ball 8 ((pairMemF 1 0 13).imp
                  (.not (isLaverCounterexampleF 4 6 3 0)))))))))))))
    (.and (.not isActiveLaverStageF) (isEmpty 4))

private theorem realize_isActiveLaverStageF {κ γ e : ZFSet.{u}}
    (hκM : κ ∈ M) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ M) :
    Realize M ZFFormula.isActiveLaverStageF
      (interleave ρ (fun | 0 => ZFSet.omega.{u} | 1 => κ | 2 => vStageIn M κ
                         | 3 => γ | _ => e)) ↔
      IsActiveLaverStage M κ (ρ 0) (ρ 1) := by
  let σ : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega.{u} | 1 => κ | 2 => vStageIn M κ
                               | 3 => γ | _ => e
  change Realize M ZFFormula.isActiveLaverStageF (interleave ρ σ) ↔ _
  have hT := TransitiveModel.trans (M := M)
  have hVkM : vStageIn M κ ∈ M := vStageIn_mem hκM
  have h0 : interleave ρ σ 0 = ρ 0 := by simp only [interleave, Nat.zero_mod, ↓reduceIte,
      Nat.zero_div]
  have h1 : interleave ρ σ 1 = ZFSet.omega.{u} := by simp only [interleave, Nat.mod_succ,
      one_ne_zero, ↓reduceIte, Nat.reduceDiv, σ]
  have h2 : interleave ρ σ 2 = ρ 1 := by simp only [interleave, Nat.mod_self, ↓reduceIte,
      Order.lt_two_iff, zero_le, Nat.div_self]
  have h3 : interleave ρ σ 3 = κ := by simp only [interleave, Nat.reduceMod, one_ne_zero,
      ↓reduceIte, Nat.reduceDiv, σ]
  have h5 : interleave ρ σ 5 = vStageIn M κ := by simp only [interleave, Nat.reduceMod,
      one_ne_zero, ↓reduceIte, Nat.reduceDiv, σ]
  rw [ZFFormula.isActiveLaverStageF, IsActiveLaverStage, realize_and, realize_and, realize_and,
    realize_mem, realize_mem, realize_isCardinalF (h0.symm ▸ hρ 0), realize_ex]
  rw [h0, h1, h3]
  refine and_congr_right fun _ => and_congr_right fun hWα => and_congr_right fun hαCard => ?_
  constructor
  · rintro ⟨Vα, hVαM, hVα, hrFunc, hEx⟩
    rw [realize_isVStageF (by simpa [h0] using hρ 0) (by simpa [h0] using hαCard.1) hVαM] at hVα
    simp only [envCons_zero, envCons_succ, h0] at hVα; subst hVα
    rw [realize_isFunc hT (by simpa only [envCons_succ, h0] using hρ 0) (vStageIn_mem (hρ 0))
      (by simpa only [envCons_succ, h2] using hρ 1)] at hrFunc
    simp only [envCons_zero, envCons_succ, h0, h2] at hrFunc
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, h3] using hκM)] at hEx
    obtain ⟨lam, hlamκ, hlam⟩ := hEx
    simp only [envCons_succ, h3] at hlamκ
    have hlamM := hT hκM hlamκ
    rw [realize_and, realize_and, realize_isOrdinal hT hlamM,
      realize_subset hT (by simpa only [envCons_succ, h0] using hρ 0),
      realize_bex_of_transitive hT (by simpa only [envCons_succ, h5] using hVkM)] at hlam
    obtain ⟨hlamOrd, hαlam, x, hxVk, hCe⟩ := hlam
    simp only [envCons_zero, envCons_succ, h0, h5] at hαlam hxVk
    rw [realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
      (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlamM) (hT hVkM hxVk)] at hCe
    simp only [envCons_zero, envCons_succ, h0, h2] at hCe
    exact ⟨hrFunc, lam, hlamκ, hlamOrd, hαlam, x, hxVk, hCe⟩
  · rintro ⟨hrFunc, lam, hlamκ, hlamOrd, hαlam, x, hxVk, hCe⟩
    have hlamM := hT hκM hlamκ
    refine ⟨vStageIn M (ρ 0), vStageIn_mem (hρ 0),
      (realize_isVStageF (by simpa [h0] using hρ 0) (by simpa [h0] using hαCard.1)
        (vStageIn_mem (hρ 0))).mpr (by simp only [envCons_zero, envCons_succ, h0]),
      (realize_isFunc hT (by simpa only [envCons_succ, h0] using hρ 0) (vStageIn_mem (hρ 0))
        (by simpa [h2] using hρ 1)).mpr (by simpa [h0, h2] using hrFunc), ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, h3] using hκM)]
    refine ⟨lam, by simpa only [envCons_succ, h3] using hlamκ, ?_⟩
    rw [realize_and, realize_and, realize_isOrdinal hT hlamM,
      realize_subset hT (by simpa only [envCons_succ, h0] using hρ 0),
      realize_bex_of_transitive hT (by simpa only [envCons_succ, h5] using hVkM)]
    refine ⟨hlamOrd, by simpa [h0] using hαlam, x, by simpa [h5] using hxVk, ?_⟩
    rw [realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
      (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlamM) (hT hVkM hxVk)]
    simpa only [envCons_succ, h0, h2, envCons_zero] using hCe

private theorem definable3_laverStep {κ γ e : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hγM : γ ∈ M) (hγOrd : ZFSet.IsOrdinal γ)
    (heM : e ∈ M) (heFunc : ZFSet.IsFunc γ (vStageIn M κ) e)
    (heSurj : ∀ x ∈ vStageIn M κ, ∃ ξ ∈ γ, ZFSet.pair ξ x ∈ e) :
    Definable3 M (fun α r y => y = laverStep M κ γ e α r) := by
  let σ : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega.{u} | 1 => κ | 2 => vStageIn M κ
                               | 3 => γ | _ => e
  have hσM : ∀ i, σ i ∈ M := fun
    | 0 => TransitiveModel.omega_mem
    | 1 => hκM
    | 2 => vStageIn_mem hκM
    | 3 => hγM
    | _ + 4 => heM
  refine ⟨ZFFormula.isLaverChoiceF, σ, hσM, fun ρ hρ => ?_⟩
  dsimp only
  rw [(laverStep_spec hκM hWκ hκOrd hγOrd heFunc heSurj).2.2 (ρ 2)]
  have hT := TransitiveModel.trans (M := M)
  have hVkM : vStageIn M κ ∈ M := vStageIn_mem hκM
  have h0 : interleave ρ σ 0 = ρ 0 := by simp only [interleave, Nat.zero_mod, ↓reduceIte,
      Nat.zero_div]
  have h2 : interleave ρ σ 2 = ρ 1 := by simp only [interleave, Nat.mod_self, ↓reduceIte,
      Order.lt_two_iff, zero_le, Nat.div_self]
  have h3 : interleave ρ σ 3 = κ := by simp only [interleave, Nat.reduceMod, one_ne_zero,
      ↓reduceIte, Nat.reduceDiv, σ]
  have h4 : interleave ρ σ 4 = ρ 2 := by simp only [interleave, Nat.reduceMod, ↓reduceIte,
      Nat.reduceDiv]
  have h5 : interleave ρ σ 5 = vStageIn M κ := by simp only [interleave, Nat.reduceMod,
      one_ne_zero, ↓reduceIte, Nat.reduceDiv, σ]
  have h7 : interleave ρ σ 7 = γ := by simp only [interleave, Nat.reduceMod, one_ne_zero,
      ↓reduceIte, Nat.reduceDiv, σ]
  have h9 : interleave ρ σ 9 = e := by simp only [interleave, Nat.reduceMod, one_ne_zero,
      ↓reduceIte, Nat.reduceDiv, σ]
  rw [ZFFormula.isLaverChoiceF, IsLaverChoice, realize_or, realize_and, realize_and,
    realize_not, realize_isActiveLaverStageF (γ := γ) (e := e) hκM ρ hρ,
    realize_isEmpty hT (h4.symm ▸ hρ 2), h4]
  refine (or_congr ?_ Iff.rfl).symm
  refine and_congr_right fun hAct => ?_
  obtain ⟨_, hWα, hαCard, hrFunc, _⟩ := hAct
  rw [realize_bex_of_transitive hT (h3.symm ▸ hκM), h3]
  refine exists_congr fun lam₁ => and_congr_right fun hlam₁κ => ?_
  have hlam₁M := hT hκM hlam₁κ
  rw [realize_and, realize_and, realize_and, realize_isOrdinal hT hlam₁M,
    realize_subset hT (by simpa [h0] using hρ 0), realize_ball_of_transitive hT hlam₁M,
    realize_bex_of_transitive hT (by simpa only [envCons_succ, h7] using hγM)]
  simp only [envCons_zero, envCons_succ, h0, h7]
  refine and_congr Iff.rfl (and_congr Iff.rfl (and_congr ?_ ?_))
  · refine forall_congr' fun lam' => imp_congr_right fun hlam' => ?_
    have hlam'M := hT hlam₁M hlam'
    rw [realize_imp, realize_subset hT (by simpa only [envCons_succ, h0] using hρ 0), realize_not,
      realize_bex_of_transitive hT (by simpa only [envCons_succ, h5] using hVkM)]
    simp only [envCons_zero, envCons_succ, h0, h5]
    refine imp_congr_right fun _ => not_congr (exists_congr fun x => and_congr_right fun hxVk => ?_)
    rw [realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
      (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlam'M) (hT hVkM hxVk)]
    simp only [envCons_zero, envCons_succ, h0, h2]
  · refine exists_congr fun ξ => and_congr_right fun hξγ => ?_
    have hξM := hT hγM hξγ
    rw [realize_and, realize_and, realize_pairMemF (by simpa only [envCons_succ, h9] using heM),
      realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
        (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
        (by simpa using hlam₁M) (by simpa [h4] using hρ 2),
      realize_ball_of_transitive hT hξM]
    simp only [envCons_zero, envCons_succ, h0, h2, h4, h9]
    refine and_congr Iff.rfl
      (and_congr Iff.rfl (forall_congr' fun η => imp_congr_right fun hη => ?_))
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, h5] using hVkM)]
    simp only [envCons_succ, h5]
    refine forall_congr' fun y' => imp_congr_right fun hy'Vk => ?_
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ, h9] using heM), realize_not,
      realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
        (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
        (by simpa only [envCons_succ, envCons_zero] using hlam₁M) (hT hVkM hy'Vk)]
    simp only [envCons_zero, envCons_succ, h0, h2, h9]

/-- Construction of the Laver candidate `f = wfRecGraph (laverStep M κ γ e) κ ∈ M` and proof that
it satisfies `isLaverSpecF 0 1` at `[f, κ]`. -/
private theorem exists_laverCandidate_spec {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ) :
    ∃ f ∈ M, ZFSet.IsFunc κ (vStageIn M κ) f ∧
      Realize M (ZFFormula.isLaverSpecF 0 1) (fun | 0 => f | _ => κ) := by
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice (vStageIn_mem hκM)
  let G := laverStep M κ γ e
  have hGMem : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M := fun _ _ _ _ =>
    TransitiveModel.trans (vStageIn_mem hκM)
      (laverStep_spec hκM hWκ hκOrd hγOrd heFunc heSurj).1
  have hGDef : Definable3 M (fun x r y => y = G x r) :=
    definable3_laverStep hκM hWκ hκOrd hγM hγOrd heM heFunc heSurj
  let f := wfRecGraph G κ
  have hfM : f ∈ M := wfRecGraph_mem hGMem hGDef hκM
  have hfFunc : ZFSet.IsFunc κ (vStageIn M κ) f := by
    refine ⟨fun p hp => ?_, fun α hακ => ?_⟩
    · obtain ⟨α, hακ, rfl⟩ := mem_wfRecGraph.mp hp
      refine ZFSet.pair_mem_prod.mpr ⟨hακ, ?_⟩
      rw [wfRec_eq]
      exact (laverStep_spec hκM hWκ hκOrd hγOrd heFunc heSurj).1
    · refine ⟨wfRec G α, mem_wfRecGraph.mpr ⟨α, hακ, rfl⟩, fun y hy => ?_⟩
      obtain ⟨α', _, hp⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rfl
  have hfRestr : ∀ α ∈ κ, restrict f α = wfRecGraph G α := fun α hακ => by
    ext p; rw [mem_restrict]
    constructor
    · rintro ⟨hpf, a, haα, b, rfl⟩
      obtain ⟨a', _, hp⟩ := mem_wfRecGraph.mp hpf
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact mem_wfRecGraph.mpr ⟨a, haα, rfl⟩
    · intro hp
      obtain ⟨a, haα, rfl⟩ := mem_wfRecGraph.mp hp
      exact ⟨mem_wfRecGraph.mpr ⟨a, hκOrd.isTransitive.mem_trans haα hακ, rfl⟩, a, haα, _, rfl⟩
  refine ⟨f, hfM, hfFunc, (realize_isLaverSpecF hfM hκM hκOrd).mpr ⟨hfFunc, ?_⟩⟩
  intro α hακ hWα hαCard hrFunc hEx
  have hAct : IsActiveLaverStage M κ α (wfRecGraph G α) := by
    rw [← hfRestr α hακ]
    exact ⟨hακ, hWα, hαCard, hrFunc, hEx⟩
  have hSpec := (laverStep_spec (α := α) (r := wfRecGraph G α)
    hκM hWκ hκOrd hγOrd heFunc heSurj).2.1
  rcases hSpec with ⟨_, lam₁, hlam₁κ, hlam₁Ord, hαlam₁, hMin, ξ, _, hξy, hyCe, _⟩ | ⟨hNot, _⟩
  · have hyEq : wfRec G α = laverStep M κ γ e α (wfRecGraph G α) := wfRec_eq G α
    rw [← hfRestr α hακ] at hyEq hMin hyCe
    refine ⟨lam₁, hlam₁κ, hlam₁Ord, hαlam₁, hMin, wfRec G α, ?_,
      mem_wfRecGraph.mpr ⟨α, hακ, rfl⟩, hyEq.symm ▸ hyCe⟩
    rw [hyEq]
    exact (laverStep_spec hκM hWκ hκOrd hγOrd heFunc heSurj).1
  · exact (hNot hAct).elim

private theorem restrict_ultrapowerEmb_eq_self {κ lam U f : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ)
    (hlamM : lam ∈ M) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hfM : f ∈ M) (hfFunc : ZFSet.IsFunc κ (vStageIn M κ) f) :
    restrict (ultrapowerEmb M hκM hWκ hlamM hU f) κ = f := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let j := ultrapowerEmb M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hjfN : j f ∈ N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  have hjfFn : IsFunction (j f) :=
    (realize_isFunctionF (M := N) hjfN).mp
      ((ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isFunctionF 0)
        (fun _ => f) (fun _ => hfM)).mp
        ((realize_isFunctionF hfM).mpr (isFunction_of_isFunc hfFunc)))
  ext p
  rw [mem_restrict]
  constructor
  · rintro ⟨hpjf, α, hακ, y, rfl⟩
    have hαM := TransitiveModel.trans hκM hακ
    have hyM := TransitiveModel.trans (vStageIn_mem hκM) (apply_mem_codomain hfFunc hακ)
    let ρp : ℕ → ZFSet.{u} := fun | 0 => α | 1 => apply f α | _ => f
    have hρp : ∀ i, ρp i ∈ M := fun | 0 => hαM | 1 => hyM | _ + 2 => hfM
    have hPairM : Realize M (pairMemF 0 1 2) ρp :=
      (realize_pairMemF hfM).mpr (pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ hακ))
    have hPairN := (ultrapowerEmb_elementary hκM hWκ hlamM hU (pairMemF 0 1 2) ρp hρp).mp hPairM
    rw [realize_pairMemF (M := N) hjfN] at hPairN
    simp only [Function.comp_apply, ρp,
      j_U_eq_self_of_lt_kappa hκM hWκ hκOrd hlamM hU hακ,
      j_U_eq_self_of_mem_vStageIn hκM hWκ hκOrd hSmallV hlamM hU
        (apply_mem_codomain hfFunc hακ)] at hPairN
    have hyEq : y = apply f α := hjfFn.2 α y (apply f α) hpjf hPairN
    rw [hyEq]
    exact pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hακ)
  · intro hpf
    obtain ⟨α, hακ, y, hyVk, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hpf)
    have hαM := TransitiveModel.trans hκM hακ
    have hyM := TransitiveModel.trans (vStageIn_mem hκM) hyVk
    let ρp : ℕ → ZFSet.{u} := fun | 0 => α | 1 => y | _ => f
    have hρp : ∀ i, ρp i ∈ M := fun | 0 => hαM | 1 => hyM | _ + 2 => hfM
    have hPairN := (ultrapowerEmb_elementary hκM hWκ hlamM hU (pairMemF 0 1 2) ρp hρp).mp
      ((realize_pairMemF hfM).mpr hpf)
    rw [realize_pairMemF (M := N) hjfN] at hPairN
    simp only [Function.comp_apply, ρp,
      j_U_eq_self_of_lt_kappa hκM hWκ hκOrd hlamM hU hακ,
      j_U_eq_self_of_mem_vStageIn hκM hWκ hκOrd hSmallV hlamM hU hyVk] at hPairN
    exact ⟨hPairN, α, hακ, y, rfl⟩

/-- **Laver's 1978 Diamond Theorem (`exists_laverFunction_of_supercompact`)**:
Every supercompact cardinal `κ` inside a transitive model `M` of ZFC carries a Laver function
`f : κ → V_κ^M` in `M`. -/
theorem exists_laverFunction_of_supercompact {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) :
    ∃ f ∈ M, IsLaverFunctionIn M κ f := by
  have ⟨hκM, hWκ, hκReg, hUlt⟩ := hSC
  have hκCard : IsCardinalIn M κ := hκReg.1
  have hκOrd : ZFSet.IsOrdinal κ := hκCard.1
  have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ :=
    fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
  obtain ⟨f, hfM, hfFunc, hfSpec⟩ := exists_laverCandidate_spec hκM hWκ hκOrd
  refine ⟨f, hfM, hfM, hfFunc, ?_⟩
  intro x₀ hx₀M lam₀ hlam₀M hlam₀Ord hκlam₀ hx₀Inj
  by_contra hFail
  have hNoWitness : ∀ U, ¬ (IsNormalFineKappaCompleteUltrafilterIn M κ lam₀ U ∧
      UltApplyAtKappaEq M κ lam₀ U f x₀) := fun U ⟨hU₀, hApp⟩ =>
    hFail ⟨hκM, hWκ, hlam₀M, U, hU₀,
      (ultApplyAtKappaEq_iff_ultrapowerEmb hκM hWκ hκCard hlam₀M hlam₀Ord hκlam₀ hU₀
        hfM hfFunc).mp hApp⟩
  -- Choose `lam` large enough so `N_U` agrees with `M` on `P_κ(lam₁)`, `𝒫(P_κ(lam₁))`, `tc {x₀}`,
  -- and contains `x₀ ∈ V_{j_U κ}^{N_U}`.
  let P₀ := pKappaLambdaIn M κ lam₀
  let Q₀ := TransitiveModel.powersetIn M P₀
  have hP₀M : P₀ ∈ M := pKappaLambdaIn_mem hκM hlam₀M
  have hQ₀M : Q₀ ∈ M := TransitiveModel.powersetIn_mem hP₀M
  have hrkM : x₀.rank.toZFSet ∈ M := rank_toZFSet_mem hx₀M
  let A := lam₀ ∪ x₀.rank.toZFSet ∪ P₀ ∪ Q₀
  have hAM : A ∈ M := TransitiveModel.union_mem
    (TransitiveModel.union_mem (TransitiveModel.union_mem hlam₀M hrkM) hP₀M) hQ₀M
  let lam := cardSuccIn M A
  have hlamM : lam ∈ M := cardSuccIn_mem hAM
  have hlamCard : IsCardinalIn M lam := isCardinalIn_cardSuccIn hAM
  have hlamOrd : ZFSet.IsOrdinal lam := hlamCard.1
  have hAInj : HasInjectionIn M A lam := hasInjectionIn_self_cardSuccIn hAM
  have hOrdInLam : ∀ μ ∈ M, ZFSet.IsOrdinal μ → μ ⊆ A → μ ∈ lam := fun μ hμM hμOrd hμA => by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμOrd hlamOrd with hlt | heq | hgt
    · exact hlt
    · exact (not_hasInjectionIn_cardSuccIn hAM
        (by change HasInjectionIn M lam A; rw [← heq]; exact hasInjectionIn_of_subset hμM hμA)).elim
    · exact (not_hasInjectionIn_cardSuccIn hAM
        (hasInjectionIn_trans hlamM hμM hAM
          (hasInjectionIn_of_subset hlamM (hμOrd.isTransitive _ hgt))
          (hasInjectionIn_of_subset hμM hμA))).elim
  have hlam₀InLam : lam₀ ∈ lam :=
    hOrdInLam lam₀ hlam₀M hlam₀Ord (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inl hz))))))
  have hrkInLam : x₀.rank.toZFSet ∈ lam :=
    hOrdInLam x₀.rank.toZFSet hrkM (ZFSet.isOrdinal_toZFSet _)
      (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
        (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))
  have hlam₀SubLam : lam₀ ⊆ lam := hlamOrd.isTransitive _ hlam₀InLam
  have hκSubLam : κ ⊆ lam := fun z hz => hlam₀SubLam (hκlam₀ hz)
  obtain ⟨U, _, hU⟩ := hUlt lam hlamM hlamOrd hκSubLam
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let j := ultrapowerEmb M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  -- Transfer `isLaverSpecF` to `N` via `j`!
  let ρM : ℕ → ZFSet.{u} := fun | 0 => f | _ => κ
  have hρM : ∀ i, ρM i ∈ M := fun | 0 => hfM | _ + 1 => hκM
  have hjSpec := (ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isLaverSpecF 0 1) ρM hρM).mp
    hfSpec
  have hjfN : j f ∈ N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  have hjκN : j κ ∈ N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hjκOrd : ZFSet.IsOrdinal (j κ) := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hjSpec' : Realize N (ZFFormula.isLaverSpecF 0 1) (fun | 0 => j f | _ => j κ) := by
    refine (realize_congr fun i _ => ?_).mp hjSpec
    cases i <;> rfl
  obtain ⟨hjfFunc, hjStage⟩ := (realize_isLaverSpecF (M := N) hjfN hjκN hjκOrd).mp hjSpec'
  -- Verify `κ ∈ j κ`, `restrict (j f) κ = f`, `lam₀ ∈ j κ`, `x₀ ∈ V_{j κ}^N`, and counterexample!
  have hlamInJκ : lam ∈ j κ := j_U_kappa_gt_lambda hκM hWκ hκCard hlamM hlamOrd hU
  have hlam₀InJκ : lam₀ ∈ j κ := hjκOrd.isTransitive.mem_trans hlam₀InLam hlamInJκ
  have hκInJκ : κ ∈ j κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlam₀Ord with hlt | heq | hgt
    · exact hjκOrd.isTransitive.mem_trans hlt hlam₀InJκ
    · exact heq ▸ hlam₀InJκ
    · exact (ZFSet.mem_irrefl _ (hκlam₀ hgt)).elim
  have hκCardN : IsCardinalIn N κ :=
    ⟨hκOrd, fun α hα ⟨g, hgN, hgInj⟩ =>
      hκCard.2 α hα ⟨g, ultrapowerCarrier_subset hκM hWκ hlamM hU hgN, hgInj⟩⟩
  have hVEq : vStageIn N κ = vStageIn M κ :=
    vStageIn_ultrapower_eq hκM hWκ hκOrd hSmallV hlamM hU
  have hRestrEq : restrict (j f) κ = f :=
    restrict_ultrapowerEmb_eq_self hκM hWκ hκOrd hSmallV hlamM hU hfM hfFunc
  have htc₀N : tc ({x₀} : ZFSet.{u}) ∈ N := by
    have htc₀M : tc ({x₀} : ZFSet.{u}) ∈ M := tc_mem (TransitiveModel.singleton_mem hx₀M)
    have hθM := cardSuccIn_mem (M := M) hlamM
    have hθCard := isCardinalIn_cardSuccIn (M := M) hlamM
    have htcInjLam : HasInjectionIn M (tc ({x₀} : ZFSet.{u})) lam :=
      hasInjectionIn_trans htc₀M hlam₀M hlamM hx₀Inj (hasInjectionIn_of_subset hlam₀M hlam₀SubLam)
    have htcInH : tc ({x₀} : ZFSet.{u}) ∈ heredCardLtIn M (cardSuccIn M lam) :=
      (mem_heredCardLtIn hθM hθCard).mpr ⟨htc₀M, lam, mem_cardSuccIn_of_isOrdinal hlamM hlamOrd, by
        have hEq : tc (tc ({x₀} : ZFSet.{u})) = tc ({x₀} : ZFSet.{u}) :=
          ZFSet.ext fun z => ⟨fun hz => tc_subset_of_isTransitive (fun _ h => h)
            (isTransitive_tc _) hz, fun hz => subset_tc _ hz⟩
        rwa [hEq]⟩
    exact heredCardLtIn_subset_ultrapower hκM hWκ hκCard hlamM hlamOrd hU _ htcInH
  have hx₀N : x₀ ∈ N := TransitiveModel.trans htc₀N (subset_tc _ (ZFSet.mem_singleton.mpr rfl))
  have hx₀Vjκ : x₀ ∈ vStageIn N (j κ) := (mem_vStageIn_iff (M := N) hjκN hjκOrd).mpr
    ⟨hx₀N, by
      have h1 := ZFSet.rank_lt_of_mem (hjκOrd.isTransitive.mem_trans hrkInLam hlamInJκ)
      rwa [Ordinal.rank_toZFSet] at h1⟩
  have hlam₀N : lam₀ ∈ N := TransitiveModel.trans hjκN hlam₀InJκ
  have hx₀InjN : HasInjectionIn N (tc ({x₀} : ZFSet.{u})) lam₀ :=
    (hasInjectionIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU htc₀N hlam₀N
      (hasInjectionIn_trans (tc_mem (TransitiveModel.singleton_mem hx₀M)) hlam₀M hlamM hx₀Inj
        (hasInjectionIn_of_subset hlam₀M hlam₀SubLam))).mpr hx₀Inj
  have hP₀Inj : HasInjectionIn M P₀ lam := hasInjectionIn_trans hP₀M hAM hlamM
    (hasInjectionIn_of_subset hP₀M fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inr hz)))) hAInj
  have hQ₀Inj : HasInjectionIn M Q₀ lam := hasInjectionIn_trans hQ₀M hAM hlamM
    (hasInjectionIn_of_subset hQ₀M fun z hz => ZFSet.mem_union.mpr (Or.inr hz)) hAInj
  have hx₀CeN : IsLaverCounterexampleIn N κ f lam₀ x₀ := by
    refine ⟨hx₀InjN, fun ⟨U₀, hU₀N, hAppN⟩ => ?_⟩
    have hU₀M : IsNormalFineKappaCompleteUltrafilterIn M κ lam₀ U₀ :=
      (isNormalFineKappaCompleteUltrafilterIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU
        hlam₀M hlam₀Ord hκlam₀ hlam₀SubLam hP₀Inj hQ₀Inj).mp hU₀N
    have hAppM : UltApplyAtKappaEq M κ lam₀ U₀ f x₀ :=
      (ultApplyAtKappaEq_ultrapower_iff hκM hWκ hκCard hSmallV hlamM hlamOrd hU
        hlam₀M hlam₀Ord hκlam₀ hlam₀SubLam hP₀Inj hQ₀Inj hU₀M hfM hfFunc).mp hAppN
    exact hNoWitness U₀ ⟨hU₀M, hAppM⟩
  -- Invoke `hjStage` at `κ ∈ j κ` to get minimal `lam₁ ∈ j κ` and `x₁ = apply (j f) κ`!
  obtain ⟨lam₁, hlam₁Jκ, hlam₁Ord, hκlam₁, hMinLam₁, x₁, hx₁Vjκ, hκx₁, hx₁CeN⟩ :=
    hjStage κ hκInJκ hWκ hκCardN (by rw [hRestrEq, hVEq]; exact hfFunc)
      ⟨lam₀, hlam₀InJκ, hlam₀Ord, hκlam₀, x₀, hx₀Vjκ, hRestrEq.symm ▸ hx₀CeN⟩
  rw [hRestrEq] at hMinLam₁ hx₁CeN
  have hlam₁Sub₀ : lam₁ ⊆ lam₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hlam₁Ord hlam₀Ord with hlt | heq | hgt
    · exact hlam₀Ord.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exact (hMinLam₁ lam₀ hgt hκlam₀ ⟨x₀, hx₀Vjκ, hx₀CeN⟩).elim
  have hlam₁SubLam : lam₁ ⊆ lam := fun z hz => hlam₀SubLam (hlam₁Sub₀ hz)
  have hlam₁M : lam₁ ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU
    (TransitiveModel.trans hjκN hlam₁Jκ)
  -- Factor `j_U = k ∘ j_{U₁}` along `lam₁ ⊆ lam`!
  let hU₁ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₁M hlam₁SubLam hU
  let U₁ := restrictedUltrafilter M κ lam U lam₁
  obtain ⟨hkMem, hkElem, hkComp, hkAlpha, hkLam, hkH⟩ :=
    ultrapower_factor_restriction hκM hWκ hκCard hlamM hlamOrd hlam₁M hlam₁Ord hlam₁SubLam hU
  let N₁ := ultrapowerCarrier M hκM hWκ hlam₁M hU₁
  let j₁ := ultrapowerEmb M hκM hWκ hlam₁M hU₁
  let k := factorEmb M hκM hWκ hlamM hlam₁M hlam₁SubLam hU
  have hx₁M : x₁ ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU
    (TransitiveModel.trans (vStageIn_mem (M := N) hjκN) hx₁Vjκ)
  have hx₁InjM : HasInjectionIn M (tc ({x₁} : ZFSet.{u})) lam₁ :=
    let ⟨g, hgN, hgInj⟩ := hx₁CeN.1
    ⟨g, ultrapowerCarrier_subset hκM hWκ hlamM hU hgN, hgInj⟩
  have hx₁InH₁ : x₁ ∈ heredCardLtIn M (cardSuccIn M lam₁) := by
    refine (mem_heredCardLtIn (cardSuccIn_mem hlam₁M) (isCardinalIn_cardSuccIn hlam₁M)).mpr
      ⟨hx₁M, lam₁, mem_cardSuccIn_of_isOrdinal hlam₁M hlam₁Ord,
        hasInjectionIn_trans (tc_mem hx₁M) (tc_mem (TransitiveModel.singleton_mem hx₁M)) hlam₁M
          (hasInjectionIn_of_subset (tc_mem hx₁M)
            (tc_subset_of_isTransitive (fun z hz => isTransitive_tc _ _
              (subset_tc _ (ZFSet.mem_singleton.mpr rfl)) hz) (isTransitive_tc _)))
          hx₁InjM⟩
  have hkx₁ : k x₁ = x₁ := hkH x₁ hx₁InH₁
  have hkκ : k κ = κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlam₁Ord with hlt | heq | hgt
    · exact hkAlpha κ hlt
    · exact heq ▸ hkLam
    · exact (ZFSet.mem_irrefl _ (hκlam₁ hgt)).elim
  have hx₁N₁ : x₁ ∈ N₁ :=
    heredCardLtIn_subset_ultrapower hκM hWκ hκCard hlam₁M hlam₁Ord hU₁ x₁ hx₁InH₁
  have hκN₁ : κ ∈ N₁ := ord_mem_ultrapowerCarrier hκM hWκ hlam₁M hU₁ hκM hκOrd
  have hj₁fN₁ : j₁ f ∈ N₁ := ultrapowerEmb_mem_carrier hκM hWκ hlam₁M hU₁ hfM
  have hPairN₁ : ZFSet.pair κ x₁ ∈ j₁ f := by
    let ρk : ℕ → ZFSet.{u} := fun | 0 => κ | 1 => x₁ | _ => j₁ f
    have hρk : ∀ i, ρk i ∈ N₁ := fun | 0 => hκN₁ | 1 => hx₁N₁ | _ + 2 => hj₁fN₁
    have hInN : Realize N (pairMemF 0 1 2) (k ∘ ρk) := by
      rw [realize_pairMemF (M := N) (hkMem (j₁ f) hj₁fN₁)]
      change ZFSet.pair (k κ) (k x₁) ∈ k (j₁ f)
      rw [hkκ, hkx₁]
      dsimp only [k, j₁]
      rw [hkComp f hfM]
      exact hκx₁
    have hInN₁ := (hkElem (pairMemF 0 1 2) ρk hρk).mpr hInN
    let _ : TransitiveModel N₁ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₁M hU₁
    exact (realize_pairMemF (M := N₁) hj₁fN₁).mp hInN₁
  have hj₁fFn : IsFunction (j₁ f) := by
    let _ : TransitiveModel N₁ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₁M hU₁
    exact (realize_isFunctionF (M := N₁) hj₁fN₁).mp
      ((ultrapowerEmb_elementary hκM hWκ hlam₁M hU₁ (ZFFormula.isFunctionF 0)
        (fun _ => f) (fun _ => hfM)).mp
        ((realize_isFunctionF hfM).mpr (isFunction_of_isFunc hfFunc)))
  have hApp₁M : UltApplyAtKappaEq M κ lam₁ U₁ f x₁ :=
    (ultApplyAtKappaEq_iff_ultrapowerEmb hκM hWκ hκCard hlam₁M hlam₁Ord hκlam₁ hU₁ hfM hfFunc).mpr
      (apply_eq_of_mem hj₁fFn hPairN₁)
  -- Transfer `U₁` and `hApp₁M` from `M` to `N`!
  have hP₁Sub₀ : pKappaLambdaIn M κ lam₁ ⊆ P₀ := fun z hz => by
    obtain ⟨hzM, hzSub, γ, hγκ, hzγ⟩ := (mem_pKappaLambdaIn hlam₁M).mp hz
    exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hzM, fun w hw => hlam₁Sub₀ (hzSub hw), γ, hγκ, hzγ⟩
  have hP₁Inj : HasInjectionIn M (pKappaLambdaIn M κ lam₁) lam :=
    hasInjectionIn_trans (pKappaLambdaIn_mem hκM hlam₁M) hP₀M hlamM
      (hasInjectionIn_of_subset (pKappaLambdaIn_mem hκM hlam₁M) hP₁Sub₀) hP₀Inj
  have hQ₁Sub₀ : TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁) ⊆ Q₀ := fun B hB => by
    obtain ⟨hBM, hBSub⟩ := (TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlam₁M)).mp hB
    exact (TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hBM, fun z hz => hP₁Sub₀ (hBSub hz)⟩
  have hQ₁Inj : HasInjectionIn M (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁)) lam :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem (pKappaLambdaIn_mem hκM hlam₁M)) hQ₀M hlamM
      (hasInjectionIn_of_subset (TransitiveModel.powersetIn_mem (pKappaLambdaIn_mem hκM hlam₁M))
        hQ₁Sub₀) hQ₀Inj
  have hU₁N : IsNormalFineKappaCompleteUltrafilterIn N κ lam₁ U₁ :=
    (isNormalFineKappaCompleteUltrafilterIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU
      hlam₁M hlam₁Ord hκlam₁ hlam₁SubLam hP₁Inj hQ₁Inj).mpr hU₁
  have hApp₁N : UltApplyAtKappaEq N κ lam₁ U₁ f x₁ :=
    (ultApplyAtKappaEq_ultrapower_iff hκM hWκ hκCard hSmallV hlamM hlamOrd hU
      hlam₁M hlam₁Ord hκlam₁ hlam₁SubLam hP₁Inj hQ₁Inj hU₁ hfM hfFunc).mpr hApp₁M
  exact hx₁CeN.2 ⟨U₁, hU₁N, hApp₁N⟩

end LaverDiamond

end TopologyByExample.Forcing
