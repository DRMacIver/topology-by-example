/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Lean.Data.Json
public import TopologyByExample.Slices.FiniteT0.Profile

/-!
# Certified exclusions for finite-space profiles

Each rule consists of signed premises, a signed conclusion, and a Lean proof
on finite T₀ spaces. External mathematical inputs, when needed, are
explicit hypotheses of the rule.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

namespace TopologyByExample.FinitePoset

/-- A property together with the value required of it. -/
abbrev Literal := Property × Bool

/-- Topological interpretation of a signed coordinate. -/
def Literal.holds (X : Type*) [TopologicalSpace X] (l : Literal) : Prop :=
  if l.2 then l.1.holds X else ¬ l.1.holds X

/-- Boolean interpretation of a signed coordinate. -/
def Literal.matches (row : Profile) (l : Literal) : Bool :=
  row l.1 == l.2

/-- A finite-space implication and its proof from the indicated external input. -/
structure ExclusionRule (input : Prop) where
  /-- Name used in the search report. -/
  name : String
  /-- Signed hypotheses. -/
  premises : List Literal
  /-- Signed conclusion. -/
  conclusion : Literal
  /-- Validity on finite T₀ spaces. -/
  sound (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    input → (∀ l ∈ premises, l.holds X) → conclusion.holds X

variable {input : Prop}

/-- A proof of an input discharges the corresponding assumption of a rule. -/
def ExclusionRule.discharge (rule : ExclusionRule.{u} input) (h : input) :
    ExclusionRule.{u} True where
  name := rule.name
  premises := rule.premises
  conclusion := rule.conclusion
  sound := fun X _ _ _ _ hp ↦ rule.sound X h hp

/-- A row is excluded when it satisfies the premises and violates the conclusion. -/
def ExclusionRule.rejects (rule : ExclusionRule input) (row : Profile) : Bool :=
  rule.premises.all (Literal.matches row) && !rule.conclusion.matches row

/-- Realization identifies the topological and Boolean interpretations of every literal. -/
theorem Literal.holds_iff_matches {X : Type*} [TopologicalSpace X] {row : Profile}
    (h : Realizes X row) (l : Literal) : l.holds X ↔ l.matches row = true := by
  rcases l with ⟨p, b⟩
  have hp := h.2.2 p
  cases b <;> cases hr : row p <;> simp_all [Literal.holds, Literal.matches]

/-- Rejection excludes realization once the stated theorem input is supplied. -/
theorem ExclusionRule.not_realizes_of_rejects {X : Type u} [TopologicalSpace X]
    (rule : ExclusionRule.{u} input) (hi : input) {row : Profile}
    (hr : rule.rejects row = true) : ¬ Realizes X row := by
  intro hx
  let : Finite X := hx.1
  let : T0Space X := hx.2.1
  have hp := Bool.and_eq_true_iff.mp hr
  have hc := rule.sound X hi
    (fun l hl ↦ (Literal.holds_iff_matches hx l).mpr ((List.all_eq_true.mp hp.1) l hl))
  have hc' := (Literal.holds_iff_matches hx rule.conclusion).mp hc
  simp [hc'] at hp

/-- Stable property identifier shared with the search tool. -/
def Property.slug : Property → String
  | .discrete => "discrete"
  | .indiscrete => "indiscrete"
  | .empty => "empty"
  | .sizeOne => "size-one"
  | .almostDiscrete => "almost-discrete"
  | .uniquelyHomogeneous => "uniquely-homogeneous"
  | .rigid => "rigid"
  | .abelianHomeomorphismGroup => "abelian-homeomorphism-group"
  | .normal => "normal"
  | .completelyNormal => "completely-normal"
  | .semiregular => "semiregular"
  | .extremallyDisconnected => "extremally-disconnected"
  | .dimAtMostOne => "dim-at-most-one"
  | .connected => "connected"
  | .hereditarilyConnected => "hereditarily-connected"
  | .hyperconnected => "hyperconnected"
  | .ultraconnected => "ultraconnected"
  | .biconnected => "biconnected"
  | .hasDispersionPoint => "has-dispersion-point"
  | .fixedPointProperty => "fixed-point-property"
  | .homeomorphismFixedPointProperty => "homeomorphism-fixed-point-property"
  | .hSpace => "h-space"
  | .simplyConnected => "simply-connected"
  | .aspherical => "aspherical"
  | .abelianFundamentalGroup => "abelian-fundamental-group"
  | .finiteFundamentalGroup => "finite-fundamental-group"
  | .torsionFreeFundamentalGroup => "torsion-free-fundamental-group"
  | .acyclic => "acyclic"
  | .rationallyAcyclic => "rationally-acyclic"
  | .torsionFreeHomology => "torsion-free-homology"
  | .trivialFirstHomology => "trivial-first-homology"
  | .eulerCharacteristicZero => "euler-characteristic-zero"

/-- Render a signed coordinate in the search tool's notation. -/
def Literal.signedName (l : Literal) : String :=
  (if l.2 then "" else "~") ++ l.1.slug

/-- Export the clause of a proved rule. Premises enter the clause with their signs reversed. -/
def ExclusionRule.toJson (r : ExclusionRule input) : Lean.Json :=
  Lean.Json.mkObj [("reason", Lean.toJson r.name),
    ("clause", Lean.toJson ((r.premises.map fun l ↦ Literal.signedName (l.1, !l.2)) ++
      [r.conclusion.signedName]))]

end TopologyByExample.FinitePoset
