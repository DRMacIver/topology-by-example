/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.Overlap
public import TopologyByExample.Theorems.AlphaJoins.FusionRows
public import TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Simultaneous convergence in three cardinal ranges

Combine the α₁ and α₁.₅ tests first in the common refinement of
their topologies. There remain fewer than 𝔱 tests, to which the
simultaneous thinning theorem applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

variable {I : Type} {X : Type*} [t : TopologicalSpace X] {x : X}
    {T : I → TopologicalSpace X} {k : Kind}

/-- For fewer than 𝔱 topologies either the α₂ or the α₃ condition
at the point persists under joint convergence. -/
theorem JointConvergence.two_three (h : JointConvergence x T)
    (hi : #I < towerNumber) (hk : k = .two ∨ k = .three)
    (hs : ∀ i, @Selects X (T i) k x) : Selects k x := by
  intro s hr _
  let F (i) := (@nhds X (T i) x).sets
  have hf (i) : ∀ U ∈ F i, ∀ n, (s n \ U).Finite :=
    fun U hu n ↦ (h _).mp (hr n).2.2 i U hu
  have hu (i) (r) (he : Fusion.Refines r s) :
      ∃ C, Captures r C k ∧ ∀ U ∈ F i, (C \ U).Finite := by
    have hr' : @Rows X (T i) x r := by
      intro n
      obtain ⟨hn, j, hj⟩ := he n
      exact ⟨(hr j).1.mono hj, hn, fun U hU ↦
        (hf i U hU j).subset (sdiff_subset_sdiff hj Subset.rfl)⟩
    obtain ⟨C, -, -, -, hc, he⟩ := hs i r hr'
      (fun h ↦ absurd h (by rcases hk with rfl | rfl <;> simp))
    exact ⟨C, he, hc⟩
  obtain ⟨A, ha, hc, hi, he, hh⟩ := Fusion.combine hi hk (fun n ↦ (hr n).2.1) F hf hu
  exact ⟨A, ha, hc, hi, (h A).mpr hh, he⟩

/-- Three separate bounds suffice for joint α₂ or α₃ at a point.
Count all the tests, the tests failing α₁ and the tests failing
α₁.₅, respectively. -/
theorem JointConvergence.two_three_of_bounds (h : JointConvergence x T)
    (hi : #I < boundingNumber)
    (hh : #{i | ¬@Selects X (T i) .one x} < distributivityNumber)
    (ht : #{i | ¬@Selects X (T i) .half x} < towerNumber)
    (hk : k = .two ∨ k = .three) (hs : ∀ i, @Selects X (T i) k x) :
    Selects k x := by
  classical
  let P (i : I) := @Selects X (T i) .half x
  let Y := {i // P i}
  let Z := {i // ¬P i}
  let a : Y → TopologicalSpace X := fun i ↦ T i
  let e (i : {i : Y | ¬@Selects X (a i) .one x}) :
      {i | ¬@Selects X (T i) .one x} := ⟨i.val, i.property⟩
  have he : Injective e := by
    intro i j h
    refine Subtype.ext (Subtype.ext ?_)
    exact congrArg (Subtype.val : {i | ¬@Selects X (T i) .one x} → I) h
  have he' := (mk_le_of_injective he).trans_lt hh
  have ha : @Selects X (⨅ i, a i) .half x :=
    @JointConvergence.half Y X (⨅ i, a i) x a (jointConvergence_iInf x a)
      ((mk_subtype_le _).trans_lt hi) he' (fun i ↦ i.property)
  let b : Option Z → TopologicalSpace X
    | none => ⨅ i, a i
    | some z => T z
  have hb : JointConvergence x b := by
    intro A
    rw [h A]
    constructor
    · intro hc z
      cases z with
      | none => exact (jointConvergence_iInf x a A).mpr fun i ↦ hc i
      | some z => exact hc z
    intro hc i
    by_cases hp : P i
    · exact (jointConvergence_iInf x a A).mp (hc none) ⟨i, hp⟩
    exact hc (some ⟨i, hp⟩)
  have hz : #(Option Z) < towerNumber := by
    rw [mk_option]
    exact add_lt_of_lt aleph0_lt_towerNumber.le ht
      (one_lt_aleph0.trans aleph0_lt_towerNumber)
  refine hb.two_three hz hk ?_
  rintro (_ | z)
  · let := ⨅ i, a i
    exact ha.weaken (by rcases hk with rfl | rfl <;> decide)
  exact hs z

end TopologyByExample.Alpha
