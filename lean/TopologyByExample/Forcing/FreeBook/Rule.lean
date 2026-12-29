/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Basic
public import TopologyByExample.Forcing.FreeHechler.Presentation
public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.IndependentSplitting.GenericBook
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Reading all the tables at a stage

The rule for a designated free set stage asks for one thin relation containing the images
of all the thin relations read from this level's decision tables. Use a specified default
order at the remaining stages and also when the common relation is empty.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel TreePoset FreeBranches FreePoset IndependentSplitting

/-- The thin relations read from the family of tables `d` by the filter `G` embed into `U`. -/
@[expose] def Covers (V : Set ZFSet.{u}) [TransitiveModel V] (d G U : ZFSet.{u}) : Prop :=
  ∀ x ∈ d, ∀ S ∈ V,
    (∀ a ∈ aleph1In V, ∀ b ∈ aleph1In V,
      ZFSet.pair a b ∈ S ↔ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ x) →
    Thin V S → ∃ e ∈ V, Embeds V S e U

variable {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- At default stages use the order prescribed by the formula and its parameter. -/
@[expose] def Default (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (V : Set ZFSet.{u}) [TransitiveModel V] (R a : ZFSet.{u}) : Prop :=
  Φ V (FSBook.env R (aleph1In V) a)

/-- A copy of the order for a nonempty common relation. -/
@[expose] def Uses (V : Set ZFSet.{u}) [TransitiveModel V] (U R : ZFSet.{u}) : Prop :=
  U ≠ ∅ ∧ ∃ e ∈ V, IsCopy (freeParts V U) (promises V U) R (aleph1In V) e

/-- The relation chosen at `α`, where the value of `J` designates the kind of stage. -/
@[expose] def Rule (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (V : Set ZFSet.{u}) [TransitiveModel V] (R G α D J a : ZFSet.{u}) : Prop :=
  (apply J α = ∅ ∧ Default Φ V R a) ∨
  (apply J α ≠ ∅ ∧ ∃ U ∈ V, Thin V U ∧ Covers V (apply D α) G U ∧
    ((U = ∅ ∧ Default Φ V R a) ∨ Uses V U R))

private theorem uniform_embeds : Uniform.{u} fun V _ ρ ↦ Embeds V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 1 ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ IsFunction (ρ 1) ∧
      (∀ α ∈ aleph1In V, ∀ x ∈ aleph1In V, ∀ β ∈ aleph1In V, ∀ y ∈ aleph1In V,
        ZFSet.pair α x ∈ ρ 1 → ZFSet.pair β y ∈ ρ 1 → α ∈ β →
          x ∈ y ∧ (ZFSet.pair α β ∈ ρ 0 → ZFSet.pair x y ∈ ρ 2)) ∧
      (∀ β ∈ aleph1In V, ∀ y ∈ aleph1In V, ∀ x ∈ aleph1In V,
        ZFSet.pair β y ∈ ρ 1 → ZFSet.pair x y ∈ ρ 2 →
          ∃ α ∈ aleph1In V, ZFSet.pair α x ∈ ρ 1 ∧ ZFSet.pair α β ∈ ρ 0) ∧
      (∀ t ∈ V, FinitePartIn V (aleph1In V) t → ∀ γ ∈ aleph1In V,
        ∃ β ∈ aleph1In V, ∃ y ∈ aleph1In V, ZFSet.pair β y ∈ ρ 1 ∧ γ ∈ β ∧ γ ∈ y ∧
          ∀ x ∈ t, ZFSet.pair x y ∉ ρ 2) := by
    unfold FinitePartIn
    uform_auto
  apply h.of_iff
  intro V _ ρ _
  constructor
  · rintro ⟨hs, hf, h, hp, ha⟩
    refine ⟨hs, hf, fun h1 h2 ↦ ?_, hp, ha⟩
    obtain ⟨hα, hx⟩ := ZFSet.pair_mem_prod.mp (hs h1)
    obtain ⟨hβ, hy⟩ := ZFSet.pair_mem_prod.mp (hs h2)
    exact h _ hα _ hx _ hβ _ hy h1 h2
  · exact fun e ↦ ⟨e.sub, e.func, fun _ _ _ _ _ _ _ _ ↦ e.step, e.pull, e.above⟩

theorem uniform_covers : Uniform.{u} fun V _ ρ ↦ Covers V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Covers
  uform_auto [uniform_thin, uniform_embeds]

private theorem uniform_uses : Uniform.{u} fun V _ ρ ↦ Uses V (ρ 0) (ρ 1) := by
  unfold Uses promises
  uform_auto [uniform_isCopy, term_free, term_bounded]

private theorem uniform_default (hΦ : PureFormula Φ) : Uniform fun V _ ρ ↦
    Default Φ V (ρ 0) (ρ 1) := by
  have hh := (Uniform.of_pure hΦ).reindex (fun | 0 => 1 | 1 => 0 | _ + 2 => 2)
  refine (Uniform.subst (F := fun V _ ↦ aleph1In V) (fun _ _ ↦ aleph1In_mem)
    uniform_aleph1 hh).of_iff fun V _ ρ _ ↦ ?_
  apply iff_of_eq
  apply congrArg (Φ V)
  funext i
  match i with
  | 0 | 1 | _ + 2 => rfl

private def AtStage (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ α ∈ V, ∃ D ∈ V, ∃ J ∈ V, ∃ a ∈ V, ρ 3 = ZFSet.pair α (ZFSet.pair D (ZFSet.pair J a)) ∧
    Rule Φ V (ρ 0) (ρ 1) α D J a

private theorem uniform_stage (hΦ : PureFormula Φ) : Uniform fun V _ ρ ↦ AtStage Φ V ρ := by
  have hd := uniform_default hΦ
  unfold AtStage Rule
  uform_auto [hd, uniform_thin, uniform_covers, uniform_uses]

/-- A single formula for the whole rule with the ordinal, decision tables and schedule
supplied in the parameter of the iteration. -/
theorem exists_rule (hΦ : PureFormula Φ) :
    ∃ Ψ, PureFormula.{u} Ψ ∧ ∀ (V : Set ZFSet.{u}) [TransitiveModel V]
      (R G α D J a : ZFSet.{u}), R ∈ V → G ∈ V → α ∈ V → D ∈ V → J ∈ V → a ∈ V →
      (Ψ V (stageEnv R G (aleph1In V) (ZFSet.pair α (ZFSet.pair D (ZFSet.pair J a)))) ↔
        Rule Φ V R G α D J a) := by
  obtain ⟨φ, hφ⟩ := uniform_stage hΦ
  refine ⟨fun V ρ ↦ Realize V φ ρ, ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩, ?_⟩
  intro V _ R G α D J a hr hg ha hd hj hm
  have hρ : ∀ i, stageEnv R G (aleph1In V) (ZFSet.pair α (ZFSet.pair D (ZFSet.pair J a))) i ∈ V
    | 0 => hr
    | 1 => hg
    | 2 => aleph1In_mem
    | _ + 3 => pair_mem ha (pair_mem hd (pair_mem hj hm))
  refine (hφ V _ hρ).trans ?_
  constructor
  · rintro ⟨α', -, D', -, J', -, a', -, he, h⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp
      (show ZFSet.pair α (ZFSet.pair D (ZFSet.pair J a)) =
        ZFSet.pair α' (ZFSet.pair D' (ZFSet.pair J' a')) from he)
    obtain ⟨rfl, he''⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he''
    exact h
  · exact fun h ↦ ⟨α, ha, D, hd, J, hj, a, hm, rfl, h⟩

end TopologyByExample.Forcing.FreeBook
