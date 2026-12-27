/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Attr
public import TopologyByExample.Forcing.FormulaMeta.Combinators
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# Standard `@[zf_formula]` and `@[zf_term]` library registrations

Registers the core `PureDelta0`, `PureFormula`, `TreePoset.Uniform`, and
`CaptureFormula.Term` lemmas from `FormulaMeta.Combinators` and
`CaptureFormula` into the persistent `@[zf_formula]` and `@[zf_term]`
environment extensions. The tests import this module, which checks that the
extensions persist across modules.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FormulaMeta

open TransitiveModel TreePoset CaptureFormula

/-! ### Additional `PureDelta0` / `PureFormula` standard predicates -/

/-- `IsInjection (ρ a) (ρ b) (ρ f)` is `PureDelta0`. -/
@[zf_formula]
theorem d0_isInjection (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f)) := by
  refine ((PureDelta0.isFunc a b f).and
    (PureDelta0.ball a (PureDelta0.ball (a + 1) (PureDelta0.ball (b + 2)
      ((PureDelta0.pair_mem 2 0 (f + 3)).imp
        ((PureDelta0.pair_mem 1 0 (f + 3)).imp (PureDelta0.eq 2 1))))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsInjection]

/-- `HasInjectionIn T (ρ a) (ρ b)` is `PureFormula`. -/
@[zf_formula]
theorem pf_hasInjectionIn (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) := by
  refine (PureFormula.ex (d0_isInjection (a + 1) (b + 1) 0).toPureFormula).of_iff
    fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, HasInjectionIn]

/-- `ρ a` is transitive (`∀ x ∈ ρ a, ∀ y ∈ x, y ∈ ρ a`) is `PureDelta0`. -/
@[zf_formula]
theorem d0_isTransitive (a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ a, ∀ y ∈ x, y ∈ ρ a) := by
  exact PureDelta0.ball a (PureDelta0.ball 0 (PureDelta0.mem 0 (a + 2)))

/-- `ρ p = ZFSet.prod (ρ a) (ρ b)` is `PureDelta0`. -/
@[zf_formula]
theorem d0_isProd (p a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ p = ZFSet.prod (ρ a) (ρ b)) := by
  refine ((PureDelta0.ball p (PureDelta0.bex (a + 1) (PureDelta0.bex (b + 2)
      (PureDelta0.isPair 1 0 2)))).and
    (PureDelta0.ball a (PureDelta0.ball (b + 1) (PureDelta0.bex (p + 2)
      (PureDelta0.isPair 2 1 0))))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_prod]
    exact ⟨h1 z, fun ⟨x, hx, y, hy, hz⟩ ↦ let ⟨w, hw, he⟩ := h2 x hx y hy; hz ▸ he ▸ hw⟩
  · intro he; rw [he]
    exact ⟨fun _ hz ↦ by
        obtain ⟨x, hx, y, hy, h⟩ := ZFSet.mem_prod.mp hz; exact ⟨x, hx, y, hy, h⟩,
      fun x hx y hy ↦ ⟨ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl⟩⟩

/-- `ρ p = ρ a ∩ ρ b` is `PureDelta0`. -/
@[zf_formula]
theorem d0_isInter (p a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ p = ρ a ∩ ρ b) := by
  refine ((PureDelta0.ball p ((PureDelta0.mem 0 (a + 1)).and (PureDelta0.mem 0 (b + 1)))).and
    (PureDelta0.ball a ((PureDelta0.mem 0 (b + 1)).imp (PureDelta0.mem 0 (p + 1))))).of_iff
    fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_inter]
    exact ⟨h1 z, fun ⟨hx, hy⟩ ↦ h2 z hx hy⟩
  · intro he; rw [he]
    exact ⟨fun _ hz ↦ ZFSet.mem_inter.mp hz,
      fun _ hx hy ↦ ZFSet.mem_inter.mpr ⟨hx, hy⟩⟩

/-- `ρ p = ρ a \ ρ b` is `PureDelta0`. -/
@[zf_formula]
theorem d0_isSdiff (p a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ p = ρ a \ ρ b) := by
  refine ((PureDelta0.ball p ((PureDelta0.mem 0 (a + 1)).and (PureDelta0.mem 0 (b + 1)).not)).and
    (PureDelta0.ball a ((PureDelta0.mem 0 (b + 1)).not.imp (PureDelta0.mem 0 (p + 1))))).of_iff
    fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sdiff]
    exact ⟨h1 z, fun ⟨hx, hy⟩ ↦ h2 z hx hy⟩
  · intro he; rw [he]
    exact ⟨fun _ hz ↦ ZFSet.mem_sdiff.mp hz,
      fun _ hx hy ↦ ZFSet.mem_sdiff.mpr ⟨hx, hy⟩⟩

/-- `ρ b` satisfies the cardinal-successor specification of `ρ a` in `T`. -/
@[zf_formula]
theorem pf_isCardSucc (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ZFSet.IsOrdinal (ρ b) ∧ ¬ HasInjectionIn T (ρ b) (ρ a) ∧
      ∀ x ∈ ρ b, HasInjectionIn T x (ρ a)) := by
  refine ((PureDelta0.isOrdinal b).toPureFormula.and
    ((pf_hasInjectionIn b a).not.and (PureFormula.ball b (pf_hasInjectionIn 0 (a + 1))))).of_iff
    fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]

/-! ### Tagging core `Uniform` predicates and `Term` constructors -/

attribute [zf_formula]
  u_isOrdinal u_isLimitOrdinal u_isFunction u_isCountableIn u_isFiniteIn
  u_isCardinalIn u_isClubIn u_isStationaryIn u_chIn u_gchIn u_diamondIn
  u_existsBinarySouslinTreeIn CaptureFormula.injection CaptureFormula.has_injection
  TreePoset.uniform_tree TreePoset.uniform_aleph1 TreePoset.uniform_countable
  TreePoset.uniform_finite

attribute [zf_term]
  term_singleton term_upair term_succ term_union term_inter term_sdiff
  term_prod term_dom term_ran term_restrict term_apply
  term_powersetIn term_funsIn term_cardSuccIn term_aleph2

end TopologyByExample.Forcing.FormulaMeta
