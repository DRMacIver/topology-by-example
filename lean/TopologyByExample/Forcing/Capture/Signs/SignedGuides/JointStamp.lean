/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Stamp
public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Answers
import TopologyByExample.Forcing.FormulaMeta.Combinators

/-!
# Uniform certificates for signed guides

The same tuple as in the level construction records the array domain,
two rankings, two tables, transversals and a club. For joint tests the
arrays have configuration inputs, and the order on the arrays is the
restriction of the order on all tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel PartitionForcing Capture.Trace Germ Program TreePoset CaptureFormula
open FormulaMeta (term_prod term_restrict)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B D U l Ω r q w J T : ZFSet.{u}} {N : Device.{u}}

/-- The internal comparison and sign requirements for a guide. -/
def Certified (V : Set ZFSet.{u}) (N : Device.{u}) (S B D Ω w q J U A r s E Q c b : ZFSet.{u}) :=
  A = arraysOn S B S ∧ IsInjection B Ω r ∧ s = restrict r A ∧
    ZFSet.IsFunc (ZFSet.prod A A) B E ∧ ZFSet.IsFunc A B Q ∧
    (∀ f ∈ A, ∀ g ∈ A, ∀ x ∈ S, ∀ y ∈ S, same E f g x y ↔ Equal U f g x y) ∧
    (∀ f ∈ A, ∀ x ∈ S, ∀ y ∈ S, fixed Q f x y ↔ Principal U f x y) ∧
    Levels.Standard S B r A E c ∧ Rule.Club Ω b ∧
    ∀ δ ∈ b, AtRow V N S B D A r s w q J U E Q c δ

/-- A specified tuple certifies all the answers of the guide. -/
def Stamped (V : Set ZFSet.{u}) (N : Device.{u}) (S B D Ω w q J U T : ZFSet.{u}) :=
  ∃ A ∈ V, ∃ r ∈ V, ∃ s ∈ V, ∃ E ∈ V, ∃ Q ∈ V, ∃ c ∈ V, ∃ b ∈ V,
    T = Rule.stamp A r s E Q c b ∧ Certified V N S B D Ω w q J U A r s E Q c b

/-- The guide has an internal tuple certifying the sign requirements. -/
def Signed (V : Set ZFSet.{u}) (N : Device.{u}) (S B D Ω w q J U : ZFSet.{u}) :=
  ∃ T ∈ V, Stamped V N S B D Ω w q J U T

/-- The pool named in a row already belongs to the smaller model. Thus a
certificate for the same tests and height still works in the larger model. -/
theorem Signed.mono {W : Set ZFSet.{u}} (h : Signed V N S B D (aleph1In V) w q J U)
    (hv : V ⊆ W) (hj : J ∈ V) : Signed W N S B D (aleph1In V) w q J U := by
  obtain ⟨T, ht, A, ha, r, hr, s, hs, E, he, Q, hQ, c, hc, b, hb, e,
    a, i, d, f, g, v, u, t, club, rows⟩ := h
  refine ⟨T, hv ht, A, hv ha, r, hv hr, s, hv hs, E, hv he, Q, hv hQ, c, hv hc, b, hv hb,
    e, a, i, d, f, g, v, u, t, club, ?_⟩
  intro δ hδ k hk Z hz Y _ hY
  exact rows δ hδ k hk Z hz Y (Levels.row_pool hj (club.1 hδ) hY) hY

theorem joint_arrays {s t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : Term s) (ht : Term t) :
    Term fun V _ ρ ↦ arraysOn (s V ρ) (t V ρ) (s V ρ) := by
  have hm (V : Set ZFSet.{u}) [TransitiveModel V] (x) (hx : x ∈ V) (y) (hy : y ∈ V) :
      arraysOn x y x ∈ V := by
    have hp := prod_mem hx hx
    exact sep_mem_of_definable (by zfdef) hy
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = arraysOn (ρ 1) (ρ 2) (ρ 1) := by
    refine by_members₂ (f := fun _ _ x y ↦ arraysOn x y x) hm ?_
    have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ρ 2 ∧
        ZFSet.IsFunc (ZFSet.prod (ρ 1) (ρ 1)) (ρ 1) (ρ 0) := by uform [term_prod]
    exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_sep.symm
  exact ⟨fun V _ ρ h ↦ hm V _ (hs.mem V ρ h) _ (ht.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = arraysOn x z x) h (.var 0) hs.shift ht.shift⟩

theorem certified_formula (N : Device.{u}) (S B D Ω w q J U A r s E Q c b : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Certified V N (ρ S) (ρ B) (ρ D) (ρ Ω) (ρ w) (ρ q) (ρ J)
      (ρ U) (ρ A) (ρ r) (ρ s) (ρ E) (ρ Q) (ρ c) (ρ b) := by
  unfold Certified Equal Principal same fixed Large row atLetter Rule.Club
  uform [joint_arrays, injection, term_restrict, term_prod, Term.value, Rule.standard,
    at_row_formula N]

theorem stamped_formula (N : Device.{u}) (S B D Ω w q J U T : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Stamped V N (ρ S) (ρ B) (ρ D) (ρ Ω) (ρ w) (ρ q) (ρ J)
      (ρ U) (ρ T) := by
  unfold Stamped Rule.stamp CaptureFormula.pack
  uform [certified_formula N]

theorem signed_formula (N : Device.{u}) (S B D Ω w q J U : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Signed V N (ρ S) (ρ B) (ρ D) (ρ Ω) (ρ w) (ρ q) (ρ J) (ρ U) := by
  unfold Signed
  uform [stamped_formula N]

theorem signed_of_answers (p : JointStation V S X B U l) (hr : Ranked V B r)
    (hp : p.s = restrict r (arraysOn S B S))
    (hst : Levels.Standard S B r (arraysOn S B S) p.E p.c)
    (hh : ∀ᶠ δ in clubs V, AtRow V N S B D (arraysOn S B S) r p.s p.w q J U p.E p.Q p.c δ) :
    Signed V N S B D (aleph1In V) p.w q J U := by
  obtain ⟨b, hb, hb', he⟩ := hh
  have he' := Rule.stamp_mem p.book.arrays hr.graph p.book.ranks p.tables.eq_mem
    p.tables.fix_mem p.book.choices hb
  exact ⟨_, he', _, p.book.arrays, _, hr.graph, _, p.book.ranks, _, p.tables.eq_mem,
    _, p.tables.fix_mem, _, p.book.choices, _, hb, rfl, rfl, hr.inj, hp, p.tables.eq_graph,
    p.tables.fix_graph, fun _ hf _ hg _ hx _ hy ↦ p.tables.eq hf hg hx hy,
    fun _ hf _ hx _ hy ↦ p.tables.fix hf hx hy, hst, hb', he⟩

end TopologyByExample.Forcing.CaptureSmall.JointCheck
