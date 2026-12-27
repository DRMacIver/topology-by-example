/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.BorelTests

/-!
# Coanalytic validity of component certificates

The requirement that each partition work at every surviving point is
a universal Polish quantifier over a Borel predicate. Well-foundedness
is coanalytic and the endpoint conditions are Borel. Missing endpoints
are handled separately so the result applies to arbitrary Borel families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open MeasureTheory DescriptiveSetTheory

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

section

variable [SecondCountableTopology X]

theorem system_iff (Y : Set X) (x : X) (c : Code X) :
    System Y x (earlier c) (sides c) ↔ WellFounded (earlier c) ∧
      (∀ i, x ∈ (sides c i).1) ∧
      ∀ i, ∀ u ∈ before Y (earlier c) (sides c) i, u ∈ (sides c i).1 ↔ u ∉ (sides c i).2 :=
  ⟨fun h ↦ ⟨h.wf, fun i ↦ (h.test i).keep, fun i ↦ (h.test i).sides⟩,
    fun h ↦ ⟨h.1, fun i ↦ ⟨closedOf_closed _, closedOf_closed _, h.2.1 i, h.2.2 i⟩⟩⟩

/-- Evidence against component membership. Outside the domain a dummy
code suffices, while inside the domain the code must separate the points. -/
def Evidence (Y : Set X) (x y : X) (c : Code X) : Prop :=
  ¬ (x ∈ Y ∧ y ∈ Y) ∨ Certificate Y x y (earlier c) (sides c)

theorem evidence_iff {S : Set X} {a b : X} :
    b ∉ connectedComponentIn S a ↔ ∃ c : Code X, Evidence S a b c := by
  by_cases hm : a ∈ S ∧ b ∈ S
  · simp only [Evidence, hm, and_self, not_true_eq_false, false_or]
    exact coded_iff hm.1 hm.2
  refine ⟨fun _ ↦ ⟨default, .inl hm⟩, fun _ hb ↦ hm ⟨?_, connectedComponentIn_subset S a hb⟩⟩
  exact connectedComponentIn_nonempty_iff.mp ⟨b, hb⟩

end

variable [PolishSpace X] [PolishSpace Z] {x y : Z → X} {Y : Z → Set X} {c : Z → Code X}

theorem system_coanalytic (hY : BorelFamily Y) (hx : Continuous x) (hc : Continuous c) :
    AnalyticSet {z | System (Y z) (x z) (earlier (c z)) (sides (c z))}ᶜ := by
  let K := {z | ∀ i, x z ∈ (sides (c z) i).1}
  let P := fun i ↦ {z | ∀ u ∈ before (Y z) (earlier (c z)) (sides (c z)) i,
    u ∈ (sides (c z) i).1 ↔ u ∉ (sides (c z) i).2}
  have he : {z | System (Y z) (x z) (earlier (c z)) (sides (c z))} =
      {z | WellFounded (earlier (c z))} ∩ (K ∩ ⋂ i, P i) := by
    ext z
    simp only [K, P, mem_inter_iff, mem_iInter, mem_ofPred_eq, system_iff]
  rw [he]
  refine coanalytic_inter (coanalytic_wellFounded (earlier_borel hc)) (coanalytic_inter
    (borel_coanalytic (borel_forall (left_borel hc hx))) (coanalytic_iInter ?_))
  exact fun i ↦ coanalytic_forall (partition_borel hY hc i)

theorem certificate_coanalytic (hY : BorelFamily Y) (hx : Continuous x) (hy : Continuous y)
    (hc : Continuous c) :
    AnalyticSet {z | Certificate (Y z) (x z) (y z) (earlier (c z)) (sides (c z))}ᶜ := by
  have ho : MeasurableSet[borel Z] {z | ∃ i, y z ∉ (sides (c z) i).1} := by
    refine borel_exists fun i ↦ ?_
    exact (left_borel hc hy i).compl
  exact coanalytic_inter (system_coanalytic hY hx hc) (borel_coanalytic ho)

theorem evidence_coanalytic (hY : BorelFamily Y) (hx : Continuous x) (hy : Continuous y)
    (hc : Continuous c) :
    AnalyticSet {z | Evidence (Y z) (x z) (y z) (c z)}ᶜ := by
  have hm := ((hY.at_point hx).inter (hY.at_point hy)).compl
  exact coanalytic_union (borel_coanalytic hm) (certificate_coanalytic hY hx hy hc)

end Components

end TopologyByExample.ConnectedCuts
