/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Combine
public import TopologyByExample.Forcing.Capture.Frame.Base.Meeting
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Internal families of tests

We keep track of the distinction between an externally countable family and
a countable family in a transitive model. Only unions of the latter kind are
needed. The individual tests are coded by their extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A test is readable after any substitution of expressions. -/
theorem Test.unary {R : ZFSet.{u} → Prop} (hr : Test S B R) (h : Algebra S B) : Unary S B R :=
  Read.of_iff h.toDomain (Read.pred h hr (.var 0)) fun _ hρ ↦
    ZFSet.mem_sep.trans (and_iff_right (hρ 0))

/-- The binary predicate described by a set of ordered pairs. -/
def row (g u l : ZFSet.{u}) : Prop := ZFSet.pair u l ∈ g

/-- The test coding a binary predicate. -/
def code (S : ZFSet.{u}) (Γ : ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ Γ (unpack z).1 (unpack z).2) S

/-- Coded binary tests are readable. -/
theorem binary_row (h : Algebra S B) (ha : A ∈ B) : Binary S B (row A) :=
  Read.pred h ha (.pair (.var 0) (.var 1))

/-- Evaluation at a pair recovers the original predicate. -/
theorem row_code (h : Domain S) (hx : x ∈ S) (hy : y ∈ S) :
    row (code S Γ) x y ↔ Γ x y := by
  simp only [row, code, ZFSet.mem_sep, unpack_pair, and_iff_right (h.pair hx hy)]

/-- A family of tests in the model, of size at most ℵ₁ and closed under internal
countable unions. -/
structure Stored (V : Set ZFSet.{u}) [TransitiveModel V] (S B : ZFSet.{u}) : Prop where
  /-- The domain belongs to the model. -/
  domain : S ∈ V
  /-- The set of tests belongs to the model. -/
  tests : B ∈ V
  /-- Tests can be enumerated in at most ℵ₁ steps. -/
  size : HasInjectionIn V B (aleph1In V)
  /-- Closure under countable unions in the model. -/
  join : ∀ C ∈ V, C ⊆ B → IsCountableIn V C → ZFSet.sUnion C ∈ B

namespace Stored

variable [TransitiveModel V] {C : ZFSet.{u}}

/-- A definable countable union of tests. -/
theorem union (h : Stored V S B) (hc : C ∈ V) (hcnt : IsCountableIn V C)
    (hd : Definable2 V Γ) (ht : ∀ a ∈ C, Test S B (Γ a)) :
    Test S B fun z ↦ ∃ a ∈ C, Γ a z := by
  have hs := h.domain
  let R (a b : ZFSet.{u}) := b ⊆ S ∧ ∀ z ∈ S, z ∈ b ↔ Γ a z
  have hr : Definable2 V R := by unfold R; zfdef [hd]
  obtain ⟨f, hf, hff, hfr⟩ := exists_selector_of_definable hc h.tests hr
    (fun a ha ↦ ⟨_, ht a ha, ZFSet.sep_subset, fun z hz ↦ ZFSet.mem_sep.trans
      (and_iff_right hz)⟩)
  have hrn (b) (hb : b ∈ ran f) : ∃ a ∈ C, R a b := by
    obtain ⟨a, ha⟩ := mem_ran.mp hb
    have ha' := (ZFSet.pair_mem_prod.mp (hff.1 ha)).1
    exact ⟨a, ha', apply_eq_of_mem (isFunction_of_isFunc hff) ha ▸ hfr a ha'⟩
  have heq : ZFSet.sep (fun z ↦ ∃ a ∈ C, Γ a z) S = ZFSet.sUnion (ran f) := by
    ext z
    rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨hz, a, ha, he⟩
      exact ⟨_, mem_ran.mpr ⟨a, pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ ha)⟩, ((hfr a ha).2 _ hz).mpr he⟩
    · rintro ⟨b, hb, hz⟩
      obtain ⟨a, ha, hr⟩ := hrn b hb
      exact ⟨hr.1 hz, a, ha, (hr.2 _ (hr.1 hz)).mp hz⟩
  unfold Test
  rw [heq]
  refine h.join _ (ran_mem hf) ?_ (hasInjectionIn_trans (ran_mem hf) hc omega_mem
    (hasInjectionIn_ran_of_func hc hf hff) hcnt)
  intro b hb
  obtain ⟨a, ha⟩ := mem_ran.mp hb
  exact (ZFSet.pair_mem_prod.mp (hff.1 ha)).2

/-- Every internally countable set of configurations is a test. -/
theorem countable (h : Stored V S B) (ha : Algebra S B) (hc : C ∈ V)
    (hcnt : IsCountableIn V C) (hcs : C ⊆ S) : C ∈ B := by
  have hd : Definable2 V (fun a b ↦ a = b) := by zfdef
  have ht := h.union hc hcnt hd (fun a h' ↦ ha.eq (.const (hcs h')) .var)
  have he : ZFSet.sep (fun z ↦ ∃ a ∈ C, a = z) S = C := by
    ext z
    simp only [ZFSet.mem_sep, exists_eq_right, and_iff_right_of_imp (fun hz ↦ hcs hz)]
  rwa [← he]

/-- In particular, any real in the model is a test. -/
theorem real (h : Stored V S B) (ha : Algebra S B) (hc : C ∈ V) (hsub : C ⊆ ZFSet.omega) :
    C ∈ B := h.countable ha hc (hasInjectionIn_of_subset hc hsub) fun _ he ↦ ha.nat (hsub he)

/-- Any binary relation on the natural numbers in the model is a test. -/
theorem pairs (h : Stored V S B) (ha : Algebra S B) (hc : C ∈ V)
    (hsub : C ⊆ ZFSet.prod ZFSet.omega ZFSet.omega) : C ∈ B := by
  refine h.countable ha hc (isCountableIn_of_subset hc (prod_mem omega_mem omega_mem)
    hsub hasInjectionIn_omega_prod_omega) ?_
  intro z hz
  obtain ⟨u, hu, l, hl, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  exact ha.pair (ha.nat hu) (ha.nat hl)

end Stored

end Trace

end TopologyByExample.Forcing.Capture
