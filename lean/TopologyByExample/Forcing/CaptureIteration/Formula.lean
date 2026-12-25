/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureIteration.BookDef
public import TopologyByExample.Forcing.CaptureFormula.Logic
public import TopologyByExample.Forcing.Miller.Uniform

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
  UniformForces V P le R.uniform.choose p (env a b c d)

/-- The forcing relation at arbitrary variable positions. -/
theorem forced_def (R : Requirement.{u}) (P l p a b c d : ℕ) :
    DefinablePred V (fun ρ ↦ R.Forced V (ρ P) (ρ l) (ρ p) (ρ a) (ρ b) (ρ c) (ρ d)) := by
  have h := DefinablePred.uniformForces (M := V) R.uniform.choose P l p
    (fun | 0 => a | 1 => b | 2 => c | _ => d)
  refine h.of_iff fun ρ _ ↦ Iff.of_eq (congrArg _ ?_)
  funext n
  rcases n with _ | _ | _ | _ <;> rfl

/-- Uniform forcing on arbitrary definable terms. -/
theorem forced_term (R : Requirement.{u}) {P l p a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP : DefTerm V P) (hl : DefTerm V l) (hp : DefTerm V p) (ha : DefTerm V a)
    (hb : DefTerm V b) (hc : DefTerm V c) (hd : DefTerm V d) :
    DefinablePred V fun ρ ↦ R.Forced V (P ρ) (l ρ) (p ρ) (a ρ) (b ρ) (c ρ) (d ρ) := by
  have h : DefinablePred V fun ρ ↦ ∃ A ∈ V, A = P ρ ∧ ∃ L ∈ V, L = l ρ ∧
      ∃ u ∈ V, u = p ρ ∧ ∃ w ∈ V, w = a ρ ∧ ∃ x ∈ V, x = b ρ ∧
      ∃ y ∈ V, y = c ρ ∧ ∃ z ∈ V, z = d ρ ∧ R.Forced V A L u w x y z := by
    refine DefinablePred.ex' (hP.graph.and ?_)
    refine DefinablePred.ex' (hl.shift.graph.and ?_)
    refine DefinablePred.ex' (hp.shift.shift.graph.and ?_)
    refine DefinablePred.ex' (ha.shift.shift.shift.graph.and ?_)
    refine DefinablePred.ex' (hb.shift.shift.shift.shift.graph.and ?_)
    refine DefinablePred.ex' (hc.shift.shift.shift.shift.shift.graph.and ?_)
    exact DefinablePred.ex' (hd.shift.shift.shift.shift.shift.shift.graph.and
      (R.forced_def 6 5 4 3 2 1 0))
  refine h.of_iff fun ρ hρ ↦ ⟨?_, fun hf ↦ ⟨_, hP.mem ρ hρ, rfl, _, hl.mem ρ hρ, rfl,
    _, hp.mem ρ hρ, rfl, _, ha.mem ρ hρ, rfl, _, hb.mem ρ hρ, rfl, _, hc.mem ρ hρ, rfl,
    _, hd.mem ρ hρ, rfl, hf⟩⟩
  rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, hf⟩
  exact hf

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

private theorem realize_iff (hG : IsGeneric P G) :
    Realize (genericExtension M.carrier P.P G) R.uniform.choose (val G ∘ env a b c d) ↔
      R.test (M.extend P hG).carrier (val G a) (val G b) (val G c) (val G d) :=
  R.uniform.choose_spec (M.extend _ hG).carrier (val G ∘ env a b c d) fun n ↦
    ⟨_, env_mem ha hb hc hd n, env_name ha hb hc hd n, rfl⟩

/-- Truth in an extension is forced by a member of the generic filter. -/
theorem truth (hG : IsGeneric P G) :
    R.test (M.extend P hG).carrier (val G a) (val G b) (val G c) (val G d) ↔
      ∃ p ∈ G, R.Forced M.carrier P.P P.le p a b c d := by
  rw [← R.realize_iff ha hb hc hd hG, truth_lemma hG _ (env_mem ha hb hc hd)
    (env_name ha hb hc hd)]
  exact exists_congr fun _ ↦ and_congr_right fun hp ↦
    (uniformForces_iff_forces P _ (trans P.P_mem (hG.subset hp)) (env_mem ha hb hc hd)).symm

/-- Semantic characterisation of the uniform forcing predicate. -/
theorem forced_iff (hp : p ∈ P.P) :
    R.Forced M.carrier P.P P.le p a b c d ↔
      ∀ G, ∀ hG : IsGeneric P G, p ∈ G →
        R.test (M.extend P hG).carrier (val G a) (val G b) (val G c) (val G d) := by
  rw [Forced, uniformForces_iff_forces P _ (trans P.P_mem hp) (env_mem ha hb hc hd),
    forces_iff_forall_generic M P _ hp (env_mem ha hb hc hd) (env_name ha hb hc hd)]
  exact forall₂_congr fun _ hG ↦ forall_congr' fun _ ↦ R.realize_iff ha hb hc hd hG

end Semantics

end Requirement

end TopologyByExample.Forcing.CaptureIteration
