/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.Capture.Signs.Small.Arithmetic
public import TopologyByExample.Forcing.Capture.Signs.Small.Functions

/-!
# Constructing formulas by their logical shape

The arithmetic calculus includes quantification, substitution, reading
oracle values, numerical operations and membership in finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

/-- Apply arithmetic closure rules, including the supplied predicates and maps. -/
syntax "aform" (" [" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| aform) => `(tactic| aform [])
| `(tactic| aform [$hs,*]) => do
  let alts ← hs.getElems.mapM fun p ↦ `(tactic| first
    | with_reducible exact $p
    | with_reducible apply $p
    | with_reducible refine Arith.comp $p ?_
    | with_reducible refine Fn.comp $p ?_)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| repeat' ((try beta_reduce); first
    | with_reducible exact Fn.id
    | with_reducible exact Fn.const _
    | ($user:tactic)
    | with_reducible refine Fn.fst ?_
    | with_reducible refine Fn.snd ?_
    | with_reducible refine Fn.pair ?_ ?_
    | with_reducible refine Fn.card ?_
    | with_reducible refine Fn.add ?_ ?_
    | with_reducible refine Fn.mul ?_ ?_
    | with_reducible refine Fn.sub ?_ ?_
    | with_reducible refine Fn.pow ?_ ?_
    | with_reducible refine Arith.read ?_ ?_
    | with_reducible refine Arith.eq ?_ ?_
    | with_reducible refine Arith.lt ?_ ?_
    | with_reducible refine Arith.le ?_ ?_
    | with_reducible refine Arith.mem ?_ ?_
    | with_reducible refine Arith.and ?_ ?_
    | with_reducible refine Arith.or ?_ ?_
    | with_reducible refine Arith.iff ?_ ?_
    | with_reducible refine Arith.not ?_
    | with_reducible refine Arith.ex ?_
    | with_reducible refine Arith.all ?_
    | with_reducible refine Arith.imp ?_ ?_))

variable {p q : ZFSet.{u} → Oracle.{u} → α → Finset β}
  {g h : ZFSet.{u} → Oracle.{u} → α → β} {P : ZFSet.{u} → Oracle.{u} → α → Prop}

theorem Arith.subset (hp : m.Fn p) (hq : m.Fn q) :
    m.Arith fun t f a ↦ p t f a ⊆ q t f a := by
  have hh : m.Arith fun t f a ↦ ∀ b, b ∈ p t f a → b ∈ q t f a := by aform [hp, hq]
  exact hh.of_iff fun _ _ _ _ _ ↦ ⟨fun h _ ↦ h _, fun h _ h' ↦ h h'⟩

theorem Fn.erase [DecidableEq β] (hp : m.Fn p) (hg : m.Fn g) :
    m.Fn fun t f a ↦ (p t f a).erase (g t f a) := by
  have hh : m.Arith fun t f (s : α × Finset β) ↦ ∀ i, i ∈ s.2 ↔
      ¬ i = g t f s.1 ∧ i ∈ p t f s.1 := by aform [hp, hg]
  refine hh.of_iff fun t _ f _ s ↦ ?_
  exact ⟨fun h ↦ Finset.ext fun i ↦ Finset.mem_erase.trans (h i).symm, fun he i ↦ by
    rw [← he, Finset.mem_erase]⟩

theorem Fn.inter [DecidableEq β] (hp : m.Fn p) (hq : m.Fn q) :
    m.Fn fun t f a ↦ p t f a ∩ q t f a := by
  have hh : m.Arith fun t f (s : α × Finset β) ↦ ∀ i, i ∈ s.2 ↔
      i ∈ p t f s.1 ∧ i ∈ q t f s.1 := by aform [hp, hq]
  refine hh.of_iff fun t _ f _ s ↦ ?_
  exact ⟨fun h ↦ Finset.ext fun i ↦ Finset.mem_inter.trans (h i).symm, fun he i ↦ by
    rw [← he, Finset.mem_inter]⟩

theorem Fn.ite (hp : m.Arith P) [∀ t f a, Decidable (P t f a)] (hg : m.Fn g) (hh : m.Fn h) :
    m.Fn fun t f a ↦ if P t f a then g t f a else h t f a := by
  have he : m.Arith fun t f (s : α × β) ↦ (P t f s.1 ∧ g t f s.1 = s.2) ∨
      (¬ P t f s.1 ∧ h t f s.1 = s.2) := by aform [hp, hg, hh]
  exact he.of_iff fun t _ f _ s ↦ by beta_reduce; split <;> tauto

end Language

end TopologyByExample.Forcing.CaptureSmall
