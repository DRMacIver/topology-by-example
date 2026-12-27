/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Injections, surjections and bijections in a model

`HasInjectionIn M a b` says that a function in the transitive model `M` maps `a` injectively into
`b`; there are similar notions for surjections and bijections. The file treats identity,
composition, inverse and restriction, gets injections from surjections with the axiom of choice and
conversely, and proves Cantor's theorem in the model.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula TransitiveModel PureDelta0

/-! ### Injections, Surjections, and Bijections -/

/-- `f` is an injection from `a` into `b`. -/
def IsInjection (a b f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc a b f ∧
    ∀ x₁ ∈ a, ∀ x₂ ∈ a, ∀ y ∈ b, ZFSet.pair x₁ y ∈ f → ZFSet.pair x₂ y ∈ f → x₁ = x₂

/-- `f` is a surjection from `a` onto `b`. -/
def IsSurjection (a b f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc a b f ∧ ∀ y ∈ b, ∃ x ∈ a, ZFSet.pair x y ∈ f

/-- `f` is a bijection from `a` onto `b`. -/
def IsBijection (a b f : ZFSet.{u}) : Prop :=
  IsInjection a b f ∧ IsSurjection a b f

/-- There exists an injection from `a` into `b` belonging to `M`. -/
def HasInjectionIn (M : Set ZFSet.{u}) (a b : ZFSet.{u}) : Prop :=
  ∃ f ∈ M, IsInjection a b f

/-- There exists a surjection from `a` onto `b` belonging to `M`. -/
def HasSurjectionIn (M : Set ZFSet.{u}) (a b : ZFSet.{u}) : Prop :=
  ∃ f ∈ M, IsSurjection a b f

/-- There exists a bijection from `a` onto `b` belonging to `M`. -/
def HasBijectionIn (M : Set ZFSet.{u}) (a b : ZFSet.{u}) : Prop :=
  ∃ f ∈ M, IsBijection a b f

theorem IsInjection.apply_inj {a b f : ZFSet.{u}} (hf : IsInjection a b f)
    {x₁ x₂ : ZFSet.{u}} (hx₁ : x₁ ∈ a) (hx₂ : x₂ ∈ a)
    (heq : apply f x₁ = apply f x₂) : x₁ = x₂ := by
  have hfn := isFunction_of_isFunc hf.1
  have hdom := dom_eq_of_isFunc hf.1
  have hp₁ : ZFSet.pair x₁ (apply f x₁) ∈ f := pair_apply_mem hfn (hdom ▸ hx₁)
  have hp₂ : ZFSet.pair x₂ (apply f x₁) ∈ f := heq ▸ pair_apply_mem hfn (hdom ▸ hx₂)
  have hyb : apply f x₁ ∈ b := (ZFSet.pair_mem_prod.mp (hf.1.1 hp₁)).2
  exact hf.2 x₁ hx₁ x₂ hx₂ (apply f x₁) hyb hp₁ hp₂

theorem isInjection_of_apply_inj {a b f : ZFSet.{u}} (hf : ZFSet.IsFunc a b f)
    (hinj : ∀ x₁ ∈ a, ∀ x₂ ∈ a, apply f x₁ = apply f x₂ → x₁ = x₂) :
    IsInjection a b f := by
  refine ⟨hf, fun x₁ hx₁ x₂ hx₂ y _ h₁ h₂ => ?_⟩
  have hfn := isFunction_of_isFunc hf
  exact hinj x₁ hx₁ x₂ hx₂ ((apply_eq_of_mem hfn h₁).trans (apply_eq_of_mem hfn h₂).symm)

theorem apply_mem_codomain {a b f x : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) (hx : x ∈ a) :
    apply f x ∈ b := by
  have hfn := isFunction_of_isFunc hf
  have hp : ZFSet.pair x (apply f x) ∈ f := pair_apply_mem hfn ((dom_eq_of_isFunc hf).symm ▸ hx)
  exact (ZFSet.pair_mem_prod.mp (hf.1 hp)).2

/-! ### `Δ₀` Definability of `IsInjection`, `IsSurjection`, `IsBijection` -/

namespace Delta0Pred

variable {M : Set ZFSet.{u}}

theorem isInjection (hM : IsTransitiveClass M) (hne : M.Nonempty) (a b f : ℕ) :
    Delta0Pred M (fun ρ => IsInjection (ρ a) (ρ b) (ρ f)) := by
  have h2 : Delta0Pred M (fun ρ =>
      ∀ x₁ ∈ ρ a, ∀ x₂ ∈ ρ a, ∀ y ∈ ρ b,
        ZFSet.pair x₁ y ∈ ρ f → ZFSet.pair x₂ y ∈ ρ f → x₁ = x₂) :=
    ball hM a (ball hM (a + 1) (ball hM (b + 2)
      ((pair_mem hM hne 2 0 (f + 3)).imp
        ((pair_mem hM hne 1 0 (f + 3)).imp (eq hne 2 1)))))
  exact (isFunc hM hne a b f).and h2

theorem isSurjection (hM : IsTransitiveClass M) (hne : M.Nonempty) (a b f : ℕ) :
    Delta0Pred M (fun ρ => IsSurjection (ρ a) (ρ b) (ρ f)) := by
  have h2 : Delta0Pred M (fun ρ => ∀ y ∈ ρ b, ∃ x ∈ ρ a, ZFSet.pair x y ∈ ρ f) :=
    ball hM b (bex hM (a + 1) (pair_mem hM hne 0 1 (f + 2)))
  exact (isFunc hM hne a b f).and h2

theorem isBijection (hM : IsTransitiveClass M) (hne : M.Nonempty) (a b f : ℕ) :
    Delta0Pred M (fun ρ => IsBijection (ρ a) (ρ b) (ρ f)) :=
  (isInjection hM hne a b f).and (isSurjection hM hne a b f)

end Delta0Pred

/-! ### Basic Operations on Functions in `TransitiveModel M` -/

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The identity function on `a` (as a set of pairs). -/
def idFunc (a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ a, p = ZFSet.pair x x) (ZFSet.prod a a)

theorem pair_mem_idFunc {a x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ idFunc a ↔ x ∈ a ∧ x = y := by
  unfold idFunc
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hx, _⟩, z, _, hpair⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨hx, rfl⟩
  · rintro ⟨hx, rfl⟩
    exact ⟨⟨hx, hx⟩, x, hx, rfl⟩

theorem idFunc_mem {a : ZFSet.{u}} (ha : a ∈ M) : idFunc a ∈ M := by
  unfold idFunc
  have hP : Definable1 M (fun p => ∃ x ∈ a, p = ZFSet.pair x x) :=
    (Delta0Pred.bex_const TransitiveModel.trans ha
      (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 0 0 1)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem ha ha)

theorem isBijection_idFunc (a : ZFSet.{u}) : IsBijection a a (idFunc a) := by
  have hfunc : ZFSet.IsFunc a a (idFunc a) := by
    refine ⟨ZFSet.sep_subset, fun x hx => ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩, fun y hy => ?_⟩⟩
    exact (pair_mem_idFunc.mp hy).2.symm
  refine ⟨⟨hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩, hfunc, fun y hy => ⟨y, hy, ?_⟩⟩
  · exact (pair_mem_idFunc.mp h₁).2.trans (pair_mem_idFunc.mp h₂).2.symm
  · exact pair_mem_idFunc.mpr ⟨hy, rfl⟩

theorem apply_idFunc {a x : ZFSet.{u}} (hx : x ∈ a) : apply (idFunc a) x = x :=
  apply_eq_of_mem (isFunction_of_isFunc (isBijection_idFunc a).1.1) (pair_mem_idFunc.mpr ⟨hx, rfl⟩)

/-- Inclusion function of a subset `a ⊆ b` into `b`. -/
theorem hasInjectionIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hsub : a ⊆ b) :
    HasInjectionIn M a b := by
  refine ⟨idFunc a, idFunc_mem ha, ?_⟩
  have hfunc : ZFSet.IsFunc a b (idFunc a) := by
    refine ⟨fun p hp => ?_, fun x hx => ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩, fun y hy => ?_⟩⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hsub hy⟩
    · exact (pair_mem_idFunc.mp hy).2.symm
  exact ⟨hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ =>
    (pair_mem_idFunc.mp h₁).2.trans (pair_mem_idFunc.mp h₂).2.symm⟩

theorem hasBijectionIn_refl {a : ZFSet.{u}} (ha : a ∈ M) : HasBijectionIn M a a :=
  ⟨idFunc a, idFunc_mem ha, isBijection_idFunc a⟩

theorem hasInjectionIn_refl {a : ZFSet.{u}} (ha : a ∈ M) : HasInjectionIn M a a :=
  ⟨idFunc a, idFunc_mem ha, (isBijection_idFunc a).1⟩

theorem hasSurjectionIn_refl {a : ZFSet.{u}} (ha : a ∈ M) : HasSurjectionIn M a a :=
  ⟨idFunc a, idFunc_mem ha, (isBijection_idFunc a).2⟩

/-- Composition `g ∘ f` of two relations/functions `f : a → b` and `g : b → c`. -/
def compFunc (a b c f g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, ∃ z ∈ c,
    p = ZFSet.pair x z ∧ ZFSet.pair x y ∈ f ∧ ZFSet.pair y z ∈ g) (ZFSet.prod a c)

theorem pair_mem_compFunc {a b c f g x z : ZFSet.{u}} :
    ZFSet.pair x z ∈ compFunc a b c f g ↔
      x ∈ a ∧ z ∈ c ∧ ∃ y ∈ b, ZFSet.pair x y ∈ f ∧ ZFSet.pair y z ∈ g := by
  unfold compFunc
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hx, hz⟩, x', _, y, hy, z', _, hpair, hxy, hyz⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨hx, hz, y, hy, hxy, hyz⟩
  · rintro ⟨hx, hz, y, hy, hxy, hyz⟩
    exact ⟨⟨hx, hz⟩, x, hx, y, hy, z, hz, rfl, hxy, hyz⟩

theorem compFunc_mem {a b c f g : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (hf : f ∈ M) (hg : g ∈ M) :
    compFunc a b c f g ∈ M := by
  unfold compFunc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun p => ∃ x ∈ a, ∃ y ∈ b, ∃ z ∈ c,
      p = ZFSet.pair x z ∧ ZFSet.pair x y ∈ f ∧ ZFSet.pair y z ∈ g) :=
    (Delta0Pred.bex_const hTrans ha
      (Delta0Pred.bex_const hTrans hb
        (Delta0Pred.bex_const hTrans hc
          ((Delta0Pred.isPair hTrans hNe 2 0 3).and
            ((Delta0Pred.pair_mem_const hTrans hNe hf 2 1).and
              (Delta0Pred.pair_mem_const hTrans hNe hg 1 0)))))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem ha hc)

theorem isFunc_compFunc {a b c f g : ZFSet.{u}}
    (hf : ZFSet.IsFunc a b f) (hg : ZFSet.IsFunc b c g) :
    ZFSet.IsFunc a c (compFunc a b c f g) := by
  refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
  obtain ⟨y, hxy, hyuniq⟩ := hf.2 x hx
  have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hf.1 hxy)).2
  obtain ⟨z, hyz, hzuniq⟩ := hg.2 y hyb
  have hzc : z ∈ c := (ZFSet.pair_mem_prod.mp (hg.1 hyz)).2
  refine ⟨z, pair_mem_compFunc.mpr ⟨hx, hzc, y, hyb, hxy, hyz⟩, fun z' hz' => ?_⟩
  obtain ⟨_, _, y', _, hxy', hy'z'⟩ := pair_mem_compFunc.mp hz'
  rw [hyuniq y' hxy'] at hy'z'
  exact hzuniq z' hy'z'

theorem hasInjectionIn_trans {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M)
    (h₁ : HasInjectionIn M a b) (h₂ : HasInjectionIn M b c) :
    HasInjectionIn M a c := by
  obtain ⟨f, hfM, hf⟩ := h₁
  obtain ⟨g, hgM, hg⟩ := h₂
  refine ⟨compFunc a b c f g, compFunc_mem ha hb hc hfM hgM, isFunc_compFunc hf.1 hg.1, ?_⟩
  intro x₁ hx₁ x₂ hx₂ z hzc h₁' h₂'
  obtain ⟨_, _, y₁, hy₁, hxy₁, hyz₁⟩ := pair_mem_compFunc.mp h₁'
  obtain ⟨_, _, y₂, hy₂, hxy₂, hyz₂⟩ := pair_mem_compFunc.mp h₂'
  have hy : y₁ = y₂ := hg.2 y₁ hy₁ y₂ hy₂ z hzc hyz₁ hyz₂
  exact hf.2 x₁ hx₁ x₂ hx₂ y₁ hy₁ hxy₁ (hy ▸ hxy₂)

theorem hasSurjectionIn_trans {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M)
    (h₁ : HasSurjectionIn M a b) (h₂ : HasSurjectionIn M b c) :
    HasSurjectionIn M a c := by
  obtain ⟨f, hfM, hf⟩ := h₁
  obtain ⟨g, hgM, hg⟩ := h₂
  refine ⟨compFunc a b c f g, compFunc_mem ha hb hc hfM hgM, isFunc_compFunc hf.1 hg.1, ?_⟩
  intro z hzc
  obtain ⟨y, hyb, hyz⟩ := hg.2 z hzc
  obtain ⟨x, hxa, hxy⟩ := hf.2 y hyb
  exact ⟨x, hxa, pair_mem_compFunc.mpr ⟨hxa, hzc, y, hyb, hxy, hyz⟩⟩

theorem hasBijectionIn_trans {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M)
    (h₁ : HasBijectionIn M a b) (h₂ : HasBijectionIn M b c) :
    HasBijectionIn M a c := by
  obtain ⟨f, hfM, hfI, hfS⟩ := h₁
  obtain ⟨g, hgM, hgI, hgS⟩ := h₂
  refine ⟨compFunc a b c f g, compFunc_mem ha hb hc hfM hgM, ?_, ?_⟩
  · refine ⟨isFunc_compFunc hfI.1 hgI.1, fun x₁ hx₁ x₂ hx₂ z hzc h₁' h₂' => ?_⟩
    obtain ⟨_, _, y₁, hy₁, hxy₁, hyz₁⟩ := pair_mem_compFunc.mp h₁'
    obtain ⟨_, _, y₂, hy₂, hxy₂, hyz₂⟩ := pair_mem_compFunc.mp h₂'
    have hy : y₁ = y₂ := hgI.2 y₁ hy₁ y₂ hy₂ z hzc hyz₁ hyz₂
    exact hfI.2 x₁ hx₁ x₂ hx₂ y₁ hy₁ hxy₁ (hy ▸ hxy₂)
  · refine ⟨isFunc_compFunc hfI.1 hgI.1, fun z hzc => ?_⟩
    obtain ⟨y, hyb, hyz⟩ := hgS.2 z hzc
    obtain ⟨x, hxa, hxy⟩ := hfS.2 y hyb
    exact ⟨x, hxa, pair_mem_compFunc.mpr ⟨hxa, hzc, y, hyb, hxy, hyz⟩⟩

/-- Converse relation `f⁻¹ = { (y, x) | (x, y) ∈ f }`. -/
def invFunc (a b f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, p = ZFSet.pair y x ∧ ZFSet.pair x y ∈ f)
    (ZFSet.prod b a)

theorem pair_mem_invFunc {a b f y x : ZFSet.{u}} :
    ZFSet.pair y x ∈ invFunc a b f ↔ x ∈ a ∧ y ∈ b ∧ ZFSet.pair x y ∈ f := by
  unfold invFunc
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hy, hx⟩, x', _, y', _, hpair, hxy⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨hx, hy, hxy⟩
  · rintro ⟨hx, hy, hxy⟩
    exact ⟨⟨hy, hx⟩, x, hx, y, hy, rfl, hxy⟩

theorem invFunc_mem {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hf : f ∈ M) :
    invFunc a b f ∈ M := by
  unfold invFunc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun p =>
      ∃ x ∈ a, ∃ y ∈ b, p = ZFSet.pair y x ∧ ZFSet.pair x y ∈ f) :=
    (Delta0Pred.bex_const hTrans ha
      (Delta0Pred.bex_const hTrans hb
        ((Delta0Pred.isPair hTrans hNe 0 1 2).and
          (Delta0Pred.pair_mem_const hTrans hNe hf 1 0)))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hb ha)

theorem hasBijectionIn_symm {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (h : HasBijectionIn M a b) : HasBijectionIn M b a := by
  obtain ⟨f, hfM, hfI, hfS⟩ := h
  refine ⟨invFunc a b f, invFunc_mem ha hb hfM, ?_, ?_⟩
  · have hfunc : ZFSet.IsFunc b a (invFunc a b f) := by
      refine ⟨ZFSet.sep_subset, fun y hy => ?_⟩
      obtain ⟨x, hx, hxy⟩ := hfS.2 y hy
      refine ⟨x, pair_mem_invFunc.mpr ⟨hx, hy, hxy⟩, fun x' hx' => ?_⟩
      obtain ⟨hx', _, hx'y⟩ := pair_mem_invFunc.mp hx'
      exact hfI.2 x' hx' x hx y hy hx'y hxy
    refine ⟨hfunc, fun y₁ hy₁ y₂ hy₂ x hx h₁ h₂ => ?_⟩
    have h1 := (pair_mem_invFunc.mp h₁).2.2
    have h2 := (pair_mem_invFunc.mp h₂).2.2
    have hfn := isFunction_of_isFunc hfI.1
    exact hfn.2 x y₁ y₂ h1 h2
  · have hfunc : ZFSet.IsFunc b a (invFunc a b f) := by
      refine ⟨ZFSet.sep_subset, fun y hy => ?_⟩
      obtain ⟨x, hx, hxy⟩ := hfS.2 y hy
      refine ⟨x, pair_mem_invFunc.mpr ⟨hx, hy, hxy⟩, fun x' hx' => ?_⟩
      obtain ⟨hx', _, hx'y⟩ := pair_mem_invFunc.mp hx'
      exact hfI.2 x' hx' x hx y hy hx'y hxy
    refine ⟨hfunc, fun x hx => ?_⟩
    obtain ⟨y, hxy, _⟩ := hfI.1.2 x hx
    have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hfI.1.1 hxy)).2
    exact ⟨y, hyb, pair_mem_invFunc.mpr ⟨hx, hyb, hxy⟩⟩

/-- From an injection `a ↪ b` in `M` with `a` nonempty, build a surjection `b ↠ a` in `M`. -/
theorem hasSurjectionIn_of_hasInjectionIn {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) {a₀ : ZFSet.{u}} (ha₀ : a₀ ∈ a)
    (hinj : HasInjectionIn M a b) : HasSurjectionIn M b a := by
  obtain ⟨f, hfM, hf⟩ := hinj
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have ha₀M : a₀ ∈ M := hTrans ha ha₀
  let g := ZFSet.sep (fun p => ∃ y ∈ b, ∃ x ∈ a, p = ZFSet.pair y x ∧
      (ZFSet.pair x y ∈ f ∨ ((∀ x' ∈ a, ZFSet.pair x' y ∉ f) ∧ x = a₀))) (ZFSet.prod b a)
  have hgM : g ∈ M := by
    have hP : Definable1 M (fun p => ∃ y ∈ b, ∃ x ∈ a, p = ZFSet.pair y x ∧
        (ZFSet.pair x y ∈ f ∨ ((∀ x' ∈ a, ZFSet.pair x' y ∉ f) ∧ x = a₀))) :=
      (Delta0Pred.bex_const hTrans hb
        (Delta0Pred.bex_const hTrans ha
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((Delta0Pred.pair_mem_const hTrans hNe hfM 0 1).or
              ((Delta0Pred.ball_const hTrans ha
                (Delta0Pred.pair_mem_const hTrans hNe hfM 0 2).not).and
                ((Delta0Pred.eq hNe 1 0).spec ha₀M)))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hb ha)
  have hmem : ∀ y x, ZFSet.pair y x ∈ g ↔ y ∈ b ∧ x ∈ a ∧
      (ZFSet.pair x y ∈ f ∨ ((∀ x' ∈ a, ZFSet.pair x' y ∉ f) ∧ x = a₀)) := by
    intro y x
    simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hy, hx⟩, y', _, x', _, hpair, hor⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨hy, hx, hor⟩
    · rintro ⟨hy, hx, hor⟩
      exact ⟨⟨hy, hx⟩, y, hy, x, hx, rfl, hor⟩
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun y hy => ?_⟩, fun x hx => ?_⟩
  · by_cases hex : ∃ x ∈ a, ZFSet.pair x y ∈ f
    · obtain ⟨x, hx, hxy⟩ := hex
      refine ⟨x, (hmem y x).mpr ⟨hy, hx, Or.inl hxy⟩, fun x' hx' => ?_⟩
      obtain ⟨_, hx'a, hxy' | ⟨hno, _⟩⟩ := (hmem y x').mp hx'
      · exact hf.2 x' hx'a x hx y hy hxy' hxy
      · exact (hno x hx hxy).elim
    · push Not at hex
      refine ⟨a₀, (hmem y a₀).mpr ⟨hy, ha₀, Or.inr ⟨hex, rfl⟩⟩, fun x' hx' => ?_⟩
      obtain ⟨_, hx'a, hxy' | ⟨_, rfl⟩⟩ := (hmem y x').mp hx'
      · exact (hex x' hx'a hxy').elim
      · rfl
  · obtain ⟨y, hxy, _⟩ := hf.1.2 x hx
    have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hf.1.1 hxy)).2
    exact ⟨y, hyb, (hmem y x).mpr ⟨hyb, hx, Or.inl hxy⟩⟩

/-- From a surjection `b ↠ a` in `M`, build an injection `a ↪ b` in `M` using Choice in `M`. -/
theorem hasInjectionIn_of_hasSurjectionIn {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hsurj : HasSurjectionIn M b a) :
    HasInjectionIn M a b := by
  obtain ⟨f, hfM, hf⟩ := hsurj
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hb
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- For each `x ∈ a`, let `g(x) = e(ξ)` for the least `ξ ∈ γ` with `pair (e ξ) x ∈ f`.
  let g := ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ b, p = ZFSet.pair x y ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧ ZFSet.pair y x ∈ f ∧
        ∀ η ∈ ξ, ∀ y' ∈ b, ZFSet.pair η y' ∈ e → ZFSet.pair y' x ∉ f) (ZFSet.prod a b)
  have hgM : g ∈ M := by
    have hP : Definable1 M (fun p => ∃ x ∈ a, ∃ y ∈ b, p = ZFSet.pair x y ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧ ZFSet.pair y x ∈ f ∧
          ∀ η ∈ ξ, ∀ y' ∈ b, ZFSet.pair η y' ∈ e → ZFSet.pair y' x ∉ f) :=
      (Delta0Pred.bex_const hTrans ha
        (Delta0Pred.bex_const hTrans hb
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.bex_const hTrans hγM
              ((Delta0Pred.pair_mem_const hTrans hNe heM 0 1).and
                ((Delta0Pred.pair_mem_const hTrans hNe hfM 1 2).and
                  (Delta0Pred.ball hTrans 0
                    (Delta0Pred.ball_const hTrans hb
                      ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
                        (Delta0Pred.pair_mem_const hTrans hNe hfM 0 4).not))))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem ha hb)
  have hmem : ∀ x y, ZFSet.pair x y ∈ g ↔ x ∈ a ∧ y ∈ b ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧ ZFSet.pair y x ∈ f ∧
        ∀ η ∈ ξ, ∀ y' ∈ b, ZFSet.pair η y' ∈ e → ZFSet.pair y' x ∉ f := by
    intro x y
    simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hx, hy⟩, x', _, y', _, hpair, hrest⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨hx, hy, hrest⟩
    · rintro ⟨hx, hy, hrest⟩
      exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, hrest⟩
  have hfunc : ZFSet.IsFunc a b g := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    -- Find the least `ξ ∈ γ` such that `∃ y ∈ b, pair ξ y ∈ e ∧ pair y x ∈ f`.
    let S : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ y ∈ b, ZFSet.pair ξ y ∈ e ∧ ZFSet.pair y x ∈ f }
    have hSne : S.Nonempty := by
      obtain ⟨y, hyb, hyx⟩ := hf.2 x hx
      obtain ⟨ξ, hξγ, hξy⟩ := heSurj y hyb
      exact ⟨ξ.rank, ξ, hξγ, rfl, y, hyb, hξy, hyx⟩
    let α₀ := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hα₀ : α₀ ∈ S := WellFounded.min_mem _ S hSne
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, y₀, hy₀b, hξ₀y₀, hy₀x⟩ := hα₀
    have hmin : ∀ η ∈ ξ₀, ∀ y' ∈ b, ZFSet.pair η y' ∈ e → ZFSet.pair y' x ∉ f := by
      intro η hη y' hy'b hηy' hy'x
      have hηγ : η ∈ γ := hγOrd.isTransitive.mem_trans hη hξ₀γ
      have hlt : η.rank < α₀ := hξ₀r ▸ ZFSet.rank_lt_of_mem hη
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hηγ, rfl, y', hy'b, hηy', hy'x⟩ hlt
    refine ⟨y₀, (hmem x y₀).mpr ⟨hx, hy₀b, ξ₀, hξ₀γ, hξ₀y₀, hy₀x, hmin⟩, fun y₁ hy₁ => ?_⟩
    obtain ⟨_, hy₁b, ξ₁, hξ₁γ, hξ₁y₁, hy₁x, hmin₁⟩ := (hmem x y₁).mp hy₁
    have hξeq : ξ₁ = ξ₀ := by
      have hξ₁Ord := hγOrd.mem hξ₁γ
      have hξ₀Ord := hγOrd.mem hξ₀γ
      rcases ZFSet.IsOrdinal.mem_trichotomous hξ₁Ord hξ₀Ord with hlt | heq | hgt
      · exact (hmin ξ₁ hlt y₁ hy₁b hξ₁y₁ hy₁x).elim
      · exact heq
      · exact (hmin₁ ξ₀ hgt y₀ hy₀b hξ₀y₀ hy₀x).elim
    subst hξeq
    exact (isFunction_of_isFunc heFunc).2 ξ₁ y₁ y₀ hξ₁y₁ hξ₀y₀
  refine ⟨g, hgM, hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
  obtain ⟨_, _, _, _, _, hyx₁, _⟩ := (hmem x₁ y).mp h₁
  obtain ⟨_, _, _, _, _, hyx₂, _⟩ := (hmem x₂ y).mp h₂
  exact (isFunction_of_isFunc hf.1).2 y x₁ x₂ hyx₁ hyx₂

/-- **Cantor's Theorem inside `M`**: there is no surjection in `M` from `a` onto `𝒫^M(a)`. -/
theorem not_hasSurjectionIn_powersetIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ¬ HasSurjectionIn M a (TransitiveModel.powersetIn M a) := by
  rintro ⟨f, hfM, hfFunc, hfSurj⟩
  let d := ZFSet.sep
    (fun x => ∀ y ∈ TransitiveModel.powersetIn M a, ZFSet.pair x y ∈ f → x ∉ y) a
  have hPM : TransitiveModel.powersetIn M a ∈ M := TransitiveModel.powersetIn_mem ha
  have hdM : d ∈ M := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M
        (fun x => ∀ y ∈ TransitiveModel.powersetIn M a, ZFSet.pair x y ∈ f → x ∉ y) :=
      (Delta0Pred.ball_const hTrans hPM
        ((Delta0Pred.pair_mem_const hTrans hNe hfM 1 0).imp
          (Delta0Pred.mem hNe 1 0).not)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP ha
  have hdP : d ∈ TransitiveModel.powersetIn M a :=
    (TransitiveModel.mem_powersetIn ha).mpr ⟨hdM, ZFSet.sep_subset⟩
  obtain ⟨x, hxa, hxd⟩ := hfSurj d hdP
  have hfn := isFunction_of_isFunc hfFunc
  by_cases h : x ∈ d
  · exact (ZFSet.mem_sep.mp h).2 d hdP hxd h
  · apply h
    refine ZFSet.mem_sep.mpr ⟨hxa, fun y _ hxy => ?_⟩
    rw [hfn.2 x y d hxy hxd]
    exact h

/-- Cartesian product of two injections in `M`: `a ↪ c` and `b ↪ d` give `a × b ↪ c × d`. -/
theorem hasInjectionIn_prod_map {a b c d : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (hd : d ∈ M)
    (hac : HasInjectionIn M a c) (hbd : HasInjectionIn M b d) :
    HasInjectionIn M (ZFSet.prod a b) (ZFSet.prod c d) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨e₁, he₁M, he₁Inj⟩ := hac
  obtain ⟨e₂, he₂M, he₂Inj⟩ := hbd
  have hAB := TransitiveModel.prod_mem ha hb
  have hCD := TransitiveModel.prod_mem hc hd
  let f := ZFSet.sep (fun pr => ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ c, ∃ v ∈ d,
      ZFSet.pair x u ∈ e₁ ∧ ZFSet.pair y v ∈ e₂ ∧
      pr = ZFSet.pair (ZFSet.pair x y) (ZFSet.pair u v))
    (ZFSet.prod (ZFSet.prod a b) (ZFSet.prod c d))
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun pr => ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ c, ∃ v ∈ d,
        ZFSet.pair x u ∈ e₁ ∧ ZFSet.pair y v ∈ e₂ ∧
        ∃ xy ∈ ZFSet.prod a b, xy = ZFSet.pair x y ∧
          ∃ uv ∈ ZFSet.prod c d, uv = ZFSet.pair u v ∧ pr = ZFSet.pair xy uv) :=
      (Delta0Pred.bex_const hTrans ha (Delta0Pred.bex_const hTrans hb
        (Delta0Pred.bex_const hTrans hc (Delta0Pred.bex_const hTrans hd
          ((Delta0Pred.pair_mem_const hTrans hNe he₁M 3 1).and
            ((Delta0Pred.pair_mem_const hTrans hNe he₂M 2 0).and
              (Delta0Pred.bex_const hTrans hAB
                ((Delta0Pred.isPair hTrans hNe 4 3 0).and
                  (Delta0Pred.bex_const hTrans hCD
                    ((Delta0Pred.isPair hTrans hNe 3 2 0).and
                      (Delta0Pred.isPair hTrans hNe 1 0 6))))))))))).toDefinable
    have hP' : Definable1 M (fun pr => ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ c, ∃ v ∈ d,
        ZFSet.pair x u ∈ e₁ ∧ ZFSet.pair y v ∈ e₂ ∧
        pr = ZFSet.pair (ZFSet.pair x y) (ZFSet.pair u v)) :=
      hP.of_iff fun _ _ => exists_congr fun x => and_congr_right fun hx =>
        exists_congr fun y => and_congr_right fun hy =>
          exists_congr fun u => and_congr_right fun hu =>
            exists_congr fun v => and_congr_right fun hv =>
              and_congr_right fun _ => and_congr_right fun _ =>
                ⟨fun ⟨xy, _, hxy, uv, _, huv, hp⟩ => hxy ▸ huv ▸ hp,
                 fun hp => ⟨ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl,
                   ZFSet.pair u v, ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩, rfl, hp⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hAB hCD)
  refine ⟨f, hfM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h1 h2 => ?_⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨u, hxu, huu⟩ := he₁Inj.1.2 x hx
    obtain ⟨v, hyv, huv⟩ := he₂Inj.1.2 y hy
    have hu := (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hxu)).2
    have hv := (ZFSet.pair_mem_prod.mp (he₂Inj.1.1 hyv)).2
    refine ⟨ZFSet.pair u v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hz, ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩⟩, x, hx, y, hy, u, hu, v, hv, hxu, hyv, rfl⟩,
      fun w hw => ?_⟩
    obtain ⟨_, x', _, y', _, u', _, v', _, hxu', hyv', hp⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    rw [hp2, huu u' hxu', huv v' hyv']
  · obtain ⟨_, x1, hx1, y1, hy1, u1, hu1, v1, hv1, hxu1, hyv1, hp1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, x2, hx2, y2, hy2, u2, hu2, v2, hv2, hxu2, hyv2, hp2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, hw1⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, hw2⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hw1.symm.trans hw2)
    rw [he₁Inj.2 x1 hx1 x2 hx2 u1 hu1 hxu1 hxu2,
      he₂Inj.2 y1 hy1 y2 hy2 v1 hv1 hyv1 hyv2]

/-- Injections between old sets remain injections in larger transitive models. -/
theorem HasInjectionIn.in_larger_model {M N : Set ZFSet.{u}} {a b : ZFSet.{u}}
    (h : HasInjectionIn M a b) (hMN : M ⊆ N) : HasInjectionIn N a b := by
  obtain ⟨f, hf, hinj⟩ := h
  exact ⟨f, hMN hf, hinj⟩

/-- If `f : b → a` is a surjection in `M`, then `HasInjectionIn M a b`. -/
theorem hasInjectionIn_of_surjection_in_M {a b f : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hfM : f ∈ M)
    (hfF : ZFSet.IsFunc b a f) (hsurj : ∀ y ∈ a, ∃ x ∈ b, ZFSet.pair x y ∈ f) :
    HasInjectionIn M a b := by
  obtain ⟨θ, hθM, hθOrd, e, heM, heF, heSurj⟩ := TransitiveModel.choice hb
  -- `0=p, 1=θ, 2=e, 3=f, 4=b`:
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ y x, ρ 0 = ZFSet.pair y x ∧
        ∃ ξ ∈ ρ 1, ZFSet.pair ξ x ∈ ρ 2 ∧ ZFSet.pair x y ∈ ρ 3 ∧
          ∀ ξ' ∈ ξ, ∀ x' ∈ ρ 4, ZFSet.pair ξ' x' ∈ ρ 2 → ZFSet.pair x' y ∉ ρ 3) :=
    PureDelta0.bex_pair 0 (PureDelta0.bex 3
      ((PureDelta0.pair_mem 0 1 5).and ((PureDelta0.pair_mem 1 2 6).and
        (PureDelta0.ball 0 (PureDelta0.ball 8
          ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.pair_mem 0 4 8).not))))))
  let g := ZFSet.sep (fun p => ∃ y x, p = ZFSet.pair y x ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ x ∈ e ∧ ZFSet.pair x y ∈ f ∧
        ∀ ξ' ∈ ξ, ∀ x' ∈ b, ZFSet.pair ξ' x' ∈ e → ZFSet.pair x' y ∉ f) (ZFSet.prod a b)
  have hgM : g ∈ M := by
    have hD1 := hRaw.toDefinable1 (M := M) [θ, e, f, b] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable
      (hD1.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem ha hb)
  refine ⟨g, hgM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun y hya => ?_⟩,
    fun y₁ _ y₂ _ x _ h1 h2 => ?_⟩
  · obtain ⟨x₀, hx₀b, hx₀y⟩ := hsurj y hya
    obtain ⟨ξ₀, hξ₀θ, hξ₀x₀⟩ := heSurj x₀ hx₀b
    have hne : { ξ : ZFSet.{u} |
        ξ ∈ θ ∧ ∃ x ∈ b, ZFSet.pair ξ x ∈ e ∧ ZFSet.pair x y ∈ f }.Nonempty :=
      ⟨ξ₀, hξ₀θ, x₀, hx₀b, hξ₀x₀, hx₀y⟩
    let ξ := ZFSet.mem_wf.min _ hne
    obtain ⟨hξθ, x, hxb, hξx, hxy⟩ := ZFSet.mem_wf.min_mem _ hne
    have hmin : ∀ ξ' ∈ ξ, ∀ x' ∈ b, ZFSet.pair ξ' x' ∈ e → ZFSet.pair x' y ∉ f :=
      fun ξ' hξ' x' hx'b hξ'x' h' =>
        ZFSet.mem_wf.not_lt_min
          { ξ : ZFSet.{u} | ξ ∈ θ ∧ ∃ x ∈ b, ZFSet.pair ξ x ∈ e ∧ ZFSet.pair x y ∈ f }
          ⟨hθOrd.isTransitive _ hξθ hξ', x', hx'b, hξ'x', h'⟩ hξ'
    refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hya, hxb⟩, y, x, rfl,
        ξ, hξθ, hξx, hxy, hmin⟩, fun x' hx' => ?_⟩
    obtain ⟨_, _, _, hp, ξ', hξ'θ, hξ'x', hxy', hmin'⟩ := ZFSet.mem_sep.mp hx'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hξeq : ξ = ξ' := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξθ) (hθOrd.mem hξ'θ) with hlt | heq | hgt
      · exact (hmin' ξ hlt x hxb hξx hxy).elim
      · exact heq
      · exact (hmin ξ' hgt x' (ZFSet.pair_mem_prod.mp (hfF.1 hxy')).1 hξ'x' hxy').elim
    exact (isFunction_of_isFunc heF).2 ξ x' x (hξeq ▸ hξ'x') hξx
  · obtain ⟨_, _, _, hp1, _, _, _, hxy1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, _, hxy2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact (isFunction_of_isFunc hfF).2 x y₁ y₂ hxy1 hxy2

/-- The range of an internal function injects into its domain. -/
theorem hasInjectionIn_ran_of_func {s a b : ZFSet.{u}} (ha : a ∈ M)
    (hsM : s ∈ M) (hsFunc : ZFSet.IsFunc a b s) : HasInjectionIn M (ran s) a :=
  hasInjectionIn_of_hasSurjectionIn (ran_mem hsM) ha
    ⟨s, hsM, ⟨fun z hz => by
        obtain ⟨n, hn, p, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hsFunc.2⟩,
        fun p hp => let ⟨n, hnp⟩ := mem_ran.mp hp
          ⟨n, (ZFSet.pair_mem_prod.mp (hsFunc.1 hnp)).1, hnp⟩⟩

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

/-- Injections are given by a formula with bounded quantifiers. -/
theorem PureDelta0.isInjection (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f)) :=
  (isFunc a b f).and (ball a (ball (a + 1) (ball (b + 2)
    ((pair_mem 2 0 (f + 3)).imp ((pair_mem 1 0 (f + 3)).imp (eq 2 1))))))

/-- The restriction of a function to a set is given by a bounded formula. -/
theorem delta0_isRestrict (r q δ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ r ⊆ ρ q ∧ ∀ z ∈ ρ q, z ∈ ρ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ ρ δ) :=
  (PureDelta0.subset r q).and (PureDelta0.ball q ((PureDelta0.mem 0 (r + 1)).iff
    (PureDelta0.bex_pair 0 (PureDelta0.mem 1 (δ + 3)))))

/-- The bounded formula of `delta0_isRestrict` defines the restriction. -/
theorem isRestrict_iff {r q δ : ZFSet.{u}} :
    (r ⊆ q ∧ ∀ z ∈ q, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ δ) ↔ r = restrict q δ := by
  have h (z : ZFSet.{u}) : z ∈ restrict q δ ↔ z ∈ q ∧ ∃ a b, z = ZFSet.pair a b ∧ a ∈ δ := by
    rw [mem_restrict]
    exact and_congr_right fun _ ↦ ⟨fun ⟨a, ha, b, h⟩ ↦ ⟨a, b, h, ha⟩,
      fun ⟨a, b, h, ha⟩ ↦ ⟨a, ha, b, h⟩⟩
  constructor
  · rintro ⟨h1, h2⟩
    ext z
    rw [h]
    exact ⟨fun hz ↦ ⟨h1 hz, (h2 z (h1 hz)).mp hz⟩, fun hz ↦ (h2 z hz.1).mpr hz.2⟩
  · rintro rfl
    exact ⟨fun z hz ↦ ((h z).mp hz).1, fun z hz ↦ (h z).trans (and_iff_right hz)⟩

end TopologyByExample.Forcing
