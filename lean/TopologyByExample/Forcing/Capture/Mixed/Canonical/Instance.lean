/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recipe
public import TopologyByExample.Forcing.Iteration.Iterand.Basic
public import TopologyByExample.Forcing.NoNewReals.TopNames

/-!
# Iterating orders given by uniform formulas

A recipe with fixed ground parameters determines an order in each
extension. Its three components have canonical names. The canonical
reservoir supplies the ambient names of conditions, allowing a countable
support iteration without any bound on the rank of the orders or a
fixed representation of their greatest elements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCanonical

open TransitiveModel CaptureIteration ProperIteration

/-- A recipe that defines an order in every extension of the ground. -/
structure Instance (M : CTM.{u}) (F : Recipe.{u}) (b c d : ZFSet.{u}) : Prop where
  first : b ∈ M.carrier
  second : c ∈ M.carrier
  third : d ∈ M.carrier
  total : ∀ N : CTM.{u}, M.carrier ⊆ N.carrier →
    ∃ Q : ForcingPoset N.carrier, Describes F Q b c d

namespace Instance

variable {M : CTM.{u}} {F : Recipe.{u}} {b c d κ : ZFSet.{u}} (h : Instance M F b c d)

open Classical in
/-- The canonical name of one component, computed from the prefix order. -/
def component (_ : Instance M F b c d) (R : Requirement.{u}) (p l : ZFSet.{u}) :=
  if a : ∃ x ∈ M.carrier, Canonical R M.carrier p l ∅ (check ∅ b) (check ∅ c) (check ∅ d) x
  then a.choose else ∅

/-- The component is internal and satisfies the canonical name relation. -/
theorem component_spec (R : Requirement.{u}) {p l : ZFSet.{u}} (hp : p ∈ M.carrier)
    (hl : l ∈ M.carrier) : h.component R p l ∈ M.carrier ∧
      Canonical R M.carrier p l ∅ (check ∅ b) (check ∅ c) (check ∅ d) (h.component R p l) := by
  have a := exists_canonical R hp hl (empty_mem _)
    (check_mem (empty_mem _) h.first) (check_mem (empty_mem _) h.second)
    (check_mem (empty_mem _) h.third)
  rw [component, dite_eq_left a]
  exact a.choose_spec

/-- The name is a definable term of the prefix order. -/
theorem component_term (R : Requirement.{u}) :
    DefTerm M.carrier fun ρ ↦ h.component R (ρ 1) (ρ 2) := by
  refine ⟨fun _ hv ↦ (h.component_spec R (hv 1) (hv 2)).1, ?_⟩
  have hd : DefinablePred M.carrier fun ρ ↦
      Canonical R M.carrier (ρ 2) (ρ 3) ∅ (check ∅ b) (check ∅ c) (check ∅ d) (ρ 0) :=
    ((((definable (canonical R 6 7 3 2 1 0 4)).spec (check_mem (empty_mem _) h.third)).spec
      (check_mem (empty_mem _) h.second)).spec (check_mem (empty_mem _) h.first)).spec (empty_mem _)
  refine hd.of_iff fun ρ hv ↦ ?_
  obtain ⟨hx, hc⟩ := h.component_spec R (hv 2) (hv 3)
  exact ⟨fun a ↦ unique (hv 0) hx a hc, fun e ↦ e.symm ▸ hc⟩

variable {P : ForcingPoset M.carrier}

include h in
/-- The canonical names form forced poset data over each possible prefix. -/
theorem data (ho : P.one = ∅) :
    ∃ D : ForcedPosetData M P,
      D.B = reservoir M.carrier P.P (h.component F.points P.P P.le)
        (h.component F.top P.P P.le) ∧
      D.qP = h.component F.points P.P P.le ∧
      D.qLe = h.component F.order P.P P.le ∧
      D.qOne = h.component F.top P.P P.le ∧
      ∀ G (hg : IsGeneric P G), Describes F (D.eval hg) b c d := by
  have he : Ready F P (check ∅ b) (check ∅ c) (check ∅ d) := by
    intro G hg
    simp only [val_check (ho ▸ hg.one_mem : ∅ ∈ G)]
    exact h.total _ (subset_genericExtension _ hg.one_mem)
  obtain ⟨D, hd⟩ := he.data (check_name ho h.first) (check_name ho h.second) (check_name ho h.third)
  have hp := h.component_spec F.points P.P_mem P.le_mem
  have hl := h.component_spec F.order P.P_mem P.le_mem
  have ht := h.component_spec F.top P.P_mem P.le_mem
  have hdp : D.qP = h.component F.points P.P P.le :=
    unique D.Q_P_mem hp.1 (ho ▸ hd.points) hp.2
  have hdl : D.qLe = h.component F.order P.P P.le :=
    unique D.Q_le_mem hl.1 (ho ▸ hd.order) hl.2
  have hdt : D.qOne = h.component F.top P.P P.le :=
    unique D.Q_one_mem ht.1 (ho ▸ hd.top) ht.2
  refine ⟨D, by rw [hd.pool, hdp, hdt], hdp, hdl, hdt, fun G hg ↦ ?_⟩
  simpa only [val_check (ho ▸ hg.one_mem : ∅ ∈ G)] using hd.eval _ hg

variable (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- Iterate this recipe for any length in the model. -/
def spec : CSIterSpec M κ where
  κ_mem := hκ
  κ_ord := ho
  stageB _ p l := reservoir M.carrier p (h.component F.points p l) (h.component F.top p l)
  stageQP _ := h.component F.points
  stageQle _ := h.component F.order
  stageQone _ := h.component F.top
  stageB_mem _ _ _ _ hp hl :=
    reservoir_mem hp (h.component_spec F.points hp hl).1 (h.component_spec F.top hp hl).1
  stageQP_mem _ _ _ _ hp hl := (h.component_spec F.points hp hl).1
  stageQle_mem _ _ _ _ hp hl := (h.component_spec F.order hp hl).1
  stageQone_mem _ _ _ _ hp hl := (h.component_spec F.top hp hl).1
  stageB_def := .eq' (.var 3) (.insert (h.component_term F.top)
    (.powersetIn (.prod (h.component_term F.points).dom.sUnion.dom (.var 1))))
  stageQP_def := .eq' (.var 3) (h.component_term F.points)
  stageQle_def := .eq' (.var 3) (h.component_term F.order)
  stage_forced _ _ _ h0 := by
    obtain ⟨D, hb, hp, hl, ht, -⟩ := h.data h0
    exact ⟨D, hb, hp, hl, ht⟩

/-- The recipe's variable greatest-element names have an internal table. -/
theorem topName : ∃ o, NoNewReals.TopName (h.spec hκ ho) o :=
  NoNewReals.TopName.exists_of_def _ (h.component_term F.top)

/-- The evaluated poset satisfies the recipe at any stage after any prefix. -/
theorem supplies {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hf : ∀ N : CTM.{u}, M.carrier ⊆ N.carrier → ∀ Q : ForcingPoset N.carrier,
      Describes F Q b c d → Φ N Q) :
    Supplies (h.spec hκ ho) Φ := by
  intro _ _ P h0 R hp hl ht G hg
  obtain ⟨D, -, hp', hl', ht', hd⟩ := h.data h0
  have he : R.eval hg = D.eval hg := ForcingPoset.ext_fields
    (by rw [R.eval_P hg, D.eval_P hg, hp, hp']; rfl)
    (by rw [R.eval_le hg, D.eval_le hg, hl, hl']; rfl)
    (by rw [R.eval_one hg, D.eval_one hg, ht, ht']; rfl)
  rw [he]
  exact hf _ (subset_genericExtension _ hg.one_mem) _ (hd G hg)

end Instance

end TopologyByExample.Forcing.CaptureCanonical
