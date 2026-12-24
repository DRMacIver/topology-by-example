/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Tactic
public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.Internal.HTheta
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# `FormulaMeta` extensions for `Internal.HTheta` and basic forcing predicates

Extends the lightweight `FormulaMeta` library (without importing any
`Capture*` stage modules or `Wip/*` modules) with `@[zf_formula]` and
`@[zf_term]` lemmas for:
1. Transitive sets and transitive closure (`tc`).
2. Internal cardinality (`cardIn`), `IsCardinalIn`, and regular cardinals
   (`IsRegularCardinalIn`).
3. Internal `H(θ)^V` (`heredCardLtIn`).
4. Relational forms of `ForcingPoset.IsDense`, `ForcingPoset.IsAntichain`,
   `ForcingPoset.IsMaxAntichain`, and `HasCCC` (plus exact equivalence
   bridges and `DefinablePred` wrappers), together with `IsNameSet` and
   `IsName`. (For a fixed `Q : ForcingPoset V`, `definable1_isName` and
   `definable_forces` are already provided in `Layer009` and `Layer011`.)

Includes short one-line regression checks in `HThetaTests` verifying that
`pure_formula`, `uform_auto`, and `zf_sentence` synthesize these predicates
and terms directly.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FormulaMeta

open TransitiveModel TreePoset CaptureFormula

/-! ### 1. Transitive sets and transitive closure (`tc`) -/

/-- `(ρ 0).IsTransitive` is `Uniform`. -/
@[zf_formula]
theorem u_isTransitiveSet : Uniform.{u} fun _ _ ρ ↦ (ρ 0).IsTransitive :=
  (pureDelta0_toUniform (d0_isTransitive 0)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `ρ 0 = tc (ρ 1)` is `Uniform`. -/
@[zf_formula]
theorem u_tc_eq : Uniform.{u} fun _ _ ρ ↦ ρ 0 = tc (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 1 ⊆ ρ 0 ∧ (ρ 0).IsTransitive ∧
        ∀ s ∈ V, ρ 1 ⊆ s → s.IsTransitive → ρ 0 ⊆ s :=
    (sub (.var 1) (.var 0)).and
      ((app₁ u_isTransitiveSet (.var 0)).and
        (all (imp (sub (.var 2) (.var 0))
          (imp (app₁ u_isTransitiveSet (.var 0))
            (sub (.var 1) (.var 0))))))
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨hsub, htTrans, hmin⟩
    exact ZFSet.ext fun z ↦
      ⟨fun hz ↦ hmin (tc (ρ 1)) (tc_mem (hρ 1)) (subset_tc (ρ 1))
          (isTransitive_tc (ρ 1)) hz,
       fun hz ↦ tc_subset_of_isTransitive hsub htTrans hz⟩
  · intro he; rw [he]
    exact ⟨subset_tc _, isTransitive_tc _,
      fun _ _ hsub hs ↦ tc_subset_of_isTransitive hsub hs⟩

/-- `CaptureFormula.Term` constructor for transitive closure `tc`. -/
@[zf_term]
theorem term_tc {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) : Term fun V _ ρ ↦ tc (t V ρ) :=
  ⟨fun V _ ρ hρ ↦ tc_mem (ht.mem V ρ hρ),
    app₂ (R := fun _ _ a b ↦ a = tc b) u_tc_eq (.var 0) ht.shift⟩

/-! ### 2. Internal cardinality (`cardIn`) and regular cardinals -/

/-- `IsCardinalIn T (ρ a)` is `PureFormula`. -/
@[zf_formula]
theorem pf_isCardinalIn (a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ IsCardinalIn T (ρ a)) := by
  refine ((PureDelta0.isOrdinal a).toPureFormula.and
    (PureFormula.ball a (pf_hasInjectionIn (a + 1) 0).not)).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsCardinalIn]

/-- `ZFSet.IsOrdinal (ρ a) ∧ ZFSet.omega ⊆ ρ a` is `PureDelta0`. -/
@[zf_formula]
theorem d0_isOrdinal_and_omega_subset (a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.IsOrdinal (ρ a) ∧ ZFSet.omega.{u} ⊆ ρ a) := by
  refine ((PureDelta0.isOrdinal a).and
    ((PureDelta0.isOmega a).or (PureDelta0.bex a (PureDelta0.isOmega 0)))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero]
  refine and_congr_right fun hOrd ↦ ?_
  constructor
  · rintro (he | ⟨w, hw, he⟩)
    · rw [he]
    · exact hOrd.isTransitive _ (he ▸ hw)
  · intro hsub
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hOrd with hlt | heq | hgt
    · exact Or.inr ⟨ZFSet.omega, hlt, rfl⟩
    · exact Or.inl heq.symm
    · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim

/-- `IsRegularCardinalIn T (ρ a)` is `PureFormula` (for any transitive class `T`). -/
@[zf_formula]
theorem pf_isRegularCardinalIn (a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ IsRegularCardinalIn T (ρ a)) := by
  have hBound : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ∀ α ∈ ρ a, ∀ f ∈ T, ZFSet.IsFunc α (ρ a) f →
        ∃ β ∈ ρ a, ∀ ξ ∈ α, ∃ y ∈ β, ZFSet.pair ξ y ∈ f) :=
    PureFormula.ball a (PureFormula.all
      ((PureDelta0.isFunc 1 (a + 2) 0).toPureFormula.imp
        (PureFormula.bex (a + 2) (PureFormula.ball 2
          (PureFormula.bex 1 (PureDelta0.pair_mem 1 0 3).toPureFormula)))))
  refine ((pf_isCardinalIn a).and
    ((d0_isOrdinal_and_omega_subset a).toPureFormula.and hBound)).of_iff fun _ _ _ _ ↦ ?_
  simp only [IsRegularCardinalIn]
  constructor
  · rintro ⟨hCard, ⟨_, hW⟩, hB⟩
    refine ⟨hCard, hW, fun α hα f hfT hfFunc ↦ ?_⟩
    obtain ⟨β, hβ, hβB⟩ := hB α hα f hfT hfFunc
    refine ⟨β, hβ, fun ξ hξ ↦ ?_⟩
    obtain ⟨y, hyβ, hpair⟩ := hβB ξ hξ
    rwa [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hpair]
  · rintro ⟨hCard, hW, hB⟩
    refine ⟨hCard, ⟨hCard.1, hW⟩, fun α hα f hfT hfFunc ↦ ?_⟩
    obtain ⟨β, hβ, hβB⟩ := hB α hα f hfT hfFunc
    exact ⟨β, hβ, fun ξ hξ ↦
      ⟨apply f ξ, hβB ξ hξ,
        pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hξ)⟩⟩

/-- `IsRegularCardinalIn V (ρ 0)` is `Uniform`. -/
@[zf_formula]
theorem u_isRegularCardinalIn :
    Uniform.{u} fun V _ ρ ↦ IsRegularCardinalIn V (ρ 0) :=
  (pureFormula_toUniform (pf_isRegularCardinalIn 0)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `ρ 0 = cardIn V (ρ 1)` is `Uniform`. -/
@[zf_formula]
theorem u_cardIn_eq : Uniform.{u} fun V _ ρ ↦ ρ 0 = cardIn V (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ZFSet.IsOrdinal (ρ 0) ∧ HasInjectionIn V (ρ 1) (ρ 0) ∧
        ∀ α ∈ ρ 0, ¬ HasInjectionIn V (ρ 1) α :=
    (app₁ u_isOrdinal (.var 0)).and
      ((app₂ has_injection (.var 1) (.var 0)).and
        (ball (.var 0) (app₂ has_injection (.var 2) (.var 0)).not))
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨hOrd, hinj, hmin⟩
    have hsub := cardIn_le_of_hasInjectionIn (hρ 1) (hρ 0) hOrd hinj
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardIn (hρ 1)) hOrd with hlt | heq | hgt
    · exact (hmin (cardIn V (ρ 1)) hlt (hasInjectionIn_cardIn (hρ 1))).elim
    · exact heq.symm
    · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
  · intro he; rw [he]
    exact ⟨isOrdinal_cardIn (hρ 1), hasInjectionIn_cardIn (hρ 1), fun α hα hinj ↦
      ZFSet.mem_irrefl α
        (cardIn_le_of_hasInjectionIn (hρ 1) (trans (cardIn_mem (hρ 1)) hα)
          ((isOrdinal_cardIn (hρ 1)).mem hα) hinj hα)⟩

/-- `CaptureFormula.Term` constructor for internal cardinality `cardIn`. -/
@[zf_term]
theorem term_cardIn
    {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) : Term fun V _ ρ ↦ cardIn V (t V ρ) :=
  ⟨fun V _ ρ hρ ↦ cardIn_mem (ht.mem V ρ hρ),
    app₂ (R := fun V _ a b ↦ a = cardIn V b) u_cardIn_eq (.var 0) ht.shift⟩

/-! ### 3. Cumulative hierarchy `vStageIn` and internal `H(θ)^V` (`heredCardLtIn`) -/

/-- `ρ 0 = vStageIn V (ρ 1)` is `Uniform` (via `IsWfRecApprox (vStageStep V)`). -/
@[zf_formula]
theorem u_vStageIn_eq : Uniform.{u} fun V _ ρ ↦ ρ 0 = vStageIn V (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∃ f ∈ V, IsFunction f ∧ (dom f).IsTransitive ∧ ρ 1 ∈ dom f ∧
        apply f (ρ 1) = ρ 0 ∧
        ∀ z ∈ dom f, ∀ y ∈ V, y ∈ apply f z ↔ ∃ w ∈ z, y ⊆ apply f w :=
    ex ((app₁ u_isFunction (.var 0)).and
      ((app₁ u_isTransitiveSet (term_dom (.var 0))).and
        ((mem (.var 2) (term_dom (.var 0))).and
          ((eq (term_apply (.var 0) (.var 2)) (.var 1)).and
            (ball (term_dom (.var 0)) (all
              ((mem (.var 0) (term_apply (.var 2) (.var 1))).iff
                (bex (.var 1) (sub (.var 1) (term_apply (.var 3) (.var 0)))))))))))
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨f, hfV, hfFunc, hdTrans, h1dom, happ, hstep⟩
    have hApprox : IsWfRecApprox (vStageStep V) f := by
      refine ⟨hfFunc, hdTrans, fun z hz ↦ ?_⟩
      have hzV : z ∈ V := trans (dom_mem hfV) hz
      have hfzV : apply f z ∈ V := apply_mem hfV hzV
      ext y
      rw [mem_vStageStep (restrict_mem hfV hzV)]
      constructor
      · intro hy
        have hyV : y ∈ V := trans hfzV hy
        obtain ⟨w, hwz, hyw⟩ := (hstep z hz y hyV).mp hy
        have hwdom : w ∈ dom f := hdTrans.mem_trans hwz hz
        exact ⟨hyV, apply f w,
          mem_ran.mpr ⟨w, mem_restrict.mpr
            ⟨pair_apply_mem hfFunc hwdom, w, hwz, apply f w, rfl⟩⟩,
          hyw⟩
      · rintro ⟨hyV, v, hv, hyv⟩
        obtain ⟨w, hwv⟩ := mem_ran.mp hv
        obtain ⟨hwf, w', hw'z, _, hp⟩ := mem_restrict.mp hwv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have heq : v = apply f w := (apply_eq_of_mem hfFunc hwf).symm
        exact (hstep z hz y hyV).mpr ⟨w, hw'z, heq ▸ hyv⟩
    exact happ.symm.trans (hApprox.apply_eq h1dom)
  · intro he
    obtain ⟨f, hfV, hApprox, h1dom⟩ :=
      exists_wfRecApprox_mem (fun _ _ _ hr ↦ vStageStep_mem hr) definable3_vStageStep (hρ 1)
    refine ⟨f, hfV, hApprox.1, hApprox.2.1, h1dom,
      (hApprox.apply_eq h1dom).trans he.symm, fun z hz y hyV ↦ ?_⟩
    have hzV : z ∈ V := trans (dom_mem hfV) hz
    rw [hApprox.2.2 z hz, mem_vStageStep (restrict_mem hfV hzV)]
    constructor
    · rintro ⟨_, v, hv, hyv⟩
      obtain ⟨w, hwv⟩ := mem_ran.mp hv
      obtain ⟨hwf, w', hw'z, u, hp⟩ := mem_restrict.mp hwv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨w, hw'z, (apply_eq_of_mem hApprox.1 hwf) ▸ hyv⟩
    · rintro ⟨w, hwz, hyw⟩
      have hwdom : w ∈ dom f := hApprox.2.1.mem_trans hwz hz
      exact ⟨hyV, apply f w,
        mem_ran.mpr ⟨w, mem_restrict.mpr
          ⟨pair_apply_mem hApprox.1 hwdom, w, hwz, apply f w, rfl⟩⟩,
        hyw⟩

/-- `CaptureFormula.Term` constructor for `vStageIn`. -/
@[zf_term]
theorem term_vStageIn
    {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) : Term fun V _ ρ ↦ vStageIn V (t V ρ) :=
  ⟨fun V _ ρ hρ ↦ vStageIn_mem (ht.mem V ρ hρ),
    app₂ (R := fun V _ a b ↦ a = vStageIn V b) u_vStageIn_eq (.var 0) ht.shift⟩

/-- `ρ 0 ∈ heredCardLtIn V (ρ 1)` is `Uniform` (valid whenever `ρ 1` is a cardinal in `V`). -/
theorem u_mem_heredCardLtIn_of_isCardinalIn :
    Uniform.{u} fun V _ ρ ↦
      IsCardinalIn V (ρ 1) ∧ ρ 0 ∈ heredCardLtIn V (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      IsCardinalIn V (ρ 1) ∧ ∃ κ ∈ ρ 1, HasInjectionIn V (tc (ρ 0)) κ :=
    (app₁ u_isCardinalIn (.var 1)).and
      (bex (.var 1) (app₂ has_injection (term_tc (.var 1)) (.var 0)))
  exact h.of_iff fun V _ ρ hρ ↦
    and_congr_right fun hCard ↦
      ⟨fun hx ↦ (mem_heredCardLtIn (hρ 1) hCard).mpr ⟨hρ 0, hx⟩,
       fun hx ↦ ((mem_heredCardLtIn (hρ 1) hCard).mp hx).2⟩

/-- `ρ 0 ∈ heredCardLtIn V (ρ 1)` is `Uniform` for all sets in `V`. -/
@[zf_formula]
theorem u_mem_heredCardLtIn :
    Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ heredCardLtIn V (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 0 ∈ vStageIn V (ρ 1) ∧ ∃ κ ∈ ρ 1, HasInjectionIn V (tc (ρ 0)) κ :=
    (mem (.var 0) (term_vStageIn (.var 1))).and
      (bex (.var 1) (app₂ has_injection (term_tc (.var 1)) (.var 0)))
  exact h.of_iff fun _ _ _ _ ↦ by simp only [heredCardLtIn, ZFSet.mem_sep]

/-- `ρ 0 = heredCardLtIn V (ρ 1)` is `Uniform`. -/
@[zf_formula]
theorem u_heredCardLtIn_eq :
    Uniform.{u} fun V _ ρ ↦ ρ 0 = heredCardLtIn V (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ x ∈ ρ 0, x ∈ heredCardLtIn V (ρ 1)) ∧
        ∀ x ∈ vStageIn V (ρ 1), x ∈ heredCardLtIn V (ρ 1) → x ∈ ρ 0 :=
    (ball (.var 0)
        (app₂ (R := fun V _ a b ↦ a ∈ heredCardLtIn V b)
          u_mem_heredCardLtIn (.var 0) (.var 2))).and
      (ball (term_vStageIn (.var 1))
        (imp
          (app₂ (R := fun V _ a b ↦ a ∈ heredCardLtIn V b)
            u_mem_heredCardLtIn (.var 0) (.var 2))
          (mem (.var 0) (.var 1))))
  refine h.of_iff fun _ _ ρ _ ↦ ?_
  constructor
  · rintro ⟨h1, h2⟩
    ext x
    refine ⟨h1 x, fun hx ↦ h2 x (ZFSet.mem_sep.mp hx).1 hx⟩
  · intro he; rw [he]
    exact ⟨fun _ hx ↦ hx, fun _ _ hx ↦ hx⟩

/-- `CaptureFormula.Term` constructor for internal `H(θ)^V` (`heredCardLtIn`). -/
@[zf_term]
theorem term_heredCardLtIn
    {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) : Term fun V _ ρ ↦ heredCardLtIn V (t V ρ) :=
  ⟨fun V _ ρ hρ ↦ heredCardLtIn_mem (ht.mem V ρ hρ),
    app₂ (R := fun V _ a b ↦ a = heredCardLtIn V b) u_heredCardLtIn_eq (.var 0) ht.shift⟩

/-! ### 4. Relational forcing predicates and `DefinablePred` wrappers -/

/-- Relational form of `ForcingPoset.IsDense`: every `p ∈ P` has an extension `q ∈ D`. -/
def IsDenseRel (P le D : ZFSet.{u}) : Prop :=
  ∀ p ∈ P, ∃ q ∈ D, ZFSet.pair q p ∈ le

/-- Relational form of `ForcingPoset.IsAntichain`: `A ⊆ P` with pairwise incompatible elements. -/
def IsAntichainRel (P le A : ZFSet.{u}) : Prop :=
  A ⊆ P ∧ ∀ p ∈ A, ∀ q ∈ A, p ≠ q →
    ¬ ∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le

/-- Relational form of `ForcingPoset.IsMaxAntichain`. -/
def IsMaxAntichainRel (P le A : ZFSet.{u}) : Prop :=
  IsAntichainRel P le A ∧
    ∀ p ∈ P, ∃ q ∈ A, ∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le

/-- Relational form of `HasCCC`: every antichain in `V` is countable in `V`. -/
def HasCCCRel (V : Set ZFSet.{u}) (P le : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, IsAntichainRel P le A → IsCountableIn V A

/-- Bridge between `IsDenseRel` and `ForcingPoset.IsDense`. -/
theorem isDenseRel_iff_isDense {V : Set ZFSet.{u}} [TransitiveModel V]
    (Q : ForcingPoset V) (D : ZFSet.{u}) :
    IsDenseRel Q.P Q.le D ↔ Q.IsDense D := Iff.rfl

/-- Bridge between `IsAntichainRel` and `ForcingPoset.IsAntichain`. -/
theorem isAntichainRel_iff_isAntichain {V : Set ZFSet.{u}} [TransitiveModel V]
    (Q : ForcingPoset V) (A : ZFSet.{u}) :
    IsAntichainRel Q.P Q.le A ↔ Q.IsAntichain A := Iff.rfl

/-- Bridge between `IsMaxAntichainRel` and `ForcingPoset.IsMaxAntichain`. -/
theorem isMaxAntichainRel_iff_isMaxAntichain {V : Set ZFSet.{u}} [TransitiveModel V]
    (Q : ForcingPoset V) (A : ZFSet.{u}) :
    IsMaxAntichainRel Q.P Q.le A ↔ Q.IsMaxAntichain A := Iff.rfl

/-- Bridge between `HasCCCRel` and `HasCCC`. -/
theorem hasCCCRel_iff_hasCCC {V : Set ZFSet.{u}} [TransitiveModel V]
    (Q : ForcingPoset V) :
    HasCCCRel V Q.P Q.le ↔ HasCCC V Q := Iff.rfl

/-- `IsDenseRel (ρ p) (ρ le) (ρ d)` is `PureDelta0`. -/
@[zf_formula]
theorem d0_isDenseRel (p le d : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsDenseRel (ρ p) (ρ le) (ρ d)) := by
  refine (PureDelta0.ball p (PureDelta0.bex (d + 1)
    (PureDelta0.pair_mem 0 1 (le + 2)))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsDenseRel]

/-- `IsDenseRel (ρ 0) (ρ 1) (ρ 2)` is `Uniform`. -/
@[zf_formula]
theorem u_isDenseRel :
    Uniform.{u} fun _ _ ρ ↦ IsDenseRel (ρ 0) (ρ 1) (ρ 2) :=
  pureDelta0_toUniform (d0_isDenseRel 0 1 2)

/-- `IsAntichainRel (ρ p) (ρ le) (ρ a)` is `PureDelta0`. -/
@[zf_formula]
theorem d0_isAntichainRel (p le a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsAntichainRel (ρ p) (ρ le) (ρ a)) := by
  refine ((PureDelta0.subset a p).and
    (PureDelta0.ball a (PureDelta0.ball (a + 1)
      ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex (p + 2)
          ((PureDelta0.pair_mem 0 2 (le + 3)).and
            (PureDelta0.pair_mem 0 1 (le + 3)))).not)))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsAntichainRel]

/-- `IsAntichainRel (ρ 0) (ρ 1) (ρ 2)` is `Uniform`. -/
@[zf_formula]
theorem u_isAntichainRel :
    Uniform.{u} fun _ _ ρ ↦ IsAntichainRel (ρ 0) (ρ 1) (ρ 2) :=
  pureDelta0_toUniform (d0_isAntichainRel 0 1 2)

/-- `IsMaxAntichainRel (ρ p) (ρ le) (ρ a)` is `PureDelta0`. -/
@[zf_formula]
theorem d0_isMaxAntichainRel (p le a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsMaxAntichainRel (ρ p) (ρ le) (ρ a)) := by
  refine ((d0_isAntichainRel p le a).and
    (PureDelta0.ball p (PureDelta0.bex (a + 1) (PureDelta0.bex (p + 2)
      ((PureDelta0.pair_mem 0 2 (le + 3)).and
        (PureDelta0.pair_mem 0 1 (le + 3))))))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsMaxAntichainRel]

/-- `IsMaxAntichainRel (ρ 0) (ρ 1) (ρ 2)` is `Uniform`. -/
@[zf_formula]
theorem u_isMaxAntichainRel :
    Uniform.{u} fun _ _ ρ ↦ IsMaxAntichainRel (ρ 0) (ρ 1) (ρ 2) :=
  pureDelta0_toUniform (d0_isMaxAntichainRel 0 1 2)

/-- `HasCCCRel V (ρ 0) (ρ 1)` is `Uniform`. -/
@[zf_formula]
theorem u_hasCCCRel :
    Uniform.{u} fun V _ ρ ↦ HasCCCRel V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∀ A ∈ V, IsAntichainRel (ρ 0) (ρ 1) A → IsCountableIn V A :=
    all (imp (app₃ u_isAntichainRel (.var 1) (.var 2) (.var 0))
      (app₁ u_isCountableIn (.var 0)))
  exact h.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- `IsNameSet (ρ p) (ρ s)` is `PureDelta0`. -/
@[zf_formula]
theorem d0_isNameSet (p s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsNameSet (ρ p) (ρ s)) := by
  refine (PureDelta0.ball s (PureDelta0.ball 0
    (PureDelta0.bex (s + 2) (PureDelta0.bex (p + 3)
      (PureDelta0.isPair 1 0 2))))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsNameSet]

/-- `IsNameSet (ρ 0) (ρ 1)` is `Uniform`. -/
@[zf_formula]
theorem u_isNameSet : Uniform.{u} fun _ _ ρ ↦ IsNameSet (ρ 0) (ρ 1) :=
  pureDelta0_toUniform (d0_isNameSet 0 1)

/-- `IsName (ρ 0) (ρ 1)` is `Uniform` (via the `Σ₁` witness `IsNameSet`). -/
@[zf_formula]
theorem u_isName : Uniform.{u} fun _ _ ρ ↦ IsName (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∃ S ∈ V, ρ 1 ∈ S ∧ IsNameSet (ρ 0) S :=
    ex ((mem (.var 2) (.var 0)).and (app₂ u_isNameSet (.var 1) (.var 0)))
  refine h.of_iff fun _ _ ρ hρ ↦ ?_
  exact ⟨fun ⟨_, _, h1S, hS⟩ ↦ hS.isName h1S,
    fun hN ↦ hN.exists_nameSet_mem (hρ 0) (hρ 1)⟩

/-- `Q.IsDense` is `Definable1 V` for any fixed `Q : ForcingPoset V`. -/
theorem definable1_isDense {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    Definable1 V Q.IsDense :=
  (((uniform_toDefinablePred u_isDenseRel V).spec Q.P_mem).spec Q.le_mem).of_iff
    fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact isDenseRel_iff_isDense Q _

/-- `Q.IsAntichain` is `Definable1 V` for any fixed `Q : ForcingPoset V`. -/
theorem definable1_isAntichain {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    Definable1 V Q.IsAntichain :=
  (((uniform_toDefinablePred u_isAntichainRel V).spec Q.P_mem).spec Q.le_mem).of_iff
    fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact isAntichainRel_iff_isAntichain Q _

/-- `Q.IsMaxAntichain` is `Definable1 V` for any fixed `Q : ForcingPoset V`. -/
theorem definable1_isMaxAntichain {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    Definable1 V Q.IsMaxAntichain :=
  (((uniform_toDefinablePred u_isMaxAntichainRel V).spec Q.P_mem).spec Q.le_mem).of_iff
    fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact isMaxAntichainRel_iff_isMaxAntichain Q _

/-- `HasCCC V Q` is definable (0-ary) in `V` for any fixed `Q : ForcingPoset V`. -/
theorem definable_hasCCC_of_poset {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) :
    DefinablePred V fun _ ↦ HasCCC V Q :=
  (((uniform_toDefinablePred u_hasCCCRel V).spec Q.P_mem).spec Q.le_mem).of_iff
    fun _ _ ↦ hasCCCRel_iff_hasCCC Q

/-! ### 5. One-line regression checks -/

namespace HThetaTests

/-- `PureFormula` synthesizes `IsRegularCardinalIn` in one line. -/
theorem test_pf_isRegularCardinalIn :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ IsRegularCardinalIn T (ρ 0)) := by
  pure_formula

/-- `uform_auto` synthesizes `Term` composition of `cardIn`, `heredCardLtIn`, and `tc`
in one line via cross-module `@[zf_term]` lookup. -/
theorem test_term_cardIn_hered_tc :
    Term.{u} fun V _ ρ ↦ cardIn V (heredCardLtIn V (tc (ρ 0))) := by
  uform_auto

/-- `uform_auto` synthesizes `IsRegularCardinalIn` and `mem_heredCardLtIn` in one line. -/
theorem test_u_regular_hered :
    Uniform.{u} fun V _ ρ ↦
      IsRegularCardinalIn V (ρ 1) ∧ ρ 0 ∈ heredCardLtIn V (ρ 1) := by
  uform_auto

/-- `uform_auto` synthesizes `IsRegularCardinalIn` and `HasCCCRel` in one line. -/
theorem test_u_regular_and_ccc :
    Uniform.{u} fun V _ ρ ↦ IsRegularCardinalIn V (ρ 0) ∧ HasCCCRel V (ρ 1) (ρ 2) := by
  uform_auto

/-- `uform_auto` synthesizes `HasCCCRel` and `IsName` together in one line. -/
theorem test_u_ccc_and_name :
    Uniform.{u} fun V _ ρ ↦ HasCCCRel V (ρ 0) (ρ 1) ∧ IsName (ρ 0) (ρ 2) := by
  uform_auto

/-- `zf_sentence` synthesizes a closed sentence mentioning `CHIn`, `IsRegularCardinalIn`,
`heredCardLtIn`, `tc`, and `HasCCCRel` in one line. -/
theorem test_sentence_regular_ccc :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ V) →
        (Realize V φ ρ ↔
          CHIn V ∧ ∃ θ ∈ V, IsRegularCardinalIn V θ ∧
            ∃ x ∈ heredCardLtIn V θ, x = tc x ∧
            ∃ P ∈ V, ∃ le ∈ V, HasCCCRel V P le) := by
  zf_sentence

end HThetaTests

end TopologyByExample.Forcing.FormulaMeta
