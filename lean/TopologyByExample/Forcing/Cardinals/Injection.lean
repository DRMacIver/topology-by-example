/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Definability.PurePairs
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Injections, surjections and bijections in a model

`HasInjectionIn M a b` says that a function in the transitive model `M` maps `a` injectively into
`b`; there are similar notions for surjections and bijections. The file treats identity,
composition, inverse and restriction, and proves Cantor's theorem in the model.

By the axiom of choice a definable relation gives an injection of `X` into `Y` if it relates every
member of `X` to some member of `Y` and no member of `Y` to two members of `X`
(`hasInjectionIn_of_selector`). Most injections of the library are given in this way; for example
surjections give injections in the other direction.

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

/-- The existence of an injection in the model is definable. -/
theorem definable_hasInjectionIn {V : Set ZFSet.{u}} [TransitiveZF V] :
    Definable2 V (HasInjectionIn V) := by
  unfold HasInjectionIn IsInjection
  zfdef

/-- The existence of a bijection in the model is definable. -/
theorem definable_hasBijectionIn {V : Set ZFSet.{u}} [TransitiveZF V] :
    Definable2 V (HasBijectionIn V) := by
  unfold HasBijectionIn IsBijection IsInjection IsSurjection
  zfdef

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

variable {M : Set ZFSet.{u}} [TransitiveZF M]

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
    compFunc a b c f g ∈ M :=
  sep_mem_of_definable (by zfdef) (prod_mem ha hc)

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

omit [TransitiveZF M] in
/-- An injection in the model is an injection in every larger model. -/
theorem HasInjectionIn.mono {N : Set ZFSet.{u}} {a b : ZFSet.{u}} (h : HasInjectionIn M a b)
    (hMN : M ⊆ N) : HasInjectionIn N a b :=
  h.imp fun _ h ↦ h.imp_left (hMN ·)

/-- A definable total relation into `Y` which relates no member of `Y` to two members of `X` gives
an injection. -/
theorem WellOrderableIn.injection {X Y : ZFSet.{u}} (hw : WellOrderableIn M Y)
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ M) (hy : Y ∈ M) (hp : Definable2 M P) (h : ∀ x ∈ X, ∃ y ∈ Y, P x y)
    (hi : ∀ x ∈ X, ∀ x' ∈ X, ∀ y ∈ Y, P x y → P x' y → x = x') : HasInjectionIn M X Y := by
  obtain ⟨f, hf, hff, he⟩ := hw.select hx hy hp h
  exact ⟨_, hf, isInjection_of_apply_inj hff fun x hx x' hx' e ↦
    hi x hx x' hx' _ (apply_mem_codomain hff hx) (he x hx) (e ▸ he x' hx')⟩

omit [TransitiveZF M] in
/-- Choose a representative using Choice in the model. -/
theorem hasInjectionIn_of_selector [TransitiveModel M] {X Y : ZFSet.{u}}
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ M) (hy : Y ∈ M) (hp : Definable2 M P) (h : ∀ x ∈ X, ∃ y ∈ Y, P x y)
    (hi : ∀ x ∈ X, ∀ x' ∈ X, ∀ y ∈ Y, P x y → P x' y → x = x') : HasInjectionIn M X Y :=
  (wellOrderableIn hy).injection hx hy hp h hi

/-- An injective definable function gives an internal injection in ZF. -/
theorem hasInjectionIn_of_unique {X Y : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ M) (hy : Y ∈ M) (hp : Definable2 M P) (h : ∀ x ∈ X, ∃ y ∈ Y, P x y)
    (hu : ∀ i ∈ X, ∀ x ∈ Y, ∀ y ∈ Y, P i x → P i y → x = y)
    (hi : ∀ x ∈ X, ∀ x' ∈ X, ∀ y ∈ Y, P x y → P x' y → x = x') : HasInjectionIn M X Y := by
  obtain ⟨f, hf, hff, he⟩ := exists_graph_of_definable hx hy hp h hu
  exact ⟨_, hf, isInjection_of_apply_inj hff fun x hx x' hx' e ↦
    hi x hx x' hx' _ (apply_mem_codomain hff hx) (he x hx) (e ▸ he x' hx')⟩

/-- An injection into a set is an injection into any larger set. -/
theorem isInjection_of_subset {a b c f : ZFSet.{u}} (hf : IsInjection a b f) (h : b ⊆ c) :
    IsInjection a c f :=
  isInjection_of_apply_inj (isFunc_mono hf.1 h) fun _ hx _ hy e ↦ hf.apply_inj hx hy e

/-- A singleton injects into every nonempty set. -/
theorem hasInjectionIn_singleton {x a y : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M) (hy : y ∈ a) :
    HasInjectionIn M {x} a :=
  have hyM := trans ha hy
  hasInjectionIn_of_unique (P := fun _ z ↦ z = y) (singleton_mem hx) ha (by zfdef)
    (fun _ _ ↦ ⟨y, hy, rfl⟩) (fun _ _ _ _ _ _ he he' ↦ he.trans he'.symm) fun _ h _ h' _ _ _ _ ↦
      (ZFSet.mem_singleton.mp h).trans (ZFSet.mem_singleton.mp h').symm

/-- From an injection `a ↪ b` in `M` with `a` nonempty, build a surjection `b ↠ a` in `M`. -/
theorem hasSurjectionIn_of_hasInjectionIn {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) {a₀ : ZFSet.{u}} (ha₀ : a₀ ∈ a)
    (hinj : HasInjectionIn M a b) : HasSurjectionIn M b a := by
  obtain ⟨f, hf, hfn, hi⟩ := hinj
  have h0 := trans ha ha₀
  obtain ⟨g, hg, hgn, h⟩ := exists_graph_of_definable
    (P := fun y x ↦ ZFSet.pair x y ∈ f ∨ (∀ x' ∈ a, ZFSet.pair x' y ∉ f) ∧ x = a₀) hb ha
    (by zfdef) (fun y _ ↦ by
      by_cases h : ∃ x ∈ a, ZFSet.pair x y ∈ f
      · exact h.imp fun _ h ↦ ⟨h.1, .inl h.2⟩
      · exact ⟨a₀, ha₀, .inr ⟨fun x hx hxy ↦ h ⟨x, hx, hxy⟩, rfl⟩⟩) (by
        rintro y hy x hx x' hx' (h | ⟨hn, rfl⟩) (h' | ⟨hn', rfl⟩)
        · exact hi _ hx _ hx' _ hy h h'
        · exact (hn' x hx h).elim
        · exact (hn x' hx' h').elim
        · rfl)
  refine ⟨g, hg, hgn, fun x hx ↦ ?_⟩
  obtain ⟨y, hxy, -⟩ := hfn.2 x hx
  have hy := (ZFSet.pair_mem_prod.mp (hfn.1 hxy)).2
  have he := hi _ (apply_mem_codomain hgn hy) x hx y hy
    ((h y hy).resolve_right fun h ↦ h.1 x hx hxy) hxy
  exact ⟨y, hy, he ▸ pair_apply_mem (isFunction_of_isFunc hgn) ((dom_eq_of_isFunc hgn).symm ▸ hy)⟩

/-- A nonempty set which injects into `W` is the image of `W` under a map with a prescribed value at
`∅`. -/
theorem exists_surjection_apply_empty {W T t₀ : ZFSet.{u}} (hW : W ∈ M) (h0 : ∅ ∈ W) (hT : T ∈ M)
    (ht : t₀ ∈ T) (hTW : HasInjectionIn M T W) :
    ∃ e ∈ M, IsSurjection W T e ∧ apply e ∅ = t₀ := by
  obtain ⟨d, hd, hdf, hds⟩ := hasSurjectionIn_of_hasInjectionIn hT hW ht hTW
  have hdi := isFunction_of_isFunc hdf
  have h0M := empty_mem M
  have htM := trans hT ht
  obtain ⟨ξ₁, hξ₁, h1⟩ := hds _ ht
  have hξM := trans hW hξ₁
  have h1' := apply_eq_of_mem hdi h1
  -- exchange the values at `∅` and at `ξ₁`
  obtain ⟨e, he, hef, h⟩ := exists_graph_of_definable (P := fun ξ p ↦ (ξ = ∅ ∧ p = t₀) ∨
    (ξ ≠ ∅ ∧ ξ = ξ₁ ∧ p = apply d ∅) ∨ (ξ ≠ ∅ ∧ ξ ≠ ξ₁ ∧ p = apply d ξ)) hW hT (by zfdef)
    (fun ξ hξ ↦ by
      by_cases h : ξ = ∅
      · exact ⟨t₀, ht, .inl ⟨h, rfl⟩⟩
      by_cases h' : ξ = ξ₁
      · exact ⟨_, apply_mem_codomain hdf h0, .inr (.inl ⟨h, h', rfl⟩)⟩
      · exact ⟨_, apply_mem_codomain hdf hξ, .inr (.inr ⟨h, h', rfl⟩)⟩) (by
        intro ξ _ x _ y _
        grind only)
  have he0 : apply e ∅ = t₀ := (h ∅ h0).elim (·.2) fun h ↦ (h.elim (·.1) (·.1) rfl).elim
  have hv {ξ : ZFSet.{u}} (hξ : ξ ∈ W) : ZFSet.pair ξ (apply e ξ) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hξ)
  refine ⟨e, he, ⟨hef, fun p hp ↦ ?_⟩, he0⟩
  obtain ⟨ξ, hξ, hp'⟩ := hds p hp
  obtain rfl := apply_eq_of_mem hdi hp'
  by_cases h2 : ξ = ξ₁
  · exact ⟨∅, h0, by rw [h2, h1', ← he0]; exact hv h0⟩
  by_cases h3 : ξ = ∅
  · have h4 := ((h ξ₁ hξ₁).resolve_left fun h ↦ h2 (h3.trans h.1.symm)).resolve_right
      fun h ↦ h.2.1 rfl
    exact ⟨ξ₁, hξ₁, by rw [h3, ← h4.2.2]; exact hv hξ₁⟩
  · have h4 := ((h ξ hξ).resolve_left fun h ↦ h3 h.1).resolve_left fun h ↦ h2 h.2.1
    exact ⟨ξ, hξ, by rw [← h4.2.2]; exact hv hξ⟩

/-- Choose the first preimage in a well-ordered domain. -/
theorem WellOrderableIn.injection_of_surjection {a b : ZFSet.{u}}
    (hw : WellOrderableIn M b) (ha : a ∈ M) (hb : b ∈ M)
    (hsurj : HasSurjectionIn M b a) : HasInjectionIn M a b := by
  obtain ⟨f, hf, hfn, hs⟩ := hsurj
  exact hw.injection (P := fun x y ↦ ZFSet.pair y x ∈ f) ha hb (by zfdef) hs
    fun x _ x' _ y _ h h' ↦ (isFunction_of_isFunc hfn).2 y x x' h h'

omit [TransitiveZF M] in
/-- From a surjection `b ↠ a` in `M`, build an injection `a ↪ b` in `M` using Choice in `M`. -/
theorem hasInjectionIn_of_hasSurjectionIn [TransitiveModel M] {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hsurj : HasSurjectionIn M b a) : HasInjectionIn M a b :=
  (wellOrderableIn hb).injection_of_surjection ha hb hsurj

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
  obtain ⟨f, hf, hfn, hfi⟩ := hac
  obtain ⟨g, hg, hgn, hgi⟩ := hbd
  refine hasInjectionIn_of_unique (P := fun z w ↦ ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ c, ∃ v ∈ d,
    z = ZFSet.pair x y ∧ w = ZFSet.pair u v ∧ ZFSet.pair x u ∈ f ∧ ZFSet.pair y v ∈ g)
    (prod_mem ha hb) (prod_mem hc hd) (by zfdef) ?_ ?_ ?_
  · intro z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨u, hu, -⟩ := hfn.2 x hx
    obtain ⟨v, hv, -⟩ := hgn.2 y hy
    have huc := (ZFSet.pair_mem_prod.mp (hfn.1 hu)).2
    have hvd := (ZFSet.pair_mem_prod.mp (hgn.1 hv)).2
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨huc, hvd⟩, x, hx, y, hy, u, huc, v, hvd, rfl, rfl, hu, hv⟩
  · rintro _ - _ - _ - ⟨x, -, y, -, u, -, v, -, rfl, rfl, h, h'⟩
      ⟨x', -, y', -, u', -, v', -, he, rfl, k, k'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [(isFunction_of_isFunc hfn).2 _ _ _ h k, (isFunction_of_isFunc hgn).2 _ _ _ h' k']
  · rintro _ - _ - _ - ⟨x, hx, y, hy, u, hu, v, hv, rfl, rfl, h, h'⟩
      ⟨x', hx', y', hy', u', -, v', -, rfl, he, k, k'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [hfi x hx x' hx' u hu h k, hgi y hy y' hy' v hv h' k']

/-- Injections between old sets remain injections in larger transitive models. -/
theorem HasInjectionIn.in_larger_model {M N : Set ZFSet.{u}} {a b : ZFSet.{u}}
    (h : HasInjectionIn M a b) (hMN : M ⊆ N) : HasInjectionIn N a b := by
  obtain ⟨f, hf, hinj⟩ := h
  exact ⟨f, hMN hf, hinj⟩

section

omit [TransitiveZF M]
variable [TransitiveModel M]

/-- The range of an internal function injects into its domain. -/
theorem hasInjectionIn_ran_of_func {s a b : ZFSet.{u}} (ha : a ∈ M)
    (hsM : s ∈ M) (hsFunc : ZFSet.IsFunc a b s) : HasInjectionIn M (ran s) a :=
  hasInjectionIn_of_hasSurjectionIn (ran_mem hsM) ha
    ⟨s, hsM, ⟨fun z hz => by
        obtain ⟨n, hn, p, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hsFunc.2⟩,
        fun p hp => let ⟨n, hnp⟩ := mem_ran.mp hp
          ⟨n, (ZFSet.pair_mem_prod.mp (hsFunc.1 hnp)).1, hnp⟩⟩

/-- The range of a function injects into its domain. -/
theorem hasInjectionIn_ran_dom {F : ZFSet.{u}} (hF : F ∈ M) (hf : IsFunction F) :
    HasInjectionIn M (ran F) (dom F) :=
  hasInjectionIn_ran_of_func (dom_mem hF) hF hf.isFunc_dom_ran

/-- The domain of a relation injects into it. -/
theorem hasInjectionIn_domain {R : ZFSet.{u}} (hr : R ∈ M) : HasInjectionIn M (dom R) R := by
  have hm := ran_mem hr
  refine hasInjectionIn_of_selector (P := fun x z ↦ ∃ y ∈ ran R, z = ZFSet.pair x y)
    (dom_mem hr) hr (by zfdef) ?_ ?_
  · intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact ⟨_, hy, _, mem_ran.mpr ⟨_, hy⟩, rfl⟩
  rintro x - x' - z - ⟨_, _, rfl⟩ ⟨_, _, h⟩
  exact (ZFSet.pair_inj.mp h).1

/-- The range of a relation injects into it. -/
theorem hasInjectionIn_range {R : ZFSet.{u}} (hr : R ∈ M) : HasInjectionIn M (ran R) R := by
  have hm := dom_mem hr
  refine hasInjectionIn_of_selector (P := fun y z ↦ ∃ x ∈ dom R, z = ZFSet.pair x y)
    (ran_mem hr) hr (by zfdef) ?_ ?_
  · intro y hy
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨_, hx, _, mem_dom.mpr ⟨_, hx⟩, rfl⟩
  rintro y - y' - z - ⟨_, _, rfl⟩ ⟨_, _, h⟩
  exact (ZFSet.pair_inj.mp h).2

end

/-- `P = powersetIn M V` is definable in `(V, P)` inside `M`. -/
theorem definable2_powersetIn :
    Definable2 M (fun V P => P = TransitiveModel.powersetIn M V) := by
  zfdef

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
