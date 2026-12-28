/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Submodels.Collapse

/-!
# Bijections with ordinals

Every set of a transitive model is in bijection with an ordinal in the model. If an ordinal `κ` of
the model does not inject into a set `a`, then `a` injects into an element of `κ`. If `a` does not
inject into `b`, then the cardinal successor of `b` injects into `a`; in particular `ω₁` injects
into every uncountable set.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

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

/-- Every set `a ∈ M` is in bijection with some ordinal `θ ∈ M` inside `M`. -/
theorem exists_hasBijectionIn_ordinal {a : ZFSet.{u}} (ha : a ∈ M) :
    ∃ θ ∈ M, ZFSet.IsOrdinal θ ∧ HasBijectionIn M θ a := by
  obtain ⟨γ, hγ, ho, e, he, hf, hs⟩ := TransitiveModel.choice ha
  obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_hasSurjectionIn ha hγ ⟨e, he, hf, hs⟩
  have hr := ran_mem hf
  have hS : ∀ y ∈ ran f, ZFSet.IsOrdinal y := fun y hy ↦ by
    obtain ⟨x, h⟩ := mem_ran.mp hy
    exact ho.mem (ZFSet.pair_mem_prod.mp (hi.1.1 h)).2
  obtain ⟨hθ, g, hg, hb, -⟩ := ordCollapse_graph_mem hr hS
  have hd := dom_eq_of_isFunc hi.1
  have hf' : ZFSet.IsFunc a (ran f) f := hd ▸ (isFunction_of_isFunc hi.1).isFunc_dom_ran
  refine ⟨_, hθ, isOrdinal_ordType hS, hasBijectionIn_symm ha hθ (hasBijectionIn_trans ha hr hθ
    ⟨f, hf, isInjection_of_apply_inj hf' fun x hx y hy h ↦ hi.apply_inj hx hy h, hf',
      fun y hy ↦ ?_⟩ ⟨g, hg, hb⟩)⟩
  obtain ⟨x, h⟩ := mem_ran.mp hy
  exact ⟨x, hd ▸ mem_dom.mpr ⟨y, h⟩, h⟩

/-- If an ordinal `κ ∈ M` does not inject into `a ∈ M`, then `a` injects into some `γ ∈ κ`. -/
theorem exists_mem_hasInjectionIn_of_not_hasInjectionIn {κ a : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (ha : a ∈ M)
    (hno : ¬ HasInjectionIn M κ a) :
    ∃ γ ∈ κ, HasInjectionIn M a γ := by
  obtain ⟨γ, hγM, hγOrd, hbij⟩ := exists_hasBijectionIn_ordinal (M := M) ha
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

/-- If a cardinal `κ` of `M` does not inject into `A ∈ M`, then `A` injects into a member of `κ`.
This is the contrapositive. -/
theorem hasInjectionIn_of_not_exists_lt_card {κ A : ZFSet.{u}} (hκM : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hAM : A ∈ M)
    (hNo : ¬ ∃ μ ∈ κ, HasInjectionIn M A μ) : HasInjectionIn M κ A :=
  by_contra fun h ↦ hNo (exists_mem_hasInjectionIn_of_not_hasInjectionIn hκM hκCard.1 hAM h)

/-- If `a` does not inject into `b` in `M`, then `cardSuccIn M b` injects into `a` in `M`. -/
theorem hasInjectionIn_cardSuccIn_of_not_hasInjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hno : ¬ HasInjectionIn M a b) : HasInjectionIn M (cardSuccIn M b) a := by
  have hs := cardSuccIn_mem hb
  by_contra h
  obtain ⟨γ, hγ, h⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn hs (isOrdinal_cardSuccIn hb)
    ha h
  exact hno (hasInjectionIn_trans ha (trans hs hγ) hb h (hasInjectionIn_of_mem_cardSuccIn hb hγ))

/-- Every uncountable set `a ∈ M` receives an injection from `ω₁^M` inside `M`. -/
theorem hasInjectionIn_aleph1_of_not_isCountableIn {a : ZFSet.{u}} (ha : a ∈ M)
    (hUnc : ¬ IsCountableIn M a) : HasInjectionIn M (aleph1In M) a :=
  hasInjectionIn_cardSuccIn_of_not_hasInjectionIn ha TransitiveModel.omega_mem hUnc

end TopologyByExample.Forcing
