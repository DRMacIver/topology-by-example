/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Targets.Family
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Instance
public import TopologyByExample.Forcing.Boolean.Over
public import TopologyByExample.Forcing.Poset.OnePoint
public import TopologyByExample.Forcing.Souslin.Poset
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Markings guided by a fixed Souslin tree

In an extension where the guide is still Souslin, use it to guide
markings on the family of all Souslin trees. Elsewhere use one-point
guidance. Thus all prefix posets give well-defined stages and the
same marking lemmas apply regardless of the prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProtectedTree

open TransitiveModel TreePoset CaptureFormula CaptureIteration CaptureCanonical CaptureMarks

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {S κ : ZFSet.{u}}

open Classical in
/-- The guide, with one-point guidance when the carrier is no longer Souslin. -/
def guide (P : ForcingPoset V) : ForcingPoset V :=
  if IsBinarySouslinTreeIn V P.P then P else pointPoset V

/-- Mark all trees in the current universe. -/
def order (P : ForcingPoset V) : ForcingPoset V :=
  poset (guide P) trees_mem

/-- A term for the family of all Souslin trees. -/
theorem treeTerm : Term.{u} fun V _ _ ↦ trees V := by
  refine .const (fun _ _ ↦ trees_mem)
    (.eq_value (fun _ ↦ trees_mem) (uniform_tree.of_iff fun V _ ρ hρ ↦ ?_))
  rw [mem_trees, and_iff_right (hρ 0)]

/-- Substitute the guarded guide and the current family of trees. -/
def test (R : Requirement.{u}) : Requirement.{u} where
  test V _ X B L _ := (IsBinarySouslinTreeIn V B → R.test V X B L (trees V)) ∧
    (¬ IsBinarySouslinTreeIn V B → R.test V X {∅} {ZFSet.pair ∅ ∅} (trees V))
  uniform := by uform_auto [R.uniform, treeTerm, uniform_tree]

theorem test_iff (R : Requirement.{u}) (P : ForcingPoset V) (X : ZFSet.{u}) :
    (test R).test V X P.P P.le P.one ↔ R.test V X (guide P).P (guide P).le (trees V) := by
  by_cases hs : IsBinarySouslinTreeIn V P.P <;> simp [test, guide, hs]
  rfl

/-- A uniform recipe evaluated on a fixed ground tree order. -/
def recipe : Recipe.{u} :=
  ⟨test familyRecipe.points, test familyRecipe.order, test familyRecipe.top⟩

theorem describes (P : ForcingPoset V) : Describes recipe (order P) P.P P.le P.one := by
  have h := familyRecipe_spec (guide P) trees_mem
  exact ⟨fun _ hx ↦ (test_iff _ P _).trans (h.points _ hx),
    fun _ hx ↦ (test_iff _ P _).trans (h.order _ hx),
    fun _ hx ↦ (test_iff _ P _).trans (h.top _ hx)⟩

/-- The same parameters can be used in all extensions of the ground. -/
theorem iteration (P : ForcingPoset M.carrier) :
    CaptureCanonical.Instance M recipe P.P P.le P.one :=
  ⟨P.P_mem, P.le_mem, P.one_mem, fun _ hMN ↦ ⟨_, describes (P.over hMN)⟩⟩

variable (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S)
  (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- An iteration of markings guided by the protected tree. -/
def spec : CSIterSpec M κ := (iteration (souslinTreePoset S hS hT)).spec hκ ho

/-- A ground table naming the greatest elements of the iterands. -/
theorem topName : ∃ o, NoNewReals.TopName (spec hS hT hκ ho) o :=
  (iteration (souslinTreePoset S hS hT)).topName hκ ho

end TopologyByExample.Forcing.ProtectedTree
