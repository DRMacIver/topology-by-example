/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Requests
public import TopologyByExample.Forcing.UniverseSpectrum.Search.Basic
import TopologyByExample.Forcing.Boolean.ByRecipe

/-!
# Additional signed conclusions over the diamond ground

Each entry is a joint requirement from the library together with signed
facts certified by its target. A query must find them in a single entry.
Two different ways of constructing the same profile can supply different
facts.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Search

open CoherentNormality TowerFamily _root_.TopologyByExample.Forcing.SplittingColumns

/-- A diamond ground can also run every path found over the common ground. -/
theorem Plan.overDiamond (p : Plan.{u} .initial) :
    CTM.Builds Signed.Ground.{u} fun N ↦ p.profile.Holds N.carrier := by
  obtain ⟨n, h⟩ := p.builds
  exact ⟨n, fun M hm ↦ h M ⟨hm.1, diamondIn_implies_existsBinarySouslinTreeIn hm.2⟩⟩

/-- Predicates from the joint conclusions, beyond the thirteen signs. -/
inductive Extra where
  | nodes | sigma | continuumTwo | filling | openColouring | automorphism
  | splittingBound | powerBound | continuumOmega | smallSplitting | towerFamily
  | dominatingFamily | columns | reaping | nsv | continuumThree | splitsSmall
  | missedGuesses | colouring | separation | unpredictability | freeOrBounded
  | inseparable | ultrafilter
  deriving DecidableEq

/-- The extra assertion is evaluated at the same model as the profile. -/
def Extra.Holds (M : CTM.{u}) : Extra → Prop
  | .nodes => CoveredNodesIn M.carrier
  | .sigma => MartinAxiomSigmaCentredIn M.carrier
  | .continuumTwo => ContinuumEqAleph2In M.carrier
  | .filling => FillingMartinAxiomIn M.carrier
  | .openColouring => OCAAleph1In M.carrier
  | .automorphism => NontrivialAutomorphismIn M.carrier
  | .splittingBound => SplittingNumberLeAleph2In M.carrier
  | .powerBound => PowerAleph2LeContinuumIn M.carrier
  | .continuumOmega => ContinuumGeAlephOmegaIn M.carrier
  | .smallSplitting => SplittingNumberSmallIn M.carrier
  | .towerFamily => LargeTowerFamilyIn M.carrier
  | .dominatingFamily => ∃ A ∈ M.carrier, HasInjectionIn M.carrier A (aleph2In M.carrier) ∧
      IsDominatingIn M.carrier A
  | .columns => SplittingColumnsIn M.carrier
  | .reaping => ReapingNumberEqContinuumIn M.carrier
  | .nsv => ExistsSigmaCentredNSVTowerIn M.carrier
  | .continuumThree => ContinuumEqAleph3In M.carrier
  | .splitsSmall => Tall.SplitsSmall M.carrier
  | .missedGuesses => BorelGuessesMissedIn M.carrier
  | .colouring => ColouringPrincipleIn M.carrier
  | .separation => SeparationPrincipleIn M.carrier
  | .unpredictability => UnpredictabilityPrincipleIn M.carrier
  | .freeOrBounded => FreeOrBoundedIn M.carrier
  | .inseparable => InseparableStepsIn M.carrier
  | .ultrafilter => UltrafilterTowerIn M.carrier

/-- Query names follow the predicates. The dominating-family assertion includes a size bound. -/
def Extra.code : Extra → String
  | .nodes => "CoveredNodesIn"
  | .sigma => "MartinAxiomSigmaCentredIn"
  | .continuumTwo => "ContinuumEqAleph2In"
  | .filling => "FillingMartinAxiomIn"
  | .openColouring => "OCAAleph1In"
  | .automorphism => "NontrivialAutomorphismIn"
  | .splittingBound => "SplittingNumberLeAleph2In"
  | .powerBound => "PowerAleph2LeContinuumIn"
  | .continuumOmega => "ContinuumGeAlephOmegaIn"
  | .smallSplitting => "SplittingNumberSmallIn"
  | .towerFamily => "LargeTowerFamilyIn"
  | .dominatingFamily => "DominatingFamilyLeAleph2"
  | .columns => "SplittingColumnsIn"
  | .reaping => "ReapingNumberEqContinuumIn"
  | .nsv => "ExistsSigmaCentredNSVTowerIn"
  | .continuumThree => "ContinuumEqAleph3In"
  | .splitsSmall => "SplitsSmall"
  | .missedGuesses => "BorelGuessesMissedIn"
  | .colouring => "ColouringPrincipleIn"
  | .separation => "SeparationPrincipleIn"
  | .unpredictability => "UnpredictabilityPrincipleIn"
  | .freeOrBounded => "FreeOrBoundedIn"
  | .inseparable => "InseparableStepsIn"
  | .ultrafilter => "UltrafilterTowerIn"

/-- An additional predicate and its requested sign. -/
abbrev Literal := Extra × Bool

/-- The interpretation of the signed predicate. -/
def Literal.Holds (M : CTM.{u}) (q : Literal) : Prop :=
  if q.2 then q.1.Holds M else ¬ q.1.Holds M

/-- Conjunction with the bracketing of the library's targets. -/
def Answers (M : CTM.{u}) : List Literal → Prop
  | [] => True
  | [q] => q.Holds M
  | q :: p :: qs => q.Holds M ∧ Answers M (p :: qs)

/-- Extract the requested answer from the conjunction. -/
theorem Answers.holds {M : CTM.{u}} {qs : List Literal} (h : Answers M qs) (q : Literal)
    (hq : q ∈ qs) : q.Holds M := by
  induction qs with
  | nil => exact False.elim (List.not_mem_nil hq)
  | cons p ps ih =>
    cases ps with
    | nil =>
      obtain rfl := List.mem_singleton.mp hq
      exact h
    | cons r rs =>
      rcases List.mem_cons.mp hq with rfl | hm
      · exact h.1
      · exact ih h.2 hm

/-- A construction whose entire joint requirement and supplementary signs are retained. -/
structure Annotated where
  /-- Full package, including the target and its uniform recipe. -/
  joint : Signed.Joint.{u}
  /-- Constructor metadata for search. -/
  entry : Entry
  /-- Jointly certified signs. -/
  literals : List Literal
  /-- The signs are consequences of this very target. -/
  implies : ∀ M, joint.target M → Answers M literals

/-- Register both projections of a single endpoint theorem. -/
def register {φ : CTM.{u} → Prop} (h : CTM.Builds Signed.Ground φ)
    (entry : Entry) (v : UniverseProfile) (qs : List Literal)
    (hv : ∀ M, φ M → v.Holds M.carrier) (hq : ∀ M, φ M → Answers M qs) : Annotated.{u} :=
  ⟨⟨φ, h, v, by
    obtain ⟨M, hM⟩ := Signed.exists_ground.{u}
    obtain ⟨_, hh⟩ := h
    obtain ⟨r⟩ := hh M hM
    obtain ⟨N, hN⟩ := r.byRecipe.exists_model
    exact (hv N hN).mem_profiles, hv⟩, entry, qs, hq⟩

/-- Most targets start with the profile followed by a conjunction of further facts. -/
def fromPair {v : UniverseProfile} {φ : CTM.{u} → Prop}
    (h : CTM.Builds Signed.Ground.{u} fun M ↦ v.Holds M.carrier ∧ φ M)
    (entry : Entry) (qs : List Literal) (hq : ∀ M, φ M → Answers M qs) : Annotated.{u} :=
  register h entry v qs (fun _ x ↦ x.1) fun M x ↦ hq M x.2

/-- Search over a specified list of joint requirements. -/
def findJoint (book : List Annotated.{u}) (wanted : List (String × Bool))
    (qs : List Literal) : List Annotated.{u} :=
  book.filter fun a ↦ wanted.all (signs a.joint.profile).contains && qs.all a.literals.contains

/-- Every returned requirement has a strict recipe satisfying the entire conjunction,
with the original target still available at the same endpoint. -/
theorem findJoint_sound {book : List Annotated.{u}} {wanted : List (String × Bool)}
    {qs : List Literal} {a : Annotated.{u}} (h : a ∈ findJoint book wanted qs) :
    (∀ x ∈ wanted, x ∈ signs a.joint.profile) ∧ CTM.Builds Signed.Ground (fun N ↦
      a.joint.target N ∧ a.joint.profile.Holds N.carrier ∧ ∀ q ∈ qs, q.Holds N) := by
  have ha := (List.mem_filter.mp h).2
  rw [Bool.and_eq_true] at ha
  obtain ⟨hv, hq⟩ := ha
  refine ⟨fun x hx ↦ List.contains_iff_mem.mp (List.all_eq_true.mp hv x hx),
    a.joint.builds.mono fun N hN ↦ ⟨hN, a.joint.implies N hN, fun q hm ↦ ?_⟩⟩
  exact (a.implies N hN).holds q (List.contains_iff_mem.mp (List.all_eq_true.mp hq q hm))

end TopologyByExample.Forcing.UniverseProfile.Search
