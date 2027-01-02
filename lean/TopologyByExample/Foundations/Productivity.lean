/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Menger
public import TopologyByExample.Foundations.Requirements
public import TopologyByExample.Foundations.Steps

/-!
# Witnesses to failure of Menger productivity

Use `dense_counterexample` to obtain all ten names at one strengthening.
Use `forced_obstruction` when the two subspaces have already been specified.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations.Productivity

open MembershipModel.Topology

/-- A sequence of open covers defeating every internal sequence of finite selections. -/
def Obstruction (M : MembershipModel.{u}) (w X τ f : M.Domain) : Prop :=
  Subsets M w τ f ∧ (∀ n ∈ w, At M f n (Covers M X)) ∧
    ¬ ∃ g, Subsets M w τ g ∧
      (∀ n ∈ w, At M f n fun A => At M g n fun B => FinitePart M w A B) ∧
      ∀ x ∈ X, ∃ n ∈ w, At M g n fun B => ∃ U ∈ B, x ∈ U

derive_membership Obstruction unfolding At
derive_forcing Obstruction

variable {M : MembershipModel.{u}} {w b R X τ Y σ Z T f : M.Domain}

theorem Obstruction.fails (h : Obstruction M w X τ f) : ¬ MengerOpen M w X τ :=
  fun good => h.2.2 (good f h.1 h.2.1)

/-- The same obstruction in terms of typed selections. -/
theorem obstruction_iff [M.Has .extensionality] [M.Has .powerset] [M.Has .pairing]
    (a : Parts w τ) :
    Obstruction M w X τ a.graph ↔
      (∀ i, CoversBy X (a i)) ∧ ¬ ∃ c : Parts w τ, Selection X a c := by
  constructor
  · rintro ⟨_, covers, bad⟩
    refine ⟨fun i => (coversBy_iff X _).mpr ((a.all_iff _).mp covers i), ?_⟩
    rintro ⟨c, h⟩
    exact bad ⟨_, c.valid, (selection_iff _ _ _).mp h⟩
  · rintro ⟨cov, bad⟩
    refine ⟨a.valid, (a.all_iff _).mpr (fun i => (coversBy_iff X _).mp (cov i)), ?_⟩
    rintro ⟨g, hg, h⟩
    exact bad ⟨⟨g, hg⟩, (selection_iff X a ⟨g, hg⟩).mpr h⟩

/-- Construct the product before extracting a failing cover sequence. -/
theorem obstruction [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
    [M.Has .powerset] [M.Has .separation] (h : Mp.Counterexample M w b R X τ Y σ) :
    ∃ Z T f, M.Product X Y Z ∧ ProductOpens M Z τ σ T ∧ Obstruction M w Z T f := by
  obtain ⟨Z, hZ⟩ := product_exists X Y
  have ht := product_opens Z τ σ
  obtain ⟨_, _, _, _, _, _, fails⟩ := h
  apply Classical.byContradiction
  intro none
  refine fails ⟨Z, hZ, _, ht, fun f hf hcov => ?_⟩
  exact Classical.byContradiction fun hn => none ⟨Z, _, f, hZ, ht, hf, hcov, hn⟩

/-- Checking a supplied obstruction only uses Extensionality. -/
theorem refute [M.Has .extensionality] (hp : M.Product X Y Z)
    (ht : ProductOpens M Z τ σ T) (hf : Obstruction M w Z T f) :
    ¬ MengerProduct M w X τ Y σ := by
  rintro ⟨P, hP, V, hV, h⟩
  have ep : P = Z := MembershipModel.ext fun z => (hP z).trans (hp z).symm
  subst P
  have et : V = T := MembershipModel.ext fun U => (hV U).trans (ht U).symm
  subst V
  exact hf.fails h

derive_law refute
derive_forcing_law refute as forced_refute
derive_law obstruction
derive_forcing_law obstruction as forced_obstruction

/-- Group the witnesses in the model so that the forcing law has just one dense step. -/
theorem counterexample [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
    [M.Has .powerset] [M.Has .separation] [M.Has .infinity] (hn : ¬ Mp M) :
    ∃ w b R X τ Y σ Z T f,
      M.Naturals w ∧ M.Two b ∧ M.FunctionSpace w b R ∧ Mp.Counterexample M w b R X τ Y σ ∧
      M.Product X Y Z ∧ ProductOpens M Z τ σ T ∧ Obstruction M w Z T f := by
  obtain ⟨w, b, R, X, τ, Y, σ, hw, hb, hR, bad⟩ := Mp.witness hn
  obtain ⟨Z, T, f, hp, ht, hf⟩ := obstruction bad
  exact ⟨w, b, R, X, τ, Y, σ, Z, T, f, hw, hb, hR, bad, hp, ht, hf⟩

derive_law counterexample
derive_forcing_law counterexample as dense_counterexample

register_requirements refute.formula from [refute.proof]
register_requirements obstruction.formula from [obstruction.proof]
register_requirements counterexample.formula from [counterexample.proof]

end TopologyByExample.Foundations.Productivity
