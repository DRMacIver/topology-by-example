/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.BookDef
public import TopologyByExample.Forcing.Capture.Frame.Formula.Logic
public import TopologyByExample.Forcing.Boolean.Definable

/-!
# Forcing uniform formulas of four arguments

A bookkeeping requirement is a single formula evaluated in each
prefix extension. The four arguments are the requested ultrafilter,
fixed parameters, the stage and the value of the scheduled name.
The same syntax also handles the predicates on trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open TreePoset

/-- A relation of four arguments described uniformly in all transitive models. -/
structure Requirement where
  /-- Predicate evaluated in each transitive model. -/
  test : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  uniform : Uniform fun V _ ρ ↦ test V (ρ 0) (ρ 1) (ρ 2) (ρ 3)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
variable {M : CTM.{u}} {G : Set ZFSet.{u}} {p a b c d : ZFSet.{u}}

/-- A name belonging to the ground model. -/
structure Name (P : ForcingPoset V) (a : ZFSet.{u}) : Prop where
  mem : a ∈ V
  isName : IsName P.P a

/-- A canonical name with the empty condition as top. -/
theorem check_name (ho : P.one = ∅) (ha : a ∈ V) : Name P (check ∅ a) :=
  ⟨check_mem (empty_mem _) ha, isName_check (ho ▸ P.one_mem_P) a⟩

/-- A name evaluates into the generic extension. -/
theorem Name.value {P : ForcingPoset M.carrier} (ha : Name P a) (hG : IsGeneric P G) :
    val G a ∈ (M.extend P hG).carrier := ⟨a, ha.mem, ha.isName, rfl⟩

namespace Requirement

/-- The environment presenting four names. -/
def env (a b c d : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => a
  | 1 => b
  | 2 => c
  | _ => d

/-- Uniform forcing for this particular test. -/
def Forced (R : Requirement.{u}) (V : Set ZFSet.{u}) (P le p a b c d : ZFSet.{u}) :=
  R.uniform.Forced V P le p (env a b c d)

/-- The forcing relation at arbitrary variable positions. -/
theorem forced_def (R : Requirement.{u}) (P l p a b c d : ℕ) :
    DefinablePred V (fun ρ ↦ R.Forced V (ρ P) (ρ l) (ρ p) (ρ a) (ρ b) (ρ c) (ρ d)) := by
  refine R.uniform.forced_def (.var P) (.var l) (.var p)
    (e := fun ρ ↦ env (ρ a) (ρ b) (ρ c) (ρ d)) ?_
  rintro (_ | _ | _ | _)
  exacts [.var a, .var b, .var c, .var d]

/-- Uniform forcing on arbitrary definable terms. -/
theorem forced_term (R : Requirement.{u}) {P l p a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP : DefTerm V P) (hl : DefTerm V l) (hp : DefTerm V p) (ha : DefTerm V a)
    (hb : DefTerm V b) (hc : DefTerm V c) (hd : DefTerm V d) :
    DefinablePred V fun ρ ↦ R.Forced V (P ρ) (l ρ) (p ρ) (a ρ) (b ρ) (c ρ) (d ρ) := by
  refine R.uniform.forced_def hP hl hp (e := fun ρ ↦ env (a ρ) (b ρ) (c ρ) (d ρ)) ?_
  rintro (_ | _ | _ | _)
  exacts [ha, hb, hc, hd]

private theorem env_mem (ha : Name P a) (hb : Name P b) (hc : Name P c) (hd : Name P d) :
    ∀ n, env a b c d n ∈ V := by
  rintro (_ | _ | _ | _)
  exacts [ha.mem, hb.mem, hc.mem, hd.mem]

private theorem env_name (ha : Name P a) (hb : Name P b) (hc : Name P c) (hd : Name P d) :
    ∀ n, IsName P.P (env a b c d n) := by
  rintro (_ | _ | _ | _)
  exacts [ha.isName, hb.isName, hc.isName, hd.isName]

section Semantics

variable {P : ForcingPoset M.carrier} (R : Requirement.{u})
variable (ha : Name P a) (hb : Name P b) (hc : Name P c) (hd : Name P d)
include ha hb hc hd

/-- Truth in an extension is forced by a member of the generic filter. -/
theorem truth (hG : IsGeneric P G) :
    R.test (M.extend P hG).carrier (val G a) (val G b) (val G c) (val G d) ↔
      ∃ p ∈ G, R.Forced M.carrier P.P P.le p a b c d :=
  R.uniform.truth (env_mem ha hb hc hd) (env_name ha hb hc hd) hG

/-- Semantic characterisation of the uniform forcing predicate. -/
theorem forced_iff (hp : p ∈ P.P) :
    R.Forced M.carrier P.P P.le p a b c d ↔
      ∀ G, ∀ hG : IsGeneric P G, p ∈ G →
        R.test (M.extend P hG).carrier (val G a) (val G b) (val G c) (val G d) :=
  R.uniform.forced_iff (env_mem ha hb hc hd) (env_name ha hb hc hd) hp

end Semantics

end Requirement

end TopologyByExample.Forcing.CaptureIteration
