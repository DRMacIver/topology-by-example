/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CohenGround
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PowerBase

/-!
# Searching for uniform forcing recipes

An edge gives a strict finite recipe over each ground satisfying its source assertion.
The vertices keep more than the thirteen signs. In particular, the Cohen preparation
retains a model and labels, and a raised profile retains the size of the continuum.
The search composes edges before forgetting this information.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Search

open Pattern

/-- An assertion available at the end of a forcing recipe. -/
inductive Stage where
  /-- GCH and a binary Souslin tree. -/
  | initial
  /-- CH, diamond and `2^ℵ₁ > ℵ₂`. -/
  | power
  /-- GCH and a tree, with the data of a Cohen preparation: a smaller model of CH, its reals
  as labels and `ℵ₁` reals escaping its codes. The generic filter is not retained. -/
  | prepared
  /-- A profile without uncountable Q-sets and with `𝔠 = ℵ₂ < 2^ℵ₁`. -/
  | raised (cell : Pattern) (sh : Bool)
  /-- Only the thirteen signs have been retained. -/
  | endpoint (profile : UniverseProfile)

/-- The hypothesis used for composition, including the data needed by later steps. -/
def Stage.Holds : Stage → CTM.{u} → Prop
  | .initial, M => CommonGround M
  | .power, M => PowerBase M
  | .prepared, M => ∃ M₀ d, Prepared M₀ M d
  | .raised x sh, M => ContinuumEqAleph2In M.carrier ∧ (x.ordinary true sh).Holds M.carrier
  | .endpoint v, M => v.Holds M.carrier

/-- Projection used for matching an endpoint. -/
def Stage.profile : Stage → UniverseProfile
  | .initial | .power | .prepared => continuumHypothesis false
  | .raised x sh => x.ordinary true sh
  | .endpoint v => v

/-- Every intermediate hypothesis suffices for its advertised projection. -/
theorem Stage.holds_profile {s : Stage} {M : CTM.{u}} (h : s.Holds M) :
    s.profile.Holds M.carrier := by
  have hc (ch : CHIn M.carrier) (ht : ExistsBinarySouslinTreeIn M.carrier) :
      (continuumHypothesis false).Holds M.carrier :=
    holds_continuumHypothesis ch false (iff_of_false Bool.false_ne_true (not_not_intro ht))
  cases s with
  | initial => exact hc (gchIn_implies_chIn h.1) h.2
  | power => exact hc h.ch (diamondIn_implies_existsBinarySouslinTreeIn h.diamond)
  | prepared =>
    obtain ⟨_, _, h⟩ := h
    exact hc (gchIn_implies_chIn h.gch) h.tree
  | raised => exact h.2
  | endpoint => exact h

/-- Declarations to consult when varying a construction. For an order with no iteration
limit the last field may be empty. -/
structure References where
  /-- Names, posets or existence results for the witnesses. -/
  witnesses : List Lean.Name
  /-- Preservation or endpoint results used by the construction. -/
  preservation : List Lean.Name
  /-- Iteration hypotheses or results controlling the limits. -/
  limits : List Lean.Name

/-- References and search terms for a constructor. Auxiliary results concern the
specified order in this step only. Empty proof lists make no negative assertion. -/
structure Entry where
  /-- Name of the construction theorem. -/
  declaration : Lean.Name
  /-- Objects used by the construction. -/
  witnesses : String
  /-- What is retained at the endpoint or through the iteration. -/
  preservation : String
  /-- Support convention and hypotheses at limits, if there are any. -/
  limits : String
  /-- Dense sets or bounds on the presentation. -/
  density : List Lean.Name := []
  /-- Symmetry results for an order used in this step. For a composite step they do not concern
  the whole order. -/
  symmetry : List Lean.Name := []
  /-- Checked Lean declaration names alongside the brief descriptions. -/
  references : References

/-- A constructor is registered only with a proof of its asserted effect. -/
structure Edge (source : Stage) where
  /-- The target assertion. -/
  target : Stage
  /-- The index entry for this step. -/
  entry : Entry
  /-- Every permissible ground has a recipe, uniformly in its generics. -/
  builds : CTM.Builds source.Holds.{u} target.Holds

/-- A recipe located by the search, together with the intermediate hypotheses. -/
structure Plan (source : Stage) where
  /-- The profile to be matched. -/
  profile : UniverseProfile
  /-- Each constructor and the hypothesis under which it is used. -/
  steps : List (Stage × Entry)
  /-- The conclusion is certified for the whole recipe. -/
  builds : CTM.Builds source.Holds.{u} fun M ↦ profile.Holds M.carrier

variable {s : Stage}

/-- Stop after this construction. -/
def Edge.finish (e : Edge.{u} s) : Plan.{u} s :=
  ⟨e.target.profile, [(s, e.entry)], e.builds.mono fun _ h ↦ Stage.holds_profile h⟩

/-- A continuation uses the full intermediate hypothesis on the same run. -/
def Edge.follow (e : Edge.{u} s) (p : Plan.{u} e.target) : Plan.{u} s :=
  ⟨p.profile, (s, e.entry) :: p.steps, e.builds.trans p.builds⟩

/-- A finite list of available constructors at each stage. -/
structure Index where
  /-- The target hypotheses can depend on the input stage. -/
  outgoing : (s : Stage) → List (Edge.{u} s)

/-- Structural comparison so that the kernel can evaluate constructor exclusions.
The standard `Lean.Name.beq` is opaque to reduction across modules. -/
def sameDeclaration : Lean.Name → Lean.Name → Bool
  | .anonymous, .anonymous => true
  | .str p x, .str q y => x == y && sameDeclaration p q
  | .num p x, .num q y => x == y && sameDeclaration p q
  | _, _ => false

/-- The exclusion test removes exactly the specified declaration. -/
theorem sameDeclaration_iff (p q : Lean.Name) : sameDeclaration p q ↔ p = q := by
  induction p generalizing q <;> cases q <;> simp [sameDeclaration, *, and_comm]

/-- Disallow a constructor wherever it could otherwise be used. -/
def Index.hide (b : Index.{u}) (name : Lean.Name) : Index.{u} :=
  ⟨fun s ↦ (b.outgoing s).filter fun e ↦ !(sameDeclaration e.entry.declaration name)⟩

/-- All positive-length paths up to the indicated number of constructors.
An individual constructor can itself be a recipe of several forcing steps. -/
def Index.paths (b : Index.{u}) : ℕ → (s : Stage) → List (Plan.{u} s)
  | 0, _ => []
  | n + 1, s => (b.outgoing s).flatMap fun e ↦
    e.finish :: (b.paths n e.target).map e.follow

/-- The order and codes in the classification of the thirteen exact properties. -/
def signs (v : UniverseProfile) : List (String × Bool) :=
  [("BN", v.ch), ("X", v.largePower), ("D", v.smallSplitting), ("C", v.largeTower),
    ("Hu", v.largeBounding), ("Me", v.largeDominating), ("R", v.largeCovering),
    ("M", v.largeUniformity), ("E", v.noQSet), ("Z", v.borel), ("Co", v.martin),
    ("O", v.souslinHypothesis), ("Pa", v.closedPartition)]

/-- Match every requested sign at the same endpoint. -/
def Index.find (b : Index.{u}) (n : ℕ) (s : Stage) (wanted : List (String × Bool)) :
    List (Plan.{u} s) :=
  (b.paths n s).filter fun p ↦ wanted.all (signs p.profile).contains

/-- Search results carry a strict recipe even after restriction of the index. -/
theorem Index.sound {b : Index.{u}} {n : ℕ} {wanted : List (String × Bool)} {v : UniverseProfile}
    (h : v ∈ (b.find n s wanted).map Plan.profile) :
    CTM.Builds s.Holds.{u} (fun M ↦ v.Holds M.carrier) ∧ ∀ x ∈ wanted, x ∈ signs v := by
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp h
  exact ⟨p.builds, fun x hx ↦ List.contains_iff_mem.mp
    (List.all_eq_true.mp (List.mem_filter.mp hp).2 x hx)⟩

end TopologyByExample.Forcing.UniverseProfile.Search
