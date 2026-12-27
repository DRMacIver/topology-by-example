/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Ambient.Positive
public import TopologyByExample.Forcing.Cichon.Diagram.Statement
public import TopologyByExample.Forcing.Cichon.Reflection.ExactForcing
public import TopologyByExample.Forcing.Cichon.Reflection.Sentence

/-!
# Cichoń's maximum for the ambient forcing relation

The original weakest condition forces the formula with the actual
initial ordinals as check parameters. The same poset forces the
corresponding closed sentence. The proof uses the forcing theorem only
over countable collapses, then reflects the forcing relation itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Reflection Thinning Filter

/-- Initial ordinals for the first uncountable cardinal, the eight
independent characteristics and the continuum, in order. -/
def Cichon.groundEntries (p : Targets.{u} 4) (i : Fin 10) : ZFSet.{u} :=
  (p.entry i.val).ord.toZFSet

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
    {p : Targets.{u} 4} {e : Pattern 4}

/-- The computed minima give the full first-order statement on the
original positive cone, with the uncollapsed ordinals as parameters. -/
theorem Cichon.Forces.ambient_values (h : Cichon.Forces B p) (hc : BooleanCCC B) :
    TopologyByExample.Forcing.Forces (BooleanForcing.poset B) valuesFormula.{u}
      (BooleanForcing.poset B).one
      (check (BooleanForcing.poset B).one ∘ Cichon.groundEntries p ∘ slot) :=
  (forces_values h hc).lift (Eventually.of_forall fun _ => rfl)

/-- The original positive cone also forces the closed sentence for
the strict and equal comparisons. -/
theorem Cichon.Forces.ambient_diagram (h : Cichon.Forces B p) (hc : BooleanCCC B)
    (he : p.Matches e) :
    TopologyByExample.Forcing.Forces (BooleanForcing.poset B) (diagramSentence.{u} e)
      (BooleanForcing.poset B).one
      (fun _ => check (BooleanForcing.poset B).one ∅) :=
  (forces_diagram h hc he).lift (ρ := fun _ => ∅)
    (Eventually.of_forall fun s => funext fun _ => (s.nat 0).symm)

namespace Reflection

/-- One ambient forcing witnesses all three readings, namely the ideal
calculation in its completion, forcing the exact initial ordinals, and
forcing the closed comparison sentence. -/
theorem maximum_ambient_joint (p : Targets.{u} 4) :
    ∃ P : ForcingPoset (Set.univ : Set ZFSet.{u}), HasCCC Set.univ P ∧
      BooleanCCC P.SmallValues ∧ Nontrivial P.SmallValues ∧ Cichon.statement P.SmallValues p = ⊤ ∧
      Forces P valuesFormula.{u} P.one (check P.one ∘ Cichon.groundEntries p ∘ slot) ∧
      ∀ e, p.Matches e → Forces P (diagramSentence.{u} e) P.one (fun _ => check P.one ∅) := by
  obtain ⟨B, _, hB, hc, h⟩ := Cichon.maximum p
  obtain ⟨hp, hv⟩ := h.poset hc
  let i := BooleanForcing.smallIso B
  let f : CompleteLatticeHom (BooleanForcing.poset B).SmallValues B := i
  have hc' := hc.of_embedding f i.injective
  exact ⟨_, hp, hc', i.toEquiv.nontrivial, hv.statement_eq_top hc', h.ambient_values hc,
    fun _ => h.ambient_diagram hc⟩

/-- Goldstern, Kellner, Mejía and Shelah, Theorem 3.1. Each of the
first eight targets is regular and uncountable. Ties are allowed, and
only the ninth target must equal its countable power. -/
theorem maximum_ambient (p : Targets.{u} 4) :
    ∃ P : ForcingPoset (Set.univ : Set ZFSet.{u}), HasCCC Set.univ P ∧
      Forces P valuesFormula.{u} P.one (check P.one ∘ Cichon.groundEntries p ∘ slot) := by
  obtain ⟨P, hp, _, _, _, hv, _⟩ := maximum_ambient_joint p
  exact ⟨P, hp, hv⟩

/-- The ambient ccc version for a pattern admitting a ground tuple. -/
theorem diagram_ambient (he : Pattern.Admissible.{u} e) :
    ∃ P : ForcingPoset (Set.univ : Set ZFSet.{u}), HasCCC Set.univ P ∧
      Forces P (diagramSentence.{u} e) P.one (fun _ => check P.one ∅) := by
  obtain ⟨P, hp, _, _, _, _, h⟩ := maximum_ambient_joint (Pattern.targets e he)
  exact ⟨P, hp, h e (Pattern.matches_targets e he)⟩

end Reflection

end TopologyByExample.Forcing
