/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer005

/-!
# `TopologyByExample.Forcing.Layer006`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Internal.Cardinals
section _Consolidated_001

/-!
# Internal Cardinal Arithmetic and the `Δ`-System Lemma inside Transitive Models

This file develops internal cardinal theory parametrically over any `[TransitiveModel M]`:

* Injections, surjections, bijections, and their `In M` existence predicates
  (`HasInjectionIn`, `HasSurjectionIn`, `HasBijectionIn`), with `Δ₀` definability.
* Internal ordinal addition `ordAdd` via `wfRec`, Cantor pairing on `ω`, and the injection
  `λ × ω ↪ λ` for every limit ordinal `λ ∈ M`.
* Cardinals inside `M` (`IsCardinalIn`, `cardIn`, `cardSuccIn`), `IsCountableIn`, `IsFiniteIn`,
  `aleph1In`, `aleph2In`, and the Continuum Hypothesis `CHIn M` together with its standard
  equivalences.
* Countable unions of countable sets in `M`, `ω₁^M`-unions of countable sets in `M`,
  finite/countable partial function spaces (`finSubsetsIn`, `finPartialFunsIn`,
  `cntPartialFunsIn`), and the **`Δ`-system lemma** inside `M`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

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

section FunctionOps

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

end FunctionOps

/-! ### Ordinal Addition and Cantor Pairing inside `TransitiveModel M` -/

/-- Step function for internal ordinal addition `ordAdd α`:
`ordAddStep α _ r = α ∪ ⋃₀ (ran r) ∪ ran r`. -/
def ordAddStep (α _ r : ZFSet.{u}) : ZFSet.{u} :=
  α ∪ ZFSet.sUnion (ran r) ∪ ran r

/-- Internal ordinal addition `ordAdd α β`, defined by well-founded `∈`-recursion on `β`. -/
def ordAdd (α β : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (ordAddStep α) β

/-- `(Order.succ a).toZFSet = insert a.toZFSet a.toZFSet`. -/
theorem toZFSet_succ (a : Ordinal.{u}) :
    (Order.succ a).toZFSet = insert a.toZFSet a.toZFSet := by
  ext z
  rw [ZFSet.mem_insert_iff, Ordinal.mem_toZFSet_iff, Ordinal.mem_toZFSet_iff]
  constructor
  · rintro ⟨c, hc, rfl⟩
    rcases (Order.lt_succ_iff.mp hc).eq_or_lt with rfl | hlt
    · exact Or.inl rfl
    · exact Or.inr ⟨c, hlt, rfl⟩
  · rintro (rfl | ⟨c, hlt, rfl⟩)
    · exact ⟨a, Order.lt_succ a, rfl⟩
    · exact ⟨c, Order.lt_succ_iff.mpr (le_of_lt hlt), rfl⟩

/-- The finite von Neumann ordinal `n` inside `ZFSet.{u}`. -/
def zfNat : ℕ → ZFSet.{u}
  | 0 => ∅
  | n + 1 => insert (zfNat n) (zfNat n)

private theorem zfNat_eq_ofNat (n : ℕ) : zfNat.{u} n = ZFSet.mk (PSet.ofNat n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [zfNat, ih, PSet.ofNat]
    rfl

theorem mem_omega_iff {x : ZFSet.{u}} : x ∈ ZFSet.omega ↔ ∃ n : ℕ, x = zfNat.{u} n := by
  induction x using Quotient.inductionOn with
  | _ x =>
    constructor
    · rintro ⟨⟨n⟩, h⟩
      exact ⟨n, (ZFSet.sound h).trans (zfNat_eq_ofNat n).symm⟩
    · rintro ⟨n, h⟩
      rw [h, zfNat_eq_ofNat]
      exact ⟨⟨n⟩, PSet.Equiv.rfl⟩

theorem zfNat_eq_toZFSet (n : ℕ) : zfNat.{u} n = (n : Ordinal.{u}).toZFSet := by
  induction n with
  | zero =>
    simp [zfNat]
  | succ n ih =>
    rw [zfNat, ih, Nat.cast_succ, ← Order.succ_eq_add_one, toZFSet_succ]

theorem isOrdinal_zfNat (n : ℕ) : (zfNat.{u} n).IsOrdinal := by
  rw [zfNat_eq_toZFSet]
  exact ZFSet.isOrdinal_toZFSet _

theorem rank_zfNat (n : ℕ) : (zfNat.{u} n).rank = (n : Ordinal.{u}) := by
  rw [zfNat_eq_toZFSet, Ordinal.rank_toZFSet]

theorem zfNat_mem_omega (n : ℕ) : zfNat.{u} n ∈ ZFSet.omega :=
  mem_omega_iff.mpr ⟨n, rfl⟩

theorem zfNat_mem_iff {m n : ℕ} : zfNat.{u} m ∈ zfNat.{u} n ↔ m < n := by
  rw [zfNat_eq_toZFSet, zfNat_eq_toZFSet, Ordinal.toZFSet_mem_toZFSet_iff, Nat.cast_lt]

theorem zfNat_subset_iff {m n : ℕ} : zfNat.{u} m ⊆ zfNat.{u} n ↔ m ≤ n := by
  constructor
  · intro hsub
    by_contra h
    have hlt : n < m := by omega
    exact ZFSet.mem_irrefl _ (hsub (zfNat_mem_iff.mpr hlt))
  · intro hle z hz
    rw [zfNat_eq_toZFSet, Ordinal.mem_toZFSet_iff] at hz ⊢
    obtain ⟨c, hc, rfl⟩ := hz
    exact ⟨c, lt_of_lt_of_le hc (Nat.cast_le.mpr hle), rfl⟩

theorem zfNat_injective : Function.Injective (zfNat.{u}) := by
  intro m n h
  have := congrArg ZFSet.rank h
  rw [rank_zfNat, rank_zfNat] at this
  exact Nat.cast_injective this

/-- `ZFSet.omega` is a von Neumann ordinal. -/
theorem isOrdinal_omega : ZFSet.IsOrdinal ZFSet.omega.{u} := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun y hy => ?_, fun y hy => ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    clear hy
    induction n with
    | zero => exact ZFSet.empty_subset _
    | succ n ih =>
      intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
      · exact zfNat_mem_omega n
      · exact ih hzn
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    exact isOrdinal_zfNat n

/-- `ZFSet.omega` is a limit ordinal. -/
theorem isLimitOrdinal_omega : IsLimitOrdinal ZFSet.omega.{u} :=
  ⟨isOrdinal_omega, fun h => ZFSet.notMem_empty _ (h ▸ ZFSet.omega_zero),
    fun _ h => ZFSet.omega_succ h⟩

/-- On von Neumann ordinals, `ordAdd α β` equals `(α.rank + β.rank).toZFSet`. -/
theorem ordAdd_eq_toZFSet {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ordAdd α β = (α.rank + β.rank).toZFSet := by
  induction β using ZFSet.inductionOn with
  | h β ih =>
    unfold ordAdd
    rw [wfRec_eq, ordAddStep]
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_union, ZFSet.mem_sUnion, Ordinal.mem_toZFSet_iff]
    constructor
    · rintro ((hzα | ⟨t, htr, hzt⟩) | hzr)
      · rw [← hα.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hzα
        obtain ⟨c, hc, rfl⟩ := hzα
        have hle : α.rank ≤ α.rank + β.rank := by
          have := (add_le_add_iff_left α.rank).mpr (zero_le : (0 : Ordinal.{u}) ≤ β.rank)
          rwa [add_zero] at this
        exact ⟨c, lt_of_lt_of_le hc hle, rfl⟩
      · obtain ⟨γ, hγ⟩ := mem_ran.mp htr
        obtain ⟨γ', hγ'β, hpair⟩ := mem_wfRecGraph.mp hγ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hγOrd := hβ.mem hγ'β
        rw [show wfRec (ordAddStep α) γ = ordAdd α γ from rfl, ih γ hγ'β hγOrd,
          Ordinal.mem_toZFSet_iff] at hzt
        obtain ⟨c, hc, rfl⟩ := hzt
        exact ⟨c, hc.trans ((add_lt_add_iff_left α.rank).mpr (ZFSet.rank_lt_of_mem hγ'β)), rfl⟩
      · obtain ⟨γ, hγ⟩ := mem_ran.mp hzr
        obtain ⟨γ', hγ'β, hpair⟩ := mem_wfRecGraph.mp hγ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hγOrd := hβ.mem hγ'β
        refine ⟨α.rank + γ.rank,
          (add_lt_add_iff_left α.rank).mpr (ZFSet.rank_lt_of_mem hγ'β), ?_⟩
        exact (ih γ hγ'β hγOrd).symm
    · rintro ⟨c, hc, rfl⟩
      by_cases hca : c < α.rank
      · left; left
        rw [← hα.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨c, hca, rfl⟩
      · have hac : α.rank ≤ c := le_of_not_gt hca
        let d := c - α.rank
        have hcd : α.rank + d = c := Ordinal.add_sub_cancel_of_le hac
        have hdb : d < β.rank := by
          by_contra h
          have hbd : β.rank ≤ d := le_of_not_gt h
          exact not_lt_of_ge (hcd ▸ (add_le_add_iff_left α.rank).mpr hbd) hc
        have hdβ : d.toZFSet ∈ β := by
          rw [← hβ.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
          exact ⟨d, hdb, rfl⟩
        have hdOrd : ZFSet.IsOrdinal d.toZFSet := hβ.mem hdβ
        right
        have heq : wfRec (ordAddStep α) d.toZFSet = c.toZFSet := by
          change ordAdd α d.toZFSet = c.toZFSet
          rw [ih d.toZFSet hdβ hdOrd, Ordinal.rank_toZFSet, hcd]
        rw [← heq]
        exact mem_ran.mpr ⟨d.toZFSet, mem_wfRecGraph.mpr ⟨d.toZFSet, hdβ, rfl⟩⟩

theorem isOrdinal_ordAdd {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ZFSet.IsOrdinal (ordAdd α β) := by
  rw [ordAdd_eq_toZFSet hα hβ]
  exact ZFSet.isOrdinal_toZFSet _

theorem ordAdd_empty {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) : ordAdd α ∅ = α := by
  rw [ordAdd_eq_toZFSet hα ZFSet.isOrdinal_empty, ZFSet.rank_empty, add_zero, hα.toZFSet_rank_eq]

theorem ordAdd_succ {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    ordAdd α (insert β β) = insert (ordAdd α β) (ordAdd α β) := by
  have hβs : ZFSet.IsOrdinal (insert β β) := ZFSet.isOrdinal_succ hβ
  rw [ordAdd_eq_toZFSet hα hβs, ordAdd_eq_toZFSet hα hβ]
  have hr : (insert β β).rank = Order.succ β.rank := by
    rw [ZFSet.rank_insert, max_eq_left (Order.le_succ β.rank)]
  rw [hr, Order.succ_eq_add_one, ← add_assoc, ← Order.succ_eq_add_one, toZFSet_succ]

theorem ordAdd_zfNat (m n : ℕ) :
    ordAdd (zfNat.{u} m) (zfNat.{u} n) = zfNat.{u} (m + n) := by
  induction n with
  | zero => exact ordAdd_empty (isOrdinal_zfNat m)
  | succ n ih =>
    rw [zfNat, ordAdd_succ (isOrdinal_zfNat m) (isOrdinal_zfNat n), ih, Nat.add_succ, zfNat]

theorem ordAdd_mem_of_isLimitOrdinal {lam α n : ZFSet.{u}}
    (hlam : IsLimitOrdinal lam) (hα : α ∈ lam) (hn : n ∈ ZFSet.omega) :
    ordAdd α n ∈ lam := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction k with
  | zero => rwa [zfNat, ordAdd_empty (hlam.1.mem hα)]
  | succ k ih =>
    rw [zfNat, ordAdd_succ (hlam.1.mem hα) (isOrdinal_zfNat k)]
    exact hlam.2.2 _ ih

theorem ordAdd_right_inj {α β₁ β₂ : ZFSet.{u}} (hα : ZFSet.IsOrdinal α)
    (hβ₁ : ZFSet.IsOrdinal β₁) (hβ₂ : ZFSet.IsOrdinal β₂)
    (heq : ordAdd α β₁ = ordAdd α β₂) : β₁ = β₂ := by
  rw [ordAdd_eq_toZFSet hα hβ₁, ordAdd_eq_toZFSet hα hβ₂] at heq
  have hr : α.rank + β₁.rank = α.rank + β₂.rank := Ordinal.toZFSet_injective heq
  have hβr : β₁.rank = β₂.rank := add_left_cancel hr
  rw [← hβ₁.toZFSet_rank_eq, ← hβ₂.toZFSet_rank_eq, hβr]

section OrdAddDefinable

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable4_ordAddStep :
    DefinablePred M (fun ρ => ρ 3 = ordAddStep (ρ 0) (ρ 1) (ρ 2)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 3, z ∈ ρ 0 ∨
        ∃ p ∈ ρ 2, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v,
          p = ZFSet.pair a t ∧ (z ∈ t ∨ z = t)) :=
    (Delta0Pred.ball hTrans 3
      ((Delta0Pred.mem hNe 0 1).or
        (Delta0Pred.bex hTrans 3
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0
              (Delta0Pred.bex hTrans 2
                (Delta0Pred.bex hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                    ((Delta0Pred.mem hNe 5 0).or (Delta0Pred.eq hNe 5 0)))))))))).toDefinable
  have h2 : DefinablePred M (fun ρ =>
      ρ 0 ⊆ ρ 3 ∧
        ∀ p ∈ ρ 2, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v,
          p = ZFSet.pair a t → (t ⊆ ρ 3 ∧ t ∈ ρ 3)) :=
    ((Delta0Pred.subset hTrans hNe 0 3).and
      (Delta0Pred.ball hTrans 2
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball hTrans 2
              (Delta0Pred.ball hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                  ((Delta0Pred.subset hTrans hNe 0 8).and
                    (Delta0Pred.mem hNe 0 8))))))))).toDefinable
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold ordAddStep
  constructor
  · rintro ⟨hfwd, hsub, hbwd⟩
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · intro hzy
      rcases hfwd z hzy with hz0 | ⟨p, hpr, _, _, a, _, _, _, t, _, hpeq, hzt | rfl⟩
      · exact Or.inl (Or.inl hz0)
      · exact Or.inl (Or.inr ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩)
      · exact Or.inr (mem_ran.mpr ⟨a, hpeq ▸ hpr⟩)
    · rintro ((hz0 | ⟨t, htr, hzt⟩) | hzr)
      · exact hsub hz0
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact (hbwd (ZFSet.pair a t) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, t} (ZFSet.mem_pair.mpr (Or.inr rfl)) t
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).1 hzt
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact (hbwd (ZFSet.pair a z) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, z} (ZFSet.mem_pair.mpr (Or.inr rfl)) z
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).2
  · intro heq
    refine ⟨fun z hzy => ?_,
      fun z hz0 => heq ▸ ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz0))),
      fun p hpr _ _ a _ _ _ t _ hpeq => ?_⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_union, ZFSet.mem_sUnion] at hzy
      rcases hzy with (hz0 | ⟨t, htr, hzt⟩) | hzr
      · exact Or.inl hz0
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact Or.inr ⟨ZFSet.pair a t, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, t}, ZFSet.mem_pair.mpr (Or.inr rfl), t,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inl hzt⟩
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact Or.inr ⟨ZFSet.pair a z, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, z}, ZFSet.mem_pair.mpr (Or.inr rfl), z,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inr rfl⟩
    · have htr : t ∈ ran (ρ 2) := mem_ran.mpr ⟨a, hpeq ▸ hpr⟩
      rw [heq]
      exact ⟨fun z hzt => ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩)))),
        ZFSet.mem_union.mpr (Or.inr htr)⟩

theorem ordAdd_mem {α β : ZFSet.{u}} (hα : α ∈ M) (hβ : β ∈ M) : ordAdd α β ∈ M := by
  have hStep : Definable3 M (fun x r y => y = ordAddStep α x r) :=
    (definable4_ordAddStep (M := M)).spec hα
  exact wfRec_mem (fun _ _ r hr => TransitiveModel.union_mem
    (TransitiveModel.union_mem hα (TransitiveModel.sUnion_mem (ran_mem hr))) (ran_mem hr))
    hStep hβ

/-- `ordAdd α β` is jointly definable in `(α, β, z)` inside `M`. -/
theorem definable3_ordAdd : Definable3 M (fun α β z => z = ordAdd α β) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `IsWfRecApprox (ordAddStep α) f` is jointly `Definable2 M (fun α f => ...)`
  have hApprox : Definable2 M (fun α f => IsWfRecApprox (ordAddStep α) f) := by
    have hInner : DefinablePred M (fun ρ =>
        ρ 0 = restrict (ρ 4) (ρ 1) ∧
        ∃ y ∈ M, ZFSet.pair (ρ 1) y ∈ ρ 4 ∧ y = ordAddStep (ρ 3) (ρ 1) (ρ 0)) :=
      (Delta0Pred.isRestrict hTrans hNe 4 1 0).toDefinable.and
        (DefinablePred.ex
          ((Delta0Pred.pair_mem hTrans hNe 2 0 5).toDefinable.and
            ((definable4_ordAddStep (M := M)).reindex
              (fun | 0 => 4 | 1 => 2 | 2 => 1 | 3 => 0 | n => n))))
    have hStep : DefinablePred M (fun ρ =>
        ρ 0 = dom (ρ 2) ∧ (ρ 0).IsTransitive ∧
        ∀ z ∈ ρ 0, ∃ r ∈ M, r = restrict (ρ 2) z ∧
          ∃ y ∈ M, ZFSet.pair z y ∈ ρ 2 ∧ y = ordAddStep (ρ 1) z r) :=
      (Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
        ((Delta0Pred.isTransitive hTrans hNe 0).toDefinable.and
          (DefinablePred.ball hTrans 0 (DefinablePred.ex hInner)))
    have hFull : DefinablePred M (fun ρ =>
        IsFunction (ρ 1) ∧
        ∃ d ∈ M, d = dom (ρ 1) ∧ d.IsTransitive ∧
          ∀ z ∈ d, ∃ r ∈ M, r = restrict (ρ 1) z ∧
            ∃ y ∈ M, ZFSet.pair z y ∈ ρ 1 ∧ y = ordAddStep (ρ 0) z r) :=
      (Delta0Pred.isFunction hTrans hNe 1).toDefinable.and (DefinablePred.ex hStep)
    refine hFull.of_iff fun ρ hρ => ?_
    unfold IsWfRecApprox
    refine and_congr_right fun hfunc => ?_
    constructor
    · rintro ⟨d, _, rfl, hdT, hb⟩
      refine ⟨hdT, fun z hz => ?_⟩
      obtain ⟨r, _, rfl, y, _, hyf, hyG⟩ := hb z hz
      rw [apply_eq_of_mem hfunc hyf, hyG]
    · rintro ⟨hdT, hb⟩
      refine ⟨dom (ρ 1), dom_mem (hρ 1), rfl, hdT, fun z hz => ?_⟩
      have hzM := hTrans (dom_mem (hρ 1)) hz
      exact ⟨restrict (ρ 1) z, restrict_mem (hρ 1) hzM, rfl,
        apply (ρ 1) z, apply_mem (hρ 1) hzM, pair_apply_mem hfunc hz, hb z hz⟩
  -- `z = ordAdd α β ↔ ∃ f ∈ M, IsWfRecApprox (ordAddStep α) f ∧ pair β z ∈ f`
  have hDef : DefinablePred M (fun ρ =>
      ∃ f ∈ M, IsWfRecApprox (ordAddStep (ρ 0)) f ∧ ZFSet.pair (ρ 1) (ρ 2) ∈ f) :=
    DefinablePred.ex
      ((hApprox.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (Delta0Pred.pair_mem hTrans hNe 2 3 0).toDefinable)
  refine hDef.of_iff fun ρ hρ => ?_
  have hStep : Definable3 M (fun x r y => y = ordAddStep (ρ 0) x r) :=
    (definable4_ordAddStep (M := M)).spec (hρ 0)
  have hClosed : ∀ x ∈ M, ∀ r ∈ M, ordAddStep (ρ 0) x r ∈ M := fun _ _ r hr =>
    TransitiveModel.union_mem
      (TransitiveModel.union_mem (hρ 0) (TransitiveModel.sUnion_mem (ran_mem hr))) (ran_mem hr)
  constructor
  · rintro ⟨f, _, hf, hp⟩
    rw [← apply_eq_of_mem hf.1 hp, hf.apply_eq (mem_dom.mpr ⟨ρ 2, hp⟩)]
    rfl
  · intro heq
    obtain ⟨f, hfM, hf, hmem⟩ := exists_wfRecApprox_mem hClosed hStep (hρ 1)
    refine ⟨f, hfM, hf, ?_⟩
    rw [heq]
    have hpair := pair_apply_mem hf.1 hmem
    rwa [hf.apply_eq hmem] at hpair

/-- Step function for triangular numbers `tri(n) = n * (n + 1) / 2` on `ω`. -/
def triStep (_ r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.range fun k : dom r => ordAdd (apply r k.val) (insert k.val k.val))

/-- Triangular numbers `tri(n) = n * (n + 1) / 2` on `ω`, via `wfRec`. -/
def tri (n : ZFSet.{u}) : ZFSet.{u} :=
  wfRec triStep n

theorem mem_triStep {x r w : ZFSet.{u}} (hr : IsFunction r) :
    w ∈ triStep x r ↔ ∃ k y, ZFSet.pair k y ∈ r ∧ w ∈ ordAdd y (insert k k) := by
  unfold triStep
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨t, ht, hwt⟩
    obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp ht
    exact ⟨k, apply r k, pair_apply_mem hr hk, hwt⟩
  · rintro ⟨k, y, hky, hw⟩
    refine ⟨ordAdd y (insert k k), ZFSet.mem_range.mpr ⟨⟨k, mem_dom.mpr ⟨y, hky⟩⟩, ?_⟩, hw⟩
    rw [apply_eq_of_mem hr hky]

theorem tri_zfNat (n : ℕ) : tri (zfNat.{u} n) = zfNat.{u} (n * (n + 1) / 2) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    unfold tri
    rw [wfRec_eq]
    have hfn : IsFunction (wfRecGraph triStep (zfNat.{u} n)) := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨y, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨y, wfRec triStep y, rfl⟩
      · obtain ⟨y₁, _, h1⟩ := mem_wfRecGraph.mp h₁
        obtain ⟨y₂, _, h2⟩ := mem_wfRecGraph.mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        rfl
    cases n with
    | zero =>
      ext w
      rw [mem_triStep hfn]
      simp only [Nat.zero_mul, Nat.zero_div, zfNat, ZFSet.notMem_empty, iff_false,
        not_exists, not_and]
      intro k y hky
      obtain ⟨z, hz, _⟩ := mem_wfRecGraph.mp hky
      exact (ZFSet.notMem_empty _ hz).elim
    | succ n =>
      have htri_le : ∀ k ≤ n, k * (k + 1) / 2 + (k + 1) ≤ n * (n + 1) / 2 + (n + 1) := by
        intro k hk
        have hmul : k * (k + 1) ≤ n * (n + 1) := Nat.mul_le_mul hk (Nat.succ_le_succ hk)
        have hdiv : k * (k + 1) / 2 ≤ n * (n + 1) / 2 := Nat.div_le_div_right hmul
        omega
      have hstep : (n + 1) * (n + 1 + 1) / 2 = n * (n + 1) / 2 + (n + 1) := by
        have h1 : (n + 1) * (n + 1 + 1) = n * (n + 1) + 2 * (n + 1) := by
          rw [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
          omega
        omega
      ext w
      rw [mem_triStep hfn, hstep]
      constructor
      · rintro ⟨k, y, hky, hw⟩
        obtain ⟨k', hk', hpair⟩ := mem_wfRecGraph.mp hky
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hkn : k ∈ ZFSet.omega :=
          isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (n + 1))
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkn
        have hjn : j < n + 1 := zfNat_mem_iff.mp hk'
        have hj_ih : wfRec triStep (zfNat.{u} j) = zfNat.{u} (j * (j + 1) / 2) := ih j hjn
        rw [hj_ih] at hw
        change w ∈ ordAdd (zfNat.{u} (j * (j + 1) / 2)) (zfNat.{u} (j + 1)) at hw
        rw [ordAdd_zfNat] at hw
        exact (zfNat_subset_iff.mpr (htri_le j (by omega))) hw
      · intro hw
        have hn_mem : zfNat.{u} n ∈ zfNat.{u} (n + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self n)
        refine ⟨zfNat.{u} n, wfRec triStep (zfNat.{u} n),
          mem_wfRecGraph.mpr ⟨zfNat.{u} n, hn_mem, rfl⟩, ?_⟩
        change w ∈ ordAdd (tri (zfNat.{u} n)) (zfNat.{u} (n + 1))
        rw [ih n (Nat.lt_succ_self n), ordAdd_zfNat]
        exact hw

private theorem triStep_mem {x r : ZFSet.{u}} (_hx : x ∈ M) (hr : r ∈ M) :
    triStep x r ∈ M := by
  unfold triStep
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOA := definable3_ordAdd (M := M)
  -- Use replacement on `dom r` sending `k ↦ ordAdd (apply r k) (insert k k)`.
  let Q : ZFSet.{u} → ZFSet.{u} → Prop :=
    fun k z => ∃ y ∈ M, y = apply r k ∧ ∃ s ∈ M, s = insert k k ∧ z = ordAdd y s
  have hApp : Definable2 M (fun k y => y = apply r k) := by
    have h1 : DefinablePred M (fun ρ =>
        (∃ b ∈ ran r, ZFSet.pair (ρ 0) b ∈ r ∧ ρ 1 = b) ∨
        ((∀ b ∈ ran r, ZFSet.pair (ρ 0) b ∉ r) ∧ ρ 1 = ∅)) :=
      ((Delta0Pred.bex_const hTrans (ran_mem hr)
        ((Delta0Pred.pair_mem_const hTrans hNe hr 1 0).and (Delta0Pred.eq hNe 2 0))).or
        ((Delta0Pred.ball_const hTrans (ran_mem hr)
          (Delta0Pred.pair_mem_const hTrans hNe hr 1 0).not).and
          (Delta0Pred.isEmpty hTrans hNe 1))).toDefinable
    -- Note: `apply r k = sUnion { b ∈ ran r | pair k b ∈ r }`; when `r` is arbitrary, just build
    -- `apply r k` directly by `sUnion`:
    have h2 : DefinablePred M (fun ρ =>
        (∀ z ∈ ρ 1, ∃ b ∈ ran r, ZFSet.pair (ρ 0) b ∈ r ∧ z ∈ b) ∧
        (∀ b ∈ ran r, ZFSet.pair (ρ 0) b ∈ r → b ⊆ ρ 1)) :=
      ((Delta0Pred.ball hTrans 1
        (Delta0Pred.bex_const hTrans (ran_mem hr)
          ((Delta0Pred.pair_mem_const hTrans hNe hr 2 0).and (Delta0Pred.mem hNe 1 0)))).and
        (Delta0Pred.ball_const hTrans (ran_mem hr)
          ((Delta0Pred.pair_mem_const hTrans hNe hr 1 0).imp
            (Delta0Pred.subset hTrans hNe 0 2)))).toDefinable
    refine h2.of_iff fun ρ _ => ?_
    unfold apply
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext z
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hz
        obtain ⟨b, hbr, hkb, hzb⟩ := hfwd z hz
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hkb⟩, hzb⟩
      · rintro ⟨b, hb, hzb⟩
        obtain ⟨hbr, hkb⟩ := ZFSet.mem_sep.mp hb
        exact hbwd b hbr hkb hzb
    · intro heq
      refine ⟨fun z hz => ?_, fun b hbr hkb z hzb => ?_⟩
      · rw [heq, ZFSet.mem_sUnion] at hz
        obtain ⟨b, hb, hzb⟩ := hz
        obtain ⟨hbr, hkb⟩ := ZFSet.mem_sep.mp hb
        exact ⟨b, hbr, hkb, hzb⟩
      · rw [heq, ZFSet.mem_sUnion]
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hkb⟩, hzb⟩
  have hQDef : Definable2 M Q :=
    DefinablePred.ex
      ((hApp.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((Delta0Pred.isSucc hTrans hNe 2 0).toDefinable.and
            (hOA.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)))))
  have hfun : ∀ k ∈ dom r, ∃! z, z ∈ M ∧ Q k z := by
    intro k hk
    have hkM := hTrans (dom_mem hr) hk
    have hyM := apply_mem hr hkM
    have hsM := TransitiveModel.insert_mem hkM hkM
    refine ⟨ordAdd (apply r k) (insert k k),
      ⟨ordAdd_mem hyM hsM, apply r k, hyM, rfl, insert k k, hsM, rfl, rfl⟩, ?_⟩
    rintro z ⟨_, y, _, rfl, s, _, rfl, rfl⟩
    rfl
  obtain ⟨B, hBM, hB⟩ := TransitiveModel.replacement_of_definable hQDef (dom_mem hr) hfun
  have heq : (ZFSet.range fun k : dom r => ordAdd (apply r k.val) (insert k.val k.val)) = B := by
    ext z
    rw [ZFSet.mem_range, hB]
    constructor
    · rintro ⟨⟨k, hk⟩, rfl⟩
      have hkM := hTrans (dom_mem hr) hk
      have hyM := apply_mem hr hkM
      have hsM := TransitiveModel.insert_mem hkM hkM
      exact ⟨ordAdd_mem hyM hsM, k, hk, apply r k, hyM, rfl, insert k k, hsM, rfl, rfl⟩
    · rintro ⟨_, k, hk, y, _, rfl, s, _, rfl, rfl⟩
      exact ⟨⟨k, hk⟩, rfl⟩
  rw [heq]
  exact TransitiveModel.sUnion_mem hBM

private theorem definable3_triStep :
    Definable3 M (fun x r z => z = triStep x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOA := definable3_ordAdd (M := M)
  -- `z = triStep x r` via `y = apply r k` jointly definable in `(r, k, y)`.
  have hApp3 : Definable3 M (fun r k y => y = apply r k) := by
    have h1 : DefinablePred M (fun ρ =>
        (∀ z ∈ ρ 2, ∃ p ∈ ρ 0, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ b ∈ v,
          p = ZFSet.pair a b ∧ a = ρ 1 ∧ z ∈ b) ∧
        (∀ p ∈ ρ 0, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v,
          p = ZFSet.pair a b → a = ρ 1 → b ⊆ ρ 2)) :=
      ((Delta0Pred.ball hTrans 2
        (Delta0Pred.bex hTrans 1
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0
              (Delta0Pred.bex hTrans 2
                (Delta0Pred.bex hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                    ((Delta0Pred.eq hNe 2 7).and (Delta0Pred.mem hNe 5 0))))))))).and
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball hTrans 0
              (Delta0Pred.ball hTrans 2
                (Delta0Pred.ball hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                    ((Delta0Pred.eq hNe 2 6).imp
                      (Delta0Pred.subset hTrans hNe 0 7))))))))).toDefinable
    refine h1.of_iff fun ρ _ => ?_
    unfold apply
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext z
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hz
        obtain ⟨p, hpr, _, _, a, _, _, _, b, _, hpeq, rfl, hzb⟩ := hfwd z hz
        exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ 1, hpeq ▸ hpr⟩, hpeq ▸ hpr⟩, hzb⟩
      · rintro ⟨b, hb, hzb⟩
        obtain ⟨_, hkb⟩ := ZFSet.mem_sep.mp hb
        exact hbwd (ZFSet.pair (ρ 1) b) hkb {ρ 1} (ZFSet.mem_pair.mpr (Or.inl rfl)) (ρ 1)
          (ZFSet.mem_singleton.mpr rfl) {ρ 1, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl rfl hzb
    · intro heq
      refine ⟨fun z hz => ?_, fun p hpr _ _ a _ _ _ b _ hpeq haeq z hzb => ?_⟩
      · rw [heq, ZFSet.mem_sUnion] at hz
        obtain ⟨b, hb, hzb⟩ := hz
        obtain ⟨_, hkb⟩ := ZFSet.mem_sep.mp hb
        exact ⟨ZFSet.pair (ρ 1) b, hkb, {ρ 1}, ZFSet.mem_pair.mpr (Or.inl rfl), ρ 1,
          ZFSet.mem_singleton.mpr rfl, {ρ 1, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, rfl, hzb⟩
      · rw [heq, ZFSet.mem_sUnion]
        have hkb : ZFSet.pair (ρ 1) b ∈ ρ 0 := haeq ▸ hpeq ▸ hpr
        exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ 1, hkb⟩, hkb⟩, hzb⟩
  -- `∃ d ∈ M, d = dom r ∧ (∀ w ∈ z, ∃ k ∈ d, ∃ y ∈ M, y = apply r k ∧ ∃ s ∈ M, s = insert k k ∧
  --   ∃ a ∈ M, a = ordAdd y s ∧ w ∈ a) ∧ (∀ k ∈ d, ∀ y ∈ M, y = apply r k → ... → a ⊆ z)`
  have hPart1 : DefinablePred M (fun ρ =>
      ∀ w ∈ ρ 3, ∃ k ∈ ρ 0, ∃ y ∈ M, y = apply (ρ 2) k ∧
        ∃ s ∈ M, s = insert k k ∧ ∃ a ∈ M, a = ordAdd y s ∧ w ∈ a) :=
    (DefinablePred.ball hTrans 3
      (DefinablePred.bex hTrans 1
        (DefinablePred.ex
          ((hApp3.reindex (fun | 0 => 5 | 1 => 1 | 2 => 0 | n => n)).and
            (DefinablePred.ex
              ((Delta0Pred.isSucc hTrans hNe 2 0).toDefinable.and
                (DefinablePred.ex
                  ((hOA.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
                    (Delta0Pred.mem hNe 4 0).toDefinable)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hPart2 : DefinablePred M (fun ρ =>
      ∀ k ∈ ρ 0, ∀ y ∈ M, y = apply (ρ 2) k →
        ∀ s ∈ M, s = insert k k → ∀ a ∈ M, a = ordAdd y s → a ⊆ ρ 3) :=
    (DefinablePred.ball hTrans 0
      (DefinablePred.all
        ((hApp3.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).imp
          (DefinablePred.all
            ((Delta0Pred.isSucc hTrans hNe 2 0).toDefinable.imp
              (DefinablePred.all
                ((hOA.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).imp
                  (Delta0Pred.subset hTrans hNe 0 7).toDefinable))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFull : DefinablePred M (fun ρ =>
      ∃ d ∈ M, d = dom (ρ 1) ∧
        (∀ w ∈ ρ 2, ∃ k ∈ d, ∃ y ∈ M, y = apply (ρ 1) k ∧
          ∃ s ∈ M, s = insert k k ∧ ∃ a ∈ M, a = ordAdd y s ∧ w ∈ a) ∧
        (∀ k ∈ d, ∀ y ∈ M, y = apply (ρ 1) k →
          ∀ s ∈ M, s = insert k k → ∀ a ∈ M, a = ordAdd y s → a ⊆ ρ 2)) :=
    DefinablePred.ex
      ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and (hPart1.and hPart2))
  refine hFull.of_iff fun ρ hρ => ?_
  unfold triStep
  constructor
  · rintro ⟨d, _, rfl, hfwd, hbwd⟩
    ext w
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hw
      obtain ⟨k, hk, y, _, rfl, s, _, rfl, a, _, rfl, hwa⟩ := hfwd w hw
      exact ⟨ordAdd (apply (ρ 1) k) (insert k k), ZFSet.mem_range.mpr ⟨⟨k, hk⟩, rfl⟩, hwa⟩
    · rintro ⟨t, ht, hwt⟩
      obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp ht
      have hkM := hTrans (dom_mem (hρ 1)) hk
      have hyM := apply_mem (hρ 1) hkM
      have hsM := TransitiveModel.insert_mem hkM hkM
      exact hbwd k hk _ hyM rfl _ hsM rfl _ (ordAdd_mem hyM hsM) rfl hwt
  · intro heq
    refine ⟨dom (ρ 1), dom_mem (hρ 1), rfl, fun w hw => ?_,
      fun k hk y _ hy s _ hs a _ ha w hwa => ?_⟩
    · rw [heq, ZFSet.mem_sUnion] at hw
      obtain ⟨t, ht, hwt⟩ := hw
      obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp ht
      have hkM := hTrans (dom_mem (hρ 1)) hk
      have hyM := apply_mem (hρ 1) hkM
      have hsM := TransitiveModel.insert_mem hkM hkM
      exact ⟨k, hk, _, hyM, rfl, _, hsM, rfl, _, ordAdd_mem hyM hsM, rfl, hwt⟩
    · rw [heq, ZFSet.mem_sUnion]
      refine ⟨a, ZFSet.mem_range.mpr ⟨⟨k, hk⟩, ?_⟩, hwa⟩
      rw [ha, hy, hs]

theorem tri_mem {n : ZFSet.{u}} (hn : n ∈ M) : tri n ∈ M :=
  wfRec_mem (fun _ hx _ hr => triStep_mem hx hr) definable3_triStep hn

theorem definable2_tri : Definable2 M (fun n y => y = tri n) :=
  wfRec_definable (fun _ hx _ hr => triStep_mem hx hr) definable3_triStep

/-- Cantor pairing function `pairNat m n = tri(m + n) + m` on `ω`. -/
def pairNat (m n : ZFSet.{u}) : ZFSet.{u} :=
  ordAdd (tri (ordAdd m n)) m

theorem pairNat_zfNat (m n : ℕ) :
    pairNat (zfNat.{u} m) (zfNat.{u} n) = zfNat.{u} ((m + n) * (m + n + 1) / 2 + m) := by
  unfold pairNat
  rw [ordAdd_zfNat, tri_zfNat, ordAdd_zfNat]

theorem pairNat_mem {m n : ZFSet.{u}} (hm : m ∈ M) (hn : n ∈ M) : pairNat m n ∈ M :=
  ordAdd_mem (tri_mem (ordAdd_mem hm hn)) hm

theorem pairNat_mem_omega {m n : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    pairNat m n ∈ ZFSet.omega := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hn
  rw [pairNat_zfNat]
  exact zfNat_mem_omega _

theorem pairNat_inj {m₁ n₁ m₂ n₂ : ZFSet.{u}}
    (hm₁ : m₁ ∈ ZFSet.omega) (hn₁ : n₁ ∈ ZFSet.omega)
    (hm₂ : m₂ ∈ ZFSet.omega) (hn₂ : n₂ ∈ ZFSet.omega)
    (heq : pairNat m₁ n₁ = pairNat m₂ n₂) : m₁ = m₂ ∧ n₁ = n₂ := by
  obtain ⟨a₁, rfl⟩ := mem_omega_iff.mp hm₁
  obtain ⟨b₁, rfl⟩ := mem_omega_iff.mp hn₁
  obtain ⟨a₂, rfl⟩ := mem_omega_iff.mp hm₂
  obtain ⟨b₂, rfl⟩ := mem_omega_iff.mp hn₂
  rw [pairNat_zfNat, pairNat_zfNat] at heq
  have hnat := zfNat_injective heq
  have hsum : a₁ + b₁ = a₂ + b₂ := by
    by_contra hne
    have hlt_or : a₁ + b₁ < a₂ + b₂ ∨ a₂ + b₂ < a₁ + b₁ := by omega
    have hbound : ∀ s t, s < t → s * (s + 1) / 2 + s < t * (t + 1) / 2 := by
      intro s t hst
      have hs1 : (s + 1) * (s + 2) / 2 = s * (s + 1) / 2 + (s + 1) := by
        have : (s + 1) * (s + 2) = s * (s + 1) + 2 * (s + 1) := by
          simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]; omega
        omega
      have hle : (s + 1) * (s + 2) ≤ t * (t + 1) :=
        Nat.mul_le_mul (by omega) (by omega)
      have hdiv : (s + 1) * (s + 2) / 2 ≤ t * (t + 1) / 2 := Nat.div_le_div_right hle
      omega
    rcases hlt_or with h | h
    · have := hbound (a₁ + b₁) (a₂ + b₂) h; omega
    · have := hbound (a₂ + b₂) (a₁ + b₁) h; omega
  have ha : a₁ = a₂ := by rw [hsum] at hnat; omega
  have hb : b₁ = b₂ := by omega
  exact ⟨congrArg zfNat ha, congrArg zfNat hb⟩

theorem definable3_pairNat : Definable3 M (fun m n z => z = pairNat m n) := by
  have hOA := definable3_ordAdd (M := M)
  have hT := definable2_tri (M := M)
  have hDef : DefinablePred M (fun ρ =>
      ∃ s ∈ M, s = ordAdd (ρ 0) (ρ 1) ∧
      ∃ t ∈ M, t = tri s ∧ ρ 2 = ordAdd t (ρ 0)) :=
    DefinablePred.ex
      ((hOA.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
        (DefinablePred.ex
          ((hT.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (hOA.reindex (fun | 0 => 0 | 1 => 2 | 2 => 4 | n => n)))))
  refine hDef.of_iff fun ρ hρ => ?_
  unfold pairNat
  constructor
  · rintro ⟨s, _, rfl, t, _, rfl, hz⟩
    exact hz
  · intro hz
    have hsM := ordAdd_mem (hρ 0) (hρ 1)
    exact ⟨_, hsM, rfl, _, tri_mem hsM, rfl, hz⟩

/-- `ω × ω` injects into `ω` inside `M`. -/
theorem hasInjectionIn_omega_prod_omega :
    HasInjectionIn M (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPN := definable3_pairNat (M := M)
  let f := ZFSet.sep (fun p => ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      p = ZFSet.pair (ZFSet.pair m n) (pairNat m n))
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega)
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun p => ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        ∃ u ∈ M, u = ZFSet.pair m n ∧ ∃ z ∈ M, z = pairNat m n ∧ p = ZFSet.pair u z) :=
      DefinablePred.bex_const hTrans hW
        (DefinablePred.bex_const hTrans hW
          (DefinablePred.ex
            ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
              (DefinablePred.ex
                ((hPN.reindex (fun | 0 => 3 | 1 => 2 | 2 => 0 | n => n)).and
                  (Delta0Pred.isPair hTrans hNe 1 0 4).toDefinable)))))
    have hP' : Definable1 M (fun p => ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        p = ZFSet.pair (ZFSet.pair m n) (pairNat m n)) := by
      refine hP.of_iff fun ρ _ => ?_
      refine exists_congr fun m => and_congr_right fun hm =>
        exists_congr fun n => and_congr_right fun hn => ?_
      have hmM := hTrans hW hm
      have hnM := hTrans hW hn
      constructor
      · rintro ⟨u, _, rfl, z, _, rfl, hp⟩; exact hp
      · intro hp
        exact ⟨_, TransitiveModel.pair_mem hmM hnM, rfl, _, pairNat_mem hmM hnM, rfl, hp⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hW hW) hW)
  have hmem : ∀ p, p ∈ f ↔ ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      p = ZFSet.pair (ZFSet.pair m n) (pairNat m n) := by
    intro p
    simp only [f, ZFSet.mem_sep, and_iff_right_iff_imp]
    rintro ⟨m, hm, n, hn, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hn⟩, pairNat_mem_omega hm hn⟩
  have hfunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega f := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨m, hm, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨pairNat m n, (hmem _).mpr ⟨m, hm, n, hn, rfl⟩, fun y hy => ?_⟩
    obtain ⟨m', _, n', _, hpair⟩ := (hmem _).mp hy
    obtain ⟨hmn, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hmn
    rfl
  refine ⟨f, hfM, hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
  obtain ⟨m₁, hm₁, n₁, hn₁, hp₁⟩ := (hmem _).mp h₁
  obtain ⟨m₂, hm₂, n₂, hn₂, hp₂⟩ := (hmem _).mp h₂
  obtain ⟨rfl, hy₁⟩ := ZFSet.pair_inj.mp hp₁
  obtain ⟨rfl, hy₂⟩ := ZFSet.pair_inj.mp hp₂
  obtain ⟨rfl, rfl⟩ := pairNat_inj hm₁ hn₁ hm₂ hn₂ (hy₁.symm.trans hy₂)
  rfl

/-! ### Limit + Finite Decomposition and `α × ω ↪ α` for Infinite Ordinals -/

/-- An ordinal is zero or a limit ordinal. -/
def IsZeroOrLimit (μ : ZFSet.{u}) : Prop :=
  μ = ∅ ∨ IsLimitOrdinal μ

theorem IsZeroOrLimit.isOrdinal {μ : ZFSet.{u}} (h : IsZeroOrLimit μ) : μ.IsOrdinal := by
  rcases h with rfl | h
  · exact ZFSet.isOrdinal_empty
  · exact h.1

/-- Every von Neumann ordinal `γ` can be written as `ordAdd μ n` with `μ` zero or a limit ordinal
and `n ∈ ω`. -/
theorem exists_limit_add_finite {γ : ZFSet.{u}} (hγ : ZFSet.IsOrdinal γ) :
    ∃ μ, IsZeroOrLimit μ ∧ (μ ∈ γ ∨ μ = γ) ∧ ∃ n ∈ ZFSet.omega, γ = ordAdd μ n := by
  induction γ using ZFSet.inductionOn with
  | h γ ih =>
    by_cases h0 : γ = ∅
    · subst h0
      exact ⟨∅, Or.inl rfl, Or.inr rfl, ∅, ZFSet.omega_zero,
        (ordAdd_empty ZFSet.isOrdinal_empty).symm⟩
    · by_cases hlim : ∀ δ ∈ γ, insert δ δ ∈ γ
      · exact ⟨γ, Or.inr ⟨hγ, h0, hlim⟩, Or.inr rfl, ∅, ZFSet.omega_zero, (ordAdd_empty hγ).symm⟩
      · push Not at hlim
        obtain ⟨δ, hδγ, hδsucc⟩ := hlim
        have hδOrd : δ.IsOrdinal := hγ.mem hδγ
        have hγeq : γ = insert δ δ := by
          have hsOrd := ZFSet.isOrdinal_succ hδOrd
          rcases ZFSet.IsOrdinal.mem_trichotomous hsOrd hγ with hlt | heq | hgt
          · exact (hδsucc hlt).elim
          · exact heq.symm
          · exfalso
            rcases ZFSet.mem_insert_iff.mp hgt with rfl | hγδ
            · exact ZFSet.mem_irrefl _ hδγ
            · exact ZFSet.mem_irrefl _ (hγ.isTransitive.mem_trans hγδ hδγ)
        obtain ⟨μ, hμ, hμδ, n, hn, hδeq⟩ := ih δ hδγ hδOrd
        refine ⟨μ, hμ, Or.inl ?_, insert n n, ZFSet.omega_succ hn, ?_⟩
        · rcases hμδ with h | rfl
          · exact hγ.isTransitive.mem_trans h hδγ
          · exact hδγ
        · rw [hγeq, hδeq, ordAdd_succ hμ.isOrdinal (isOrdinal_omega.mem hn)]

/-- Uniqueness of the `limit + finite` decomposition of an ordinal. -/
theorem limit_add_finite_unique {μ₁ μ₂ n₁ n₂ : ZFSet.{u}}
    (hμ₁ : IsZeroOrLimit μ₁) (hμ₂ : IsZeroOrLimit μ₂)
    (hn₁ : n₁ ∈ ZFSet.omega) (hn₂ : n₂ ∈ ZFSet.omega)
    (heq : ordAdd μ₁ n₁ = ordAdd μ₂ n₂) : μ₁ = μ₂ ∧ n₁ = n₂ := by
  have hμeq : μ₁ = μ₂ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμ₁.isOrdinal hμ₂.isOrdinal with hlt | h | hgt
    · exfalso
      have hlim₂ : IsLimitOrdinal μ₂ := by
        rcases hμ₂ with rfl | h
        · exact (ZFSet.notMem_empty _ hlt).elim
        · exact h
      have h1 : ordAdd μ₁ n₁ ∈ μ₂ := ordAdd_mem_of_isLimitOrdinal hlim₂ hlt hn₁
      have hsub : μ₂ ⊆ ordAdd μ₂ n₂ := by
        intro z hz
        rw [ordAdd_eq_toZFSet hμ₂.isOrdinal (isOrdinal_omega.mem hn₂), Ordinal.mem_toZFSet_iff]
        rw [← hμ₂.isOrdinal.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hz
        obtain ⟨c, hc, rfl⟩ := hz
        have hle : μ₂.rank ≤ μ₂.rank + n₂.rank := by
          have := (add_le_add_iff_left μ₂.rank).mpr (zero_le : (0 : Ordinal.{u}) ≤ n₂.rank)
          rwa [add_zero] at this
        exact ⟨c, lt_of_lt_of_le hc hle, rfl⟩
      exact ZFSet.mem_irrefl _ (hsub (heq ▸ h1))
    · exact h
    · exfalso
      have hlim₁ : IsLimitOrdinal μ₁ := by
        rcases hμ₁ with rfl | h
        · exact (ZFSet.notMem_empty _ hgt).elim
        · exact h
      have h2 : ordAdd μ₂ n₂ ∈ μ₁ := ordAdd_mem_of_isLimitOrdinal hlim₁ hgt hn₂
      have hsub : μ₁ ⊆ ordAdd μ₁ n₁ := by
        intro z hz
        rw [ordAdd_eq_toZFSet hμ₁.isOrdinal (isOrdinal_omega.mem hn₁), Ordinal.mem_toZFSet_iff]
        rw [← hμ₁.isOrdinal.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hz
        obtain ⟨c, hc, rfl⟩ := hz
        have hle : μ₁.rank ≤ μ₁.rank + n₁.rank := by
          have := (add_le_add_iff_left μ₁.rank).mpr (zero_le : (0 : Ordinal.{u}) ≤ n₁.rank)
          rwa [add_zero] at this
        exact ⟨c, lt_of_lt_of_le hc hle, rfl⟩
      exact ZFSet.mem_irrefl _ (hsub (heq.symm ▸ h2))
  subst hμeq
  exact ⟨rfl,
    ordAdd_right_inj hμ₁.isOrdinal (isOrdinal_omega.mem hn₁) (isOrdinal_omega.mem hn₂) heq⟩

/-- For any limit ordinal `lam ∈ M`, `lam × ω` injects into `lam` inside `M`. -/
theorem hasInjectionIn_limit_prod_omega {lam : ZFSet.{u}}
    (hlamM : lam ∈ M) (hlam : IsLimitOrdinal lam) :
    HasInjectionIn M (ZFSet.prod lam ZFSet.omega) lam := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hOA := definable3_ordAdd (M := M)
  have hPN := definable3_pairNat (M := M)
  -- `IsZeroOrLimit μ` is `Δ₀`!
  have hZL : Delta0Pred M (fun ρ => IsZeroOrLimit (ρ 0)) := by
    have hLim : Delta0Pred M (fun ρ =>
        (ρ 0).IsOrdinal ∧ ρ 0 ≠ ∅ ∧ ∀ β ∈ ρ 0, ∃ s ∈ ρ 0, s = insert β β) :=
      (Delta0Pred.isOrdinal hTrans hNe 0).and
        ((Delta0Pred.isEmpty hTrans hNe 0).not.and
          (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 1 (Delta0Pred.isSucc hTrans hNe 1 0))))
    refine ((Delta0Pred.isEmpty hTrans hNe 0).or hLim).of_iff fun ρ _ => ?_
    unfold IsZeroOrLimit IsLimitOrdinal
    refine or_congr_right (and_congr_right fun _ => and_congr_right fun _ => ?_)
    refine forall_congr' fun β => imp_congr_right fun _ => ?_
    exact ⟨fun ⟨s, hs, hseq⟩ => hseq ▸ hs, fun hs => ⟨insert β β, hs, rfl⟩⟩
  let f := ZFSet.sep (fun p => ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
      ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
        p = ZFSet.pair (ZFSet.pair γ n) (ordAdd μ (pairNat m n)))
    (ZFSet.prod (ZFSet.prod lam ZFSet.omega) lam)
  have hfM : f ∈ M := by
    have hInner : DefinablePred M (fun ρ =>
        ρ 3 = ordAdd (ρ 1) (ρ 0) ∧
        ∃ u ∈ M, u = ZFSet.pair (ρ 3) (ρ 2) ∧
        ∃ k ∈ M, k = pairNat (ρ 0) (ρ 2) ∧
        ∃ z ∈ M, z = ordAdd (ρ 1) k ∧ ρ 4 = ZFSet.pair u z) :=
      (hOA.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)).and
        (DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
            (DefinablePred.ex
              ((hPN.reindex (fun | 0 => 2 | 1 => 4 | 2 => 0 | n => n)).and
                (DefinablePred.ex
                  ((hOA.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).and
                    (Delta0Pred.isPair hTrans hNe 2 0 7).toDefinable))))))
    have hP : Definable1 M (fun p => ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
        ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
          ∃ u ∈ M, u = ZFSet.pair γ n ∧ ∃ k ∈ M, k = pairNat m n ∧
          ∃ z ∈ M, z = ordAdd μ k ∧ p = ZFSet.pair u z) :=
      DefinablePred.bex_const hTrans hlamM
        (DefinablePred.bex_const hTrans hW
          (DefinablePred.bex_const hTrans hlamM
            ((hZL.toDefinable).and (DefinablePred.bex_const hTrans hW hInner))))
    have hP' : Definable1 M (fun p => ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
        ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
          p = ZFSet.pair (ZFSet.pair γ n) (ordAdd μ (pairNat m n))) := by
      refine hP.of_iff fun ρ _ => ?_
      refine exists_congr fun γ => and_congr_right fun hγ =>
        exists_congr fun n => and_congr_right fun hn =>
        exists_congr fun μ => and_congr_right fun hμ =>
        and_congr_right fun _ =>
        exists_congr fun m => and_congr_right fun hm =>
        and_congr_right fun _ => ?_
      have hγM := hTrans hlamM hγ
      have hnM := hTrans hW hn
      have hμM := hTrans hlamM hμ
      have hmM := hTrans hW hm
      constructor
      · rintro ⟨u, _, rfl, k, _, rfl, z, _, rfl, hp⟩; exact hp
      · intro hp
        exact ⟨_, TransitiveModel.pair_mem hγM hnM, rfl, _, pairNat_mem hmM hnM, rfl,
          _, ordAdd_mem hμM (pairNat_mem hmM hnM), rfl, hp⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hlamM hW) hlamM)
  have hmem : ∀ p, p ∈ f ↔ ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
      ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
        p = ZFSet.pair (ZFSet.pair γ n) (ordAdd μ (pairNat m n)) := by
    intro p
    simp only [f, ZFSet.mem_sep, and_iff_right_iff_imp]
    rintro ⟨γ, hγ, n, hn, μ, hμ, _, m, hm, _, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hn⟩,
      ordAdd_mem_of_isLimitOrdinal hlam hμ (pairNat_mem_omega hm hn)⟩
  have hfunc : ZFSet.IsFunc (ZFSet.prod lam ZFSet.omega) lam f := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨γ, hγ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨μ, hμ, hμγ, m, hm, hγeq⟩ := exists_limit_add_finite (hlam.1.mem hγ)
    have hμlam : μ ∈ lam := by
      rcases hμγ with h | rfl
      · exact hlam.1.isTransitive.mem_trans h hγ
      · exact hγ
    refine ⟨ordAdd μ (pairNat m n), (hmem _).mpr ⟨γ, hγ, n, hn, μ, hμlam, hμ, m, hm, hγeq, rfl⟩,
      fun y hy => ?_⟩
    obtain ⟨γ', _, n', _, μ', _, hμ', m', hm', hγ'eq, hpair⟩ := (hmem _).mp hy
    obtain ⟨hgn, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgn
    obtain ⟨rfl, rfl⟩ := limit_add_finite_unique hμ' hμ hm' hm (hγ'eq.symm.trans hγeq)
    rfl
  refine ⟨f, hfM, hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
  obtain ⟨γ₁, _, n₁, hn₁, μ₁, _, hμ₁, m₁, hm₁, hγ₁, hp₁⟩ := (hmem _).mp h₁
  obtain ⟨γ₂, _, n₂, hn₂, μ₂, _, hμ₂, m₂, hm₂, hγ₂, hp₂⟩ := (hmem _).mp h₂
  obtain ⟨rfl, hy₁⟩ := ZFSet.pair_inj.mp hp₁
  obtain ⟨rfl, hy₂⟩ := ZFSet.pair_inj.mp hp₂
  obtain ⟨rfl, hpn⟩ := limit_add_finite_unique hμ₁ hμ₂
    (pairNat_mem_omega hm₁ hn₁) (pairNat_mem_omega hm₂ hn₂) (hy₁.symm.trans hy₂)
  obtain ⟨rfl, rfl⟩ := pairNat_inj hm₁ hn₁ hm₂ hn₂ hpn
  rw [hγ₁, hγ₂]

/-- If `a` injects into `b` inside `M`, then `a × c` injects into `b × c` inside `M`. -/
theorem hasInjectionIn_prod_right {a b c : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (ZFSet.prod a c) (ZFSet.prod b c) := by
  obtain ⟨g, hgM, hgj⟩ := hinj
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let h := ZFSet.sep (fun p => ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
      ZFSet.pair x y ∈ g ∧ p = ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n))
    (ZFSet.prod (ZFSet.prod a c) (ZFSet.prod b c))
  have hhM : h ∈ M := by
    have hP : Definable1 M (fun p => ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
        ZFSet.pair x y ∈ g ∧ ∃ u ∈ M, u = ZFSet.pair x n ∧
        ∃ v ∈ M, v = ZFSet.pair y n ∧ p = ZFSet.pair u v) :=
      DefinablePred.bex_const hTrans ha
        (DefinablePred.bex_const hTrans hc
          (DefinablePred.bex_const hTrans hb
            ((Delta0Pred.pair_mem_const hTrans hNe hgM 2 0).toDefinable.and
              (DefinablePred.ex
                ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
                  (DefinablePred.ex
                    ((Delta0Pred.isPair hTrans hNe 2 3 0).toDefinable.and
                      (Delta0Pred.isPair hTrans hNe 1 0 5).toDefinable)))))))
    have hP' : Definable1 M (fun p => ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
        ZFSet.pair x y ∈ g ∧ p = ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n)) := by
      refine hP.of_iff fun ρ _ => ?_
      refine exists_congr fun x => and_congr_right fun hx =>
        exists_congr fun n => and_congr_right fun hn =>
        exists_congr fun y => and_congr_right fun hy =>
        and_congr_right fun _ => ?_
      constructor
      · rintro ⟨u, _, rfl, v, _, rfl, hp⟩; exact hp
      · intro hp
        exact ⟨_, TransitiveModel.pair_mem (hTrans ha hx) (hTrans hc hn), rfl,
          _, TransitiveModel.pair_mem (hTrans hb hy) (hTrans hc hn), rfl, hp⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem ha hc) (TransitiveModel.prod_mem hb hc))
  have hhmem : ∀ p, p ∈ h ↔ ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
      ZFSet.pair x y ∈ g ∧ p = ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n) := by
    intro p
    simp only [h, ZFSet.mem_sep, and_iff_right_iff_imp]
    rintro ⟨x, hx, n, hn, y, hy, _, rfl⟩
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, ZFSet.pair_mem_prod.mpr ⟨hy, hn⟩⟩
  refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h₁ h₂ => ?_⟩
  · obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨y, hxy, hyuniq⟩ := hgj.1.2 x hx
    have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hgj.1.1 hxy)).2
    refine ⟨ZFSet.pair y n, (hhmem _).mpr ⟨x, hx, n, hn, y, hyb, hxy, rfl⟩, fun w hw => ?_⟩
    obtain ⟨x', _, n', _, y', _, hx'y', hp⟩ := (hhmem _).mp hw
    obtain ⟨hxn, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxn
    rw [hyuniq y' hx'y']
  · obtain ⟨x₁, hx₁, n₁, _, y₁, hy₁, hg₁, hp₁⟩ := (hhmem _).mp h₁
    obtain ⟨x₂, hx₂, n₂, _, y₂, _, hg₂, hp₂⟩ := (hhmem _).mp h₂
    obtain ⟨rfl, hw₁⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨rfl, hw₂⟩ := ZFSet.pair_inj.mp hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hw₁.symm.trans hw₂)
    rw [hgj.2 x₁ hx₁ x₂ hx₂ y₁ hy₁ hg₁ hg₂]

/-- Every infinite ordinal `α ∈ M` (`ω ⊆ α`) has a bijection with a limit ordinal `lam ∈ M`
(obtained by absorbing its finite tail into `ω`), hence satisfies `HasInjectionIn M (α × ω) α`. -/
theorem hasInjectionIn_infinite_ord_prod_omega {α : ZFSet.{u}}
    (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) (hinf : ZFSet.omega ⊆ α) :
    HasInjectionIn M (ZFSet.prod α ZFSet.omega) α := by
  obtain ⟨lam, hlamZL, hlamα, k, hk, hαeq⟩ := exists_limit_add_finite hαOrd
  have hlamLim : IsLimitOrdinal lam := by
    rcases hlamZL with rfl | h
    · exfalso
      have hkeq : ordAdd ∅ k = k := by
        rw [ordAdd_eq_toZFSet ZFSet.isOrdinal_empty (isOrdinal_omega.mem hk),
          ZFSet.rank_empty, zero_add, (isOrdinal_omega.mem hk).toZFSet_rank_eq]
      have hka : k ∈ α := hinf hk
      rw [hkeq] at hαeq
      exact ZFSet.mem_irrefl k (hαeq ▸ hka)
    · exact h
  have hlamM : lam ∈ M := by
    rcases hlamα with h | rfl
    · exact TransitiveModel.trans hαM h
    · exact hαM
  have hlamSub : lam ⊆ α := by
    rcases hlamα with h | rfl
    · exact hαOrd.isTransitive _ h
    · exact fun _ hx => hx
  -- If `k = ∅`, then `α = lam` and we are done immediately!
  rcases eq_or_ne k ∅ with rfl | hk0
  · rw [ordAdd_empty hlamLim.1] at hαeq
    rw [hαeq]
    exact hasInjectionIn_limit_prod_omega hlamM hlamLim
  · -- Otherwise build a bijection `α ↔ lam` (or just an injection `α ↪ lam` and `lam ⊆ α`)!
    -- Wait: we only need an injection `α ↪ lam`! Then `α × ω ↪ lam × ω ↪ lam ⊆ α`!
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hOA := definable3_ordAdd (M := M)
    have hkM : k ∈ M := hTrans hW hk
    have hWSub : ZFSet.omega ⊆ lam := by
      -- Since `lam` is a limit ordinal, `ω ⊆ lam`!
      intro x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      clear hx
      induction n with
      | zero =>
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hlamLim.1 with h | h | h
        · exact h
        · exact (hlamLim.2.1 h.symm).elim
        · exact (ZFSet.notMem_empty _ h).elim
      | succ n ih => exact hlamLim.2.2 _ ih
    -- Map `x ∈ α` into `lam`:
    --   if `x ∈ ω`, send `x ↦ ordAdd k x ∈ ω ⊆ lam`
    --   if `x ∈ lam \ ω`, send `x ↦ x ∈ lam`
    --   if `x = ordAdd lam j` for `j ∈ k`, send `x ↦ j ∈ ω ⊆ lam`!
    let g := ZFSet.sep (fun p => ∃ x ∈ α, ∃ y ∈ lam, p = ZFSet.pair x y ∧
        ((x ∈ ZFSet.omega ∧ y = ordAdd k x) ∨
         (x ∈ lam ∧ x ∉ ZFSet.omega ∧ y = x) ∨
         (x ∉ lam ∧ y ∈ k ∧ x = ordAdd lam y))) (ZFSet.prod α lam)
    have hgM : g ∈ M := by
      have hP : Definable1 M (fun p => ∃ x ∈ α, ∃ y ∈ lam, p = ZFSet.pair x y ∧
          ((x ∈ ZFSet.omega ∧ y = ordAdd k x) ∨
           (x ∈ lam ∧ x ∉ ZFSet.omega ∧ y = x) ∨
           (x ∉ lam ∧ y ∈ k ∧ x = ordAdd lam y))) :=
        (DefinablePred.bex_const hTrans hαM
          (DefinablePred.bex_const hTrans hlamM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
              (((Delta0Pred.mem_const hW 1).toDefinable.and
                ((hOA.spec hkM).reindex (fun | 0 => 1 | 1 => 0 | n => n))).or
                ((((Delta0Pred.mem_const hlamM 1).and
                    (Delta0Pred.mem_const hW 1).not).and
                    (Delta0Pred.eq hNe 0 1)).toDefinable.or
                  (((Delta0Pred.mem_const hlamM 1).not.and
                    (Delta0Pred.mem_const hkM 0)).toDefinable.and
                    ((hOA.spec hlamM).reindex (fun | 0 => 0 | 1 => 1 | n => n)))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hαM hlamM)
    have hmem : ∀ x y, ZFSet.pair x y ∈ g ↔ x ∈ α ∧ y ∈ lam ∧
        ((x ∈ ZFSet.omega ∧ y = ordAdd k x) ∨
         (x ∈ lam ∧ x ∉ ZFSet.omega ∧ y = x) ∨
         (x ∉ lam ∧ y ∈ k ∧ x = ordAdd lam y)) := by
      intro x y
      simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨⟨hx, hy⟩, x', _, y', _, hpair, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        exact ⟨hx, hy, h⟩
      · rintro ⟨hx, hy, h⟩
        exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, h⟩
    have hgj : IsInjection α lam g := by
      have hfunc : ZFSet.IsFunc α lam g := by
        refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
        by_cases hxw : x ∈ ZFSet.omega
        · have hyw : ordAdd k x ∈ ZFSet.omega := by
            obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
            obtain ⟨b, rfl⟩ := mem_omega_iff.mp hxw
            rw [ordAdd_zfNat]; exact zfNat_mem_omega _
          refine ⟨ordAdd k x, (hmem _ _).mpr ⟨hx, hWSub hyw, Or.inl ⟨hxw, rfl⟩⟩, fun y hy => ?_⟩
          obtain ⟨_, _, ⟨_, rfl⟩ | ⟨_, hnw, _⟩ | ⟨hnl, _, _⟩⟩ := (hmem _ _).mp hy
          · rfl
          · exact (hnw hxw).elim
          · exact (hnl (hWSub hxw)).elim
        · by_cases hxl : x ∈ lam
          · refine ⟨x, (hmem _ _).mpr ⟨hx, hxl, Or.inr (Or.inl ⟨hxl, hxw, rfl⟩)⟩, fun y hy => ?_⟩
            obtain ⟨_, _, ⟨hw, _⟩ | ⟨_, _, rfl⟩ | ⟨hnl, _, _⟩⟩ := (hmem _ _).mp hy
            · exact (hxw hw).elim
            · rfl
            · exact (hnl hxl).elim
          · -- `x ∈ α = ordAdd lam k` and `x ∉ lam`, so `x = ordAdd lam j` for a unique `j ∈ k`!
            have hxOrd := hαOrd.mem hx
            have hle : lam.rank ≤ x.rank := by
              rcases ZFSet.IsOrdinal.mem_trichotomous hxOrd hlamLim.1 with h | rfl | h
              · exact (hxl h).elim
              · exact le_rfl
              · exact le_of_lt (ZFSet.rank_lt_of_mem h)
            let d := x.rank - lam.rank
            have hxd : lam.rank + d = x.rank := Ordinal.add_sub_cancel_of_le hle
            have hdk : d < k.rank := by
              have hxlt : x.rank < lam.rank + k.rank := by
                have := ZFSet.rank_lt_of_mem (hαeq ▸ hx)
                rwa [ordAdd_eq_toZFSet hlamLim.1 (isOrdinal_omega.mem hk),
                  Ordinal.rank_toZFSet] at this
              by_contra h
              exact not_lt_of_ge (hxd ▸ (add_le_add_iff_left lam.rank).mpr (le_of_not_gt h)) hxlt
            have hjk : d.toZFSet ∈ k := by
              rw [← (isOrdinal_omega.mem hk).toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
              exact ⟨d, hdk, rfl⟩
            have hjw : d.toZFSet ∈ ZFSet.omega := isOrdinal_omega.isTransitive.mem_trans hjk hk
            have hxeq : x = ordAdd lam d.toZFSet := by
              rw [ordAdd_eq_toZFSet hlamLim.1 (isOrdinal_omega.mem hjw),
                Ordinal.rank_toZFSet, hxd, hxOrd.toZFSet_rank_eq]
            refine ⟨d.toZFSet, (hmem _ _).mpr ⟨hx, hWSub hjw, Or.inr (Or.inr ⟨hxl, hjk, hxeq⟩)⟩,
              fun y hy => ?_⟩
            obtain ⟨_, _, ⟨hw, _⟩ | ⟨hl, _, _⟩ | ⟨_, hyk, hyeq⟩⟩ := (hmem _ _).mp hy
            · exact (hxw hw).elim
            · exact (hxl hl).elim
            · exact ordAdd_right_inj hlamLim.1
                (isOrdinal_omega.mem (isOrdinal_omega.isTransitive.mem_trans hyk hk))
                (isOrdinal_omega.mem hjw) (hyeq.symm.trans hxeq)
      refine ⟨hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
      obtain ⟨_, _, ⟨hw₁, rfl⟩ | ⟨hl₁, hnw₁, rfl⟩ | ⟨hnl₁, hyk₁, hx₁⟩⟩ := (hmem _ _).mp h₁ <;>
        obtain ⟨_, _, ⟨hw₂, hy₂⟩ | ⟨hl₂, hnw₂, hy₂⟩ | ⟨hnl₂, hyk₂, hx₂⟩⟩ := (hmem _ _).mp h₂
      · exact ordAdd_right_inj (isOrdinal_omega.mem hk)
          (isOrdinal_omega.mem hw₁) (isOrdinal_omega.mem hw₂) hy₂
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₁
        rw [ordAdd_zfNat] at hy₂
        exact hnw₂ (hy₂ ▸ zfNat_mem_omega _)
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₁
        rw [ordAdd_zfNat] at hyk₂
        have := zfNat_mem_iff.mp hyk₂; omega
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₂
        rw [ordAdd_zfNat] at hy₂
        exact hnw₁ (hy₂.symm ▸ zfNat_mem_omega _)
      · exact hy₂
      · exact (hnw₁ (isOrdinal_omega.isTransitive.mem_trans hyk₂ hk)).elim
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₂
        rw [ordAdd_zfNat] at hy₂
        have := zfNat_mem_iff.mp (hy₂ ▸ hyk₁); omega
      · exact (hnw₂ (hy₂.symm ▸ isOrdinal_omega.isTransitive.mem_trans hyk₁ hk)).elim
      · rw [hx₁, hx₂]
    -- Now compose `α × ω ↪ lam × ω ↪ lam ↪ α`!
    exact hasInjectionIn_trans (TransitiveModel.prod_mem hαM hW)
      (TransitiveModel.prod_mem hlamM hW) hαM
      (hasInjectionIn_prod_right hαM hlamM hW ⟨g, hgM, hgj⟩)
      (hasInjectionIn_trans (TransitiveModel.prod_mem hlamM hW) hlamM hαM
        (hasInjectionIn_limit_prod_omega hlamM hlamLim)
        (hasInjectionIn_of_subset hlamM hlamSub))

end OrdAddDefinable

/-! ### Cardinals, Countability, `ω₁^M`, `ω₂^M`, and `CHIn M` -/

section Cardinals

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set `a` is countable inside `M` if there is an injection `a ↪ ω` in `M`. -/
def IsCountableIn (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Prop :=
  HasInjectionIn M a ZFSet.omega

/-- A set `a` is finite inside `M` if there is a bijection `n ↔ a` in `M` for some `n ∈ ω`. -/
def IsFiniteIn (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Prop :=
  ∃ n : ℕ, HasBijectionIn M (zfNat.{u} n) a

/-- An ordinal `κ` is a cardinal inside `M` if `κ` does not inject into any smaller ordinal `α ∈ κ`
inside `M`. -/
def IsCardinalIn (M : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal κ ∧ ∀ α ∈ κ, ¬ HasInjectionIn M κ α

theorem isCountableIn_empty : IsCountableIn M ∅ :=
  hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)

theorem isCountableIn_omega : IsCountableIn M ZFSet.omega :=
  hasInjectionIn_refl TransitiveModel.omega_mem

theorem isCountableIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsub : a ⊆ b) (hcb : IsCountableIn M b) : IsCountableIn M a :=
  hasInjectionIn_trans ha hb TransitiveModel.omega_mem (hasInjectionIn_of_subset ha hsub) hcb

theorem isCountableIn_of_hasInjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hinj : HasInjectionIn M a b) (hcb : IsCountableIn M b) : IsCountableIn M a :=
  hasInjectionIn_trans ha hb TransitiveModel.omega_mem hinj hcb

theorem isCountableIn_of_hasSurjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsurj : HasSurjectionIn M b a) (hcb : IsCountableIn M b) : IsCountableIn M a :=
  isCountableIn_of_hasInjectionIn ha hb (hasInjectionIn_of_hasSurjectionIn ha hb hsurj) hcb

theorem isCountableIn_of_isFiniteIn {a : ZFSet.{u}} (ha : a ∈ M) (hfin : IsFiniteIn M a) :
    IsCountableIn M a := by
  obtain ⟨n, hbij⟩ := hfin
  have hnM : zfNat.{u} n ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)
  have hba := hasBijectionIn_symm hnM ha hbij
  exact hasInjectionIn_trans ha hnM TransitiveModel.omega_mem ⟨hba.choose, hba.choose_spec.1,
    hba.choose_spec.2.1⟩ (hasInjectionIn_of_subset hnM
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n)))

theorem isCountableIn_iff_empty_or_surj {a : ZFSet.{u}} (ha : a ∈ M) :
    IsCountableIn M a ↔ a = ∅ ∨ HasSurjectionIn M ZFSet.omega a := by
  constructor
  · intro hc
    rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x, hx⟩
    · exact Or.inl rfl
    · exact Or.inr (hasSurjectionIn_of_hasInjectionIn ha TransitiveModel.omega_mem hx hc)
  · rintro (rfl | hsurj)
    · exact isCountableIn_empty
    · exact hasInjectionIn_of_hasSurjectionIn ha TransitiveModel.omega_mem hsurj

theorem not_isCountableIn_powersetIn_omega :
    ¬ IsCountableIn M (TransitiveModel.powersetIn M ZFSet.omega) := by
  intro hc
  have hPM := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have hne : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
      ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
  exact not_hasSurjectionIn_powersetIn TransitiveModel.omega_mem
    (hasSurjectionIn_of_hasInjectionIn hPM TransitiveModel.omega_mem hne hc)

/-- Existence of an ordinal `γ ∈ M` that does not inject into `a ∈ M` inside `M`. -/
theorem exists_ordinal_not_hasInjectionIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ∃ γ ∈ M, ZFSet.IsOrdinal γ ∧ ¬ HasInjectionIn M γ a := by
  have hPM := TransitiveModel.powersetIn_mem (M := M) ha
  obtain ⟨γ, hγM, hγOrd, g, hgM, hgFunc, hgSurj⟩ := TransitiveModel.choice hPM
  rcases ZFSet.eq_empty_or_nonempty γ with h0 | ⟨ξ₀, hξ₀⟩
  · exfalso
    have hEmptyP : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M a :=
      (TransitiveModel.mem_powersetIn ha).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
    obtain ⟨ξ, hξ, _⟩ := hgSurj ∅ hEmptyP
    exact ZFSet.notMem_empty _ (h0 ▸ hξ)
  · refine ⟨γ, hγM, hγOrd, fun hinj => ?_⟩
    exact not_hasSurjectionIn_powersetIn ha
      (hasSurjectionIn_trans ha hγM hPM
        (hasSurjectionIn_of_hasInjectionIn hγM ha hξ₀ hinj) ⟨g, hgM, hgFunc, hgSurj⟩)

/-- Auxiliary set of ordinals in `M` that do not inject into `a` inside `M`. -/
def cardSuccSet (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Set Ordinal.{u} :=
  { α | α.toZFSet ∈ M ∧ ¬ HasInjectionIn M α.toZFSet a }

theorem cardSuccSet_nonempty {a : ZFSet.{u}} (ha : a ∈ M) :
    (cardSuccSet M a).Nonempty := by
  obtain ⟨γ, hγM, hγOrd, hno⟩ := exists_ordinal_not_hasInjectionIn (M := M) ha
  exact ⟨γ.rank, hγOrd.toZFSet_rank_eq.symm ▸ hγM, hγOrd.toZFSet_rank_eq.symm ▸ hno⟩

open scoped Classical in
/-- The cardinal successor `a⁺` inside `M`: the least ordinal `κ ∈ M` such that there is no
injection in `M` from `κ` into `a`. -/
def cardSuccIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : ZFSet.{u} :=
  if ha : a ∈ M then
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
      (cardSuccSet_nonempty ha)).toZFSet
  else ∅

theorem cardSuccIn_mem {a : ZFSet.{u}} (ha : a ∈ M) : cardSuccIn M a ∈ M := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (cardSuccSet_nonempty ha)).1

theorem isOrdinal_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ZFSet.IsOrdinal (cardSuccIn M a) := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact ZFSet.isOrdinal_toZFSet _

theorem not_hasInjectionIn_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ¬ HasInjectionIn M (cardSuccIn M a) a := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (cardSuccSet_nonempty ha)).2

theorem hasInjectionIn_of_mem_cardSuccIn {a α : ZFSet.{u}} (ha : a ∈ M)
    (hα : α ∈ cardSuccIn M a) : HasInjectionIn M α a := by
  by_contra hno
  have hκM := cardSuccIn_mem (M := M) ha
  have hκOrd := isOrdinal_cardSuccIn (M := M) ha
  have hαM : α ∈ M := TransitiveModel.trans hκM hα
  have hαOrd : α.IsOrdinal := hκOrd.mem hα
  simp only [cardSuccIn, ha, ↓reduceDIte] at hα
  have hlt : α.rank < WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
      (cardSuccSet M a) (cardSuccSet_nonempty ha) := by
    have := ZFSet.rank_lt_of_mem hα
    rwa [Ordinal.rank_toZFSet] at this
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (show α.rank ∈ cardSuccSet M a from
      ⟨hαOrd.toZFSet_rank_eq.symm ▸ hαM, hαOrd.toZFSet_rank_eq.symm ▸ hno⟩) hlt

theorem isCardinalIn_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    IsCardinalIn M (cardSuccIn M a) := by
  refine ⟨isOrdinal_cardSuccIn ha, fun α hα hinj => ?_⟩
  have hκM := cardSuccIn_mem (M := M) ha
  have hαM := TransitiveModel.trans hκM hα
  exact not_hasInjectionIn_cardSuccIn ha
    (hasInjectionIn_trans hκM hαM ha hinj (hasInjectionIn_of_mem_cardSuccIn ha hα))

theorem mem_cardSuccIn_of_isOrdinal {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    α ∈ cardSuccIn M α := by
  have hκOrd := isOrdinal_cardSuccIn (M := M) hαM
  rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hκOrd with h | heq | hgt
  · exact h
  · exact (not_hasInjectionIn_cardSuccIn hαM (heq ▸ hasInjectionIn_refl hαM)).elim
  · exact (not_hasInjectionIn_cardSuccIn hαM
      (hasInjectionIn_of_subset (cardSuccIn_mem hαM) (hαOrd.isTransitive _ hgt))).elim

/-- Every infinite cardinal `κ ∈ M` (`ω ⊆ κ`) is a limit ordinal. -/
theorem isLimitOrdinal_of_isCardinalIn {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hκ : IsCardinalIn M κ) (hinf : ZFSet.omega ⊆ κ) : IsLimitOrdinal κ := by
  refine ⟨hκ.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hinf ZFSet.omega_zero), fun β hβ => ?_⟩
  have hβOrd := hκ.1.mem hβ
  have hsOrd := ZFSet.isOrdinal_succ hβOrd
  rcases ZFSet.IsOrdinal.mem_trichotomous hsOrd hκ.1 with hlt | heq | hgt
  · exact hlt
  · exfalso
    -- `κ = insert β β`, so `β` is an infinite ordinal and `κ` injects into `β` by shifting `ω`!
    have hβM : β ∈ M := TransitiveModel.trans hκM hβ
    have hWsub : ZFSet.omega ⊆ β := by
      intro x hx
      have hxs : insert x x ∈ ZFSet.omega := ZFSet.omega_succ hx
      have hxsk : insert x x ∈ insert β β := heq ▸ hinf hxs
      rcases ZFSet.mem_insert_iff.mp hxsk with hEq | hlt'
      · exact hEq ▸ ZFSet.mem_insert x x
      · exact hβOrd.isTransitive.mem_trans (ZFSet.mem_insert x x) hlt'
    -- Injection `insert β β ↪ β`: `β ↦ ∅`, `n ∈ ω ↦ insert n n`, `x ∈ β \ ω ↦ x`!
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    let f := ZFSet.sep (fun p => ∃ x ∈ insert β β, ∃ y ∈ β, p = ZFSet.pair x y ∧
        ((x = β ∧ y = ∅) ∨
         (x ∈ ZFSet.omega ∧ y = insert x x) ∨
         (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x))) (ZFSet.prod (insert β β) β)
    have hfM : f ∈ M := by
      have hP : Definable1 M (fun p => ∃ x ∈ insert β β, ∃ y ∈ β, p = ZFSet.pair x y ∧
          ((x = β ∧ y = ∅) ∨
           (x ∈ ZFSet.omega ∧ y = insert x x) ∨
           (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x))) :=
        ((Delta0Pred.bex_const hTrans (TransitiveModel.insert_mem hβM hβM)
          (Delta0Pred.bex_const hTrans hβM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              ((((Delta0Pred.eq hNe 2 0).spec hβM).and (Delta0Pred.isEmpty hTrans hNe 0)).or
                (((Delta0Pred.mem_const hW 1).and (Delta0Pred.isSucc hTrans hNe 1 0)).or
                  (((Delta0Pred.mem_const hβM 1).and (Delta0Pred.mem_const hW 1).not).and
                    (Delta0Pred.eq hNe 0 1))))))).toDefinable).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, and_assoc]
      exact TransitiveModel.sep_mem_of_definable hP
        (TransitiveModel.prod_mem (TransitiveModel.insert_mem hβM hβM) hβM)
    have hmem : ∀ x y, ZFSet.pair x y ∈ f ↔ x ∈ insert β β ∧ y ∈ β ∧
        ((x = β ∧ y = ∅) ∨
         (x ∈ ZFSet.omega ∧ y = insert x x) ∨
         (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x)) := by
      intro x y
      simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨⟨hx, hy⟩, x', _, y', _, hp, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hx, hy, h⟩
      · rintro ⟨hx, hy, h⟩; exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, h⟩
    have hβnw : β ∉ ZFSet.omega := fun h => ZFSet.mem_irrefl β (hWsub h)
    have h0β : (∅ : ZFSet.{u}) ∈ β := hWsub ZFSet.omega_zero
    have hinj : IsInjection (insert β β) β f := by
      refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxβ
        · refine ⟨∅, (hmem _ _).mpr ⟨hx, h0β, Or.inl ⟨rfl, rfl⟩⟩, fun y hy => ?_⟩
          obtain ⟨_, _, ⟨_, rfl⟩ | ⟨hw, _⟩ | ⟨hself, _, _⟩⟩ := (hmem _ _).mp hy
          · rfl
          · exact (hβnw hw).elim
          · exact (ZFSet.mem_irrefl _ hself).elim
        · by_cases hxw : x ∈ ZFSet.omega
          · refine ⟨insert x x, (hmem _ _).mpr ⟨hx, hWsub (ZFSet.omega_succ hxw),
              Or.inr (Or.inl ⟨hxw, rfl⟩)⟩, fun y hy => ?_⟩
            obtain ⟨_, _, ⟨rfl, _⟩ | ⟨_, rfl⟩ | ⟨_, hnw, _⟩⟩ := (hmem _ _).mp hy
            · exact (ZFSet.mem_irrefl _ hxβ).elim
            · rfl
            · exact (hnw hxw).elim
          · refine ⟨x, (hmem _ _).mpr ⟨hx, hxβ, Or.inr (Or.inr ⟨hxβ, hxw, rfl⟩)⟩, fun y hy => ?_⟩
            obtain ⟨_, _, ⟨rfl, _⟩ | ⟨hw, _⟩ | ⟨_, _, rfl⟩⟩ := (hmem _ _).mp hy
            · exact (ZFSet.mem_irrefl _ hxβ).elim
            · exact (hxw hw).elim
            · rfl
      · obtain ⟨_, _, ⟨rfl, rfl⟩ | ⟨hw₁, rfl⟩ | ⟨hβ₁, hnw₁, rfl⟩⟩ := (hmem _ _).mp h₁ <;>
          obtain ⟨_, _, ⟨rfl, hy₂⟩ | ⟨hw₂, hy₂⟩ | ⟨hβ₂, hnw₂, hy₂⟩⟩ := (hmem _ _).mp h₂
        · rfl
        · exact (ZFSet.notMem_empty _ (hy₂ ▸ ZFSet.mem_insert x₂ x₂)).elim
        · exact (hnw₂ (hy₂ ▸ ZFSet.omega_zero)).elim
        · exact (ZFSet.notMem_empty _ (hy₂.symm ▸ ZFSet.mem_insert x₁ x₁)).elim
        · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hw₁
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw₂
          have := zfNat_injective (show zfNat (m + 1) = zfNat (n + 1) from hy₂)
          exact congrArg zfNat (Nat.succ.inj this)
        · exact (hnw₂ (hy₂ ▸ ZFSet.omega_succ hw₁)).elim
        · exact (hnw₁ (hy₂.symm ▸ ZFSet.omega_zero)).elim
        · exact (hnw₁ (hy₂.symm ▸ ZFSet.omega_succ hw₂)).elim
        · exact hy₂
    exact hκ.2 β hβ (heq ▸ ⟨f, hfM, hinj⟩)
  · exfalso
    rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκβ
    · exact ZFSet.mem_irrefl _ hβ
    · exact ZFSet.mem_irrefl _ (hκ.1.isTransitive.mem_trans hκβ hβ)

/-- `ω₁^M`: the first uncountable cardinal inside `M`. -/
def aleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  cardSuccIn M ZFSet.omega

/-- `ω₂^M`: the cardinal successor of `ω₁^M` inside `M`. -/
def aleph2In (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  cardSuccIn M (aleph1In M)

theorem aleph1In_mem : aleph1In M ∈ M := cardSuccIn_mem TransitiveModel.omega_mem

theorem isOrdinal_aleph1In : ZFSet.IsOrdinal (aleph1In M) :=
  isOrdinal_cardSuccIn TransitiveModel.omega_mem

theorem isCardinalIn_aleph1In : IsCardinalIn M (aleph1In M) :=
  isCardinalIn_cardSuccIn TransitiveModel.omega_mem

theorem not_isCountableIn_aleph1In : ¬ IsCountableIn M (aleph1In M) :=
  not_hasInjectionIn_cardSuccIn TransitiveModel.omega_mem

theorem isCountableIn_of_mem_aleph1In {α : ZFSet.{u}} (hα : α ∈ aleph1In M) :
    IsCountableIn M α :=
  hasInjectionIn_of_mem_cardSuccIn TransitiveModel.omega_mem hα

theorem omega_mem_aleph1In : ZFSet.omega.{u} ∈ aleph1In M :=
  mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega

theorem omega_subset_aleph1In : ZFSet.omega.{u} ⊆ aleph1In M :=
  (isOrdinal_aleph1In (M := M)).isTransitive _ omega_mem_aleph1In

theorem isLimitOrdinal_aleph1In : IsLimitOrdinal (aleph1In M) :=
  isLimitOrdinal_of_isCardinalIn aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In

/-- Uniqueness characterization of `ω₁^M`: the unique uncountable ordinal in `M` whose every
element is countable in `M`. -/
theorem eq_aleph1In_of_char {κ : ZFSet.{u}} (_hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hunc : ¬ IsCountableIn M κ) (hmem : ∀ α ∈ κ, IsCountableIn M α) :
    κ = aleph1In M := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd (isOrdinal_aleph1In (M := M)) with hlt | heq | hgt
  · exact (hunc (isCountableIn_of_mem_aleph1In hlt)).elim
  · exact heq
  · exact (not_isCountableIn_aleph1In (hmem _ hgt)).elim

theorem aleph2In_mem : aleph2In M ∈ M := cardSuccIn_mem aleph1In_mem

theorem isOrdinal_aleph2In : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_cardSuccIn aleph1In_mem

theorem isCardinalIn_aleph2In : IsCardinalIn M (aleph2In M) := isCardinalIn_cardSuccIn aleph1In_mem

theorem not_hasInjectionIn_aleph2In_aleph1In : ¬ HasInjectionIn M (aleph2In M) (aleph1In M) :=
  not_hasInjectionIn_cardSuccIn aleph1In_mem

theorem aleph1In_mem_aleph2In : aleph1In M ∈ aleph2In M :=
  mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In

theorem isLimitOrdinal_aleph2In : IsLimitOrdinal (aleph2In M) :=
  isLimitOrdinal_of_isCardinalIn aleph2In_mem isCardinalIn_aleph2In
    (fun _ hx => (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In
      (omega_subset_aleph1In hx))

/-- The Continuum Hypothesis inside `M`: `𝒫^M(ω)` injects into `ω₁^M` inside `M`
(equivalently, `ω₁^M` surjects onto `𝒫^M(ω)` inside `M`). -/
def CHIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph1In M)

theorem chIn_iff_hasSurjectionIn :
    CHIn M ↔ HasSurjectionIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
  have hPM := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have hEmptyP : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
      ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
  exact ⟨hasSurjectionIn_of_hasInjectionIn hPM aleph1In_mem hEmptyP,
    hasInjectionIn_of_hasSurjectionIn hPM aleph1In_mem⟩

end Cardinals

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Internal.Poset
section _Consolidated_002

/-!
# Forcing Posets inside Transitive Models

This file defines forcing posets `ForcingPoset M` inside a transitive model `M` of ZFC,
following the Kunen / Halbeisen orientation:

* `poset.Le p q` (`p ≤ q`) means `p` is **stronger than** (extends) `q`.
* `poset.one` is the **weakest (largest)** condition (`∀ p ∈ P, p ≤ one`).

It also defines compatibility, density, density below a condition, antichains, and maximal
antichains, together with their `Delta0Pred` definability lemmas.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A forcing poset `(P, ≤, 1)` inside a transitive model `M` of ZFC.
We follow Kunen/Halbeisen: `pair p q ∈ le` (`p ≤ q`) means `p` extends / is stronger than `q`,
and `one` is the weakest (top) condition. -/
structure ForcingPoset (M : Set ZFSet.{u}) [TransitiveModel M] : Type (u + 1) where
  /-- The set of forcing conditions. -/
  P : ZFSet.{u}
  /-- The preorder relation `≤` as a subset of `P × P`. -/
  le : ZFSet.{u}
  /-- The weakest (top) condition `1 ∈ P`. -/
  one : ZFSet.{u}
  /-- `P` belongs to `M`. -/
  P_mem : P ∈ M
  /-- `le` belongs to `M`. -/
  le_mem : le ∈ M
  /-- `one` belongs to `M`. -/
  one_mem : one ∈ M
  /-- `one ∈ P`. -/
  one_mem_P : one ∈ P
  /-- `le ⊆ P × P`. -/
  le_subset : le ⊆ ZFSet.prod P P
  /-- Reflexivity on `P`. -/
  le_refl : ∀ p ∈ P, ZFSet.pair p p ∈ le
  /-- Transitivity. -/
  le_trans : ∀ ⦃p q r⦄, ZFSet.pair p q ∈ le → ZFSet.pair q r ∈ le → ZFSet.pair p r ∈ le
  /-- `one` is above every condition in `P`. -/
  le_one : ∀ p ∈ P, ZFSet.pair p one ∈ le

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)

/-- `poset.Le p q` means `p ≤ q` (`p` is stronger than `q`). -/
def Le (p q : ZFSet.{u}) : Prop := ZFSet.pair p q ∈ poset.le

theorem Le.mem_left {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Le p q) : p ∈ poset.P :=
  (ZFSet.pair_mem_prod.mp (poset.le_subset h)).1

theorem Le.mem_right {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Le p q) : q ∈ poset.P :=
  (ZFSet.pair_mem_prod.mp (poset.le_subset h)).2

theorem Le.refl {poset : ForcingPoset M} {p : ZFSet.{u}} (hp : p ∈ poset.P) : poset.Le p p :=
  poset.le_refl p hp

theorem Le.trans {poset : ForcingPoset M} {p q r : ZFSet.{u}}
    (h₁ : poset.Le p q) (h₂ : poset.Le q r) : poset.Le p r :=
  poset.le_trans h₁ h₂

theorem le_one' {poset : ForcingPoset M} {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    poset.Le p poset.one :=
  poset.le_one p hp

/-- Two conditions are compatible if they have a common extension in `P`. -/
def Compat (p q : ZFSet.{u}) : Prop :=
  ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q

/-- Two conditions are incompatible (`p ⊥ q`) if they have no common extension. -/
def Incompat (p q : ZFSet.{u}) : Prop :=
  ¬ poset.Compat p q

theorem Compat.symm {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Compat p q) :
    poset.Compat q p :=
  let ⟨r, hr, h₁, h₂⟩ := h; ⟨r, hr, h₂, h₁⟩

theorem Compat.refl {poset : ForcingPoset M} {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    poset.Compat p p :=
  ⟨p, hp, poset.le_refl p hp, poset.le_refl p hp⟩

theorem Compat.of_le {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Le p q) :
    poset.Compat p q :=
  ⟨p, h.mem_left, poset.le_refl p h.mem_left, h⟩

/-- A set `D` is dense in `poset` if every condition has an extension in `D`. -/
def IsDense (D : ZFSet.{u}) : Prop :=
  ∀ p ∈ poset.P, ∃ q ∈ D, poset.Le q p

/-- A set `D` is dense below `p` if every extension of `p` has a further extension in `D`. -/
def IsDenseBelow (p D : ZFSet.{u}) : Prop :=
  ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ D, poset.Le r q

theorem IsDense.denseBelow {poset : ForcingPoset M} {D : ZFSet.{u}} (hD : poset.IsDense D)
    (p : ZFSet.{u}) : poset.IsDenseBelow p D :=
  fun q hq _ => hD q hq

theorem IsDenseBelow.mono {poset : ForcingPoset M} {p q D : ZFSet.{u}}
    (hD : poset.IsDenseBelow p D) (hqp : poset.Le q p) : poset.IsDenseBelow q D :=
  fun r hr hrq => hD r hr (hrq.trans hqp)

/-- An antichain is a subset of `P` whose distinct elements are pairwise incompatible. -/
def IsAntichain (A : ZFSet.{u}) : Prop :=
  A ⊆ poset.P ∧ ∀ p ∈ A, ∀ q ∈ A, p ≠ q → poset.Incompat p q

/-- A maximal antichain is an antichain compatible with every condition in `P`. -/
def IsMaxAntichain (A : ZFSet.{u}) : Prop :=
  poset.IsAntichain A ∧ ∀ p ∈ poset.P, ∃ q ∈ A, poset.Compat p q

/-! ### `Δ₀` Definability of Poset Relations -/

theorem delta0_le (i j : ℕ) : Delta0Pred M (fun ρ => poset.Le (ρ i) (ρ j)) :=
  Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty poset.le_mem i j

theorem delta0_compat (i j : ℕ) : Delta0Pred M (fun ρ => poset.Compat (ρ i) (ρ j)) :=
  Delta0Pred.bex_const TransitiveModel.trans poset.P_mem
    ((poset.delta0_le 0 (i + 1)).and (poset.delta0_le 0 (j + 1)))

theorem delta0_incompat (i j : ℕ) : Delta0Pred M (fun ρ => poset.Incompat (ρ i) (ρ j)) :=
  (poset.delta0_compat i j).not

theorem delta0_isAntichain (i : ℕ) : Delta0Pred M (fun ρ => poset.IsAntichain (ρ i)) := by
  have h1 : Delta0Pred M (fun ρ => ∀ p ∈ ρ i, p ∈ poset.P) :=
    Delta0Pred.ball TransitiveModel.trans i (Delta0Pred.mem_const poset.P_mem 0)
  have h2 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ i, ∀ q ∈ ρ i, p ≠ q → poset.Incompat p q) :=
    Delta0Pred.ball TransitiveModel.trans i
      (Delta0Pred.ball TransitiveModel.trans (i + 1)
        ((Delta0Pred.eq TransitiveModel.nonempty 1 0).not.imp (poset.delta0_incompat 1 0)))
  exact (h1.and h2).of_iff fun _ _ => Iff.rfl

end ForcingPoset

end TopologyByExample.Forcing

end
end _Consolidated_002
