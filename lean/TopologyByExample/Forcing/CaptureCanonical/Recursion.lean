/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureCanonical.Truth
import all TopologyByExample.Forcing.Layer005

/-!
# Uniform well-founded recursion

We will need both the rank of a name and the canonical name of a
ground set. In each case a function on a transitive set witnessing
the recursion gives a formula working in every intermediate model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCanonical

open TransitiveModel TreePoset CaptureFormula CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {R : Requirement.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- A single formula valid throughout the construction can be used as
a definition in any particular universe. -/
theorem definable {F : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform F) : DefinablePred V (F V) := by
  obtain ⟨φ, hv⟩ := h
  refine ⟨φ.reindex (fun n ↦ 2 * n), fun _ ↦ ∅, fun _ ↦ empty_mem V, fun ρ hρ ↦ ?_⟩
  rw [realize_reindex, show interleave ρ (fun _ ↦ ∅) ∘ (fun n ↦ 2 * n) = ρ from
    funext fun n ↦ interleave_even _ _ n]
  exact (hv V ρ hρ).symm

/-- Restriction to an initial part. -/
theorem rest {t r : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) (hr : Term r) : Term fun V _ ρ ↦ restrict (t V ρ) (r V ρ) :=
  ⟨fun V _ ρ hρ ↦ restrict_mem (ht.mem V ρ hρ) (hr.mem V ρ hρ),
    app₃ (R := fun _ _ y f x ↦ y = restrict f x)
      (.bounded (pureDelta0_isRestrict 0 1 2)) (.var 0) ht.shift hr.shift⟩

/-- A function graph, with no prescribed domain or range. -/
theorem function : Uniform.{u} fun _ _ ρ ↦ IsFunction (ρ 0) :=
  .bounded (pureDelta0_isFunction 0)

/-- A formula for the graph of well-founded recursion, given a formula for the step. -/
theorem recursion {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ∀ x ∈ V, ∀ r ∈ V, F x r ∈ V)
    (hd : Uniform fun _ _ ρ ↦ ρ 2 = F (ρ 0) (ρ 1)) :
    Uniform fun _ _ ρ ↦ ρ 0 = wfRec F (ρ 1) := by
  have hv : Uniform fun _ _ ρ ↦ IsWfRecApprox F (ρ 0) := by
    unfold IsWfRecApprox ZFSet.IsTransitive
    uform [function, Term.domain, Term.value]
    exact ⟨fun V _ ρ hρ ↦ hm V _ (hρ 0) _ (restrict_mem (hρ 1) (hρ 0)),
      app₃ (R := fun _ _ x r y ↦ y = F x r) hd (.var 1) (rest (.var 2) (.var 1)) (.var 0)⟩
  have he : Uniform fun V _ ρ ↦ ∃ f ∈ V, IsWfRecApprox F f ∧ ρ 1 ∈ dom f ∧ ρ 0 = apply f (ρ 1) := by
    uform [hv, Term.domain, Term.value]
  refine he.of_iff fun V _ ρ hρ ↦ ?_
  refine ⟨fun ⟨f, _, hf, ha, he⟩ ↦ he.trans (hf.apply_eq ha), fun h ↦ ?_⟩
  obtain ⟨f, hf, ha, hx⟩ := exists_wfRecApprox_mem (hm V) (definable hd) (hρ 1)
  exact ⟨_, hf, ha, hx, h.trans (ha.apply_eq hx).symm⟩

/-- The range of a graph. -/
theorem rangeTerm {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) : Term fun V _ ρ ↦ ran (t V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ran (ρ 1) :=
    by_members (f := fun _ _ ↦ ran) (fun _ _ _ hm ↦ ran_mem hm)
      (.bounded (PureDelta0.mem_ran 0 1))
  exact ⟨fun V _ ρ hρ ↦ ran_mem (ht.mem V ρ hρ),
    app₂ (R := fun _ _ y f ↦ y = ran f) h (.var 0) ht.shift⟩

/-- The ordinal coding the rank of an arbitrary set. -/
theorem rank : Uniform.{u} fun _ _ ρ ↦ ρ 0 = (ρ 1).rank.toZFSet := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 2 = rankStep (ρ 0) (ρ 1) := by
    have hu : Uniform.{u} fun _ _ ρ ↦ ρ 0 = (ρ 1 ∪ ρ 2) := by
      refine by_members₂ (f := fun _ _ a b ↦ a ∪ b)
        (fun _ _ _ ha _ hb ↦ union_mem ha hb) ?_
      simp only [ZFSet.mem_union]
      uform
    unfold rankStep
    exact app₃ (R := fun _ _ z x y ↦ z = x ∪ y) hu (.var 2) (Term.unions (rangeTerm (.var 1)))
      (rangeTerm (.var 1))
  exact (recursion (F := rankStep)
    (fun _ _ _ _ _ hr ↦ union_mem (sUnion_mem (ran_mem hr)) (ran_mem hr))
    h).of_iff fun _ _ _ _ ↦ by rw [wfRec_rankStep_eq]

/-- Check names for an order with empty top. -/
theorem checked : Uniform.{u} fun _ _ ρ ↦ ρ 0 = check ∅ (ρ 1) := by
  refine recursion (F := checkStep ∅)
    (fun _ _ _ _ _ hr ↦ prod_mem (ran_mem hr) (singleton_mem (empty_mem _))) ?_
  have hu : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.prod (ρ 1) {∅} := by
    refine by_members (f := fun _ _ a ↦ ZFSet.prod a {∅})
      (fun _ _ _ ha ↦ prod_mem ha (singleton_mem (empty_mem _))) ?_
    simp only [ZFSet.mem_prod, ZFSet.mem_singleton, exists_eq_left]
    uform
  unfold checkStep
  exact app₂ (R := fun _ _ z x ↦ z = ZFSet.prod x {∅}) hu (.var 2) (rangeTerm (.var 1))

end TopologyByExample.Forcing.CaptureCanonical

