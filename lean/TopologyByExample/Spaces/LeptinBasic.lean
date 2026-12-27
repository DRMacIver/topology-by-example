/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPTopology

/-!
# Countable-coordinate tests on finite binary supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

/-- The finite-support Boolean sum with the topology of agreement
on countably many coordinates. -/
abbrev SumSpace (I : Type) := Row {s : Set I | s.Finite}

/-- The ordinary product of copies of the sum. -/
abbrev Power (I J : Type) := J → SumSpace I

variable {I J : Type} {A : Set I}

theorem finite (x : SumSpace I) : x.val.Finite := x.mem

/-- Retain the chosen columns and put zeros everywhere else. -/
def trim (A : Set I) (x : SumSpace I) : SumSpace I :=
  ⟨x.val ∩ A, (finite x).inter_of_left _⟩

theorem trim_agree (x : SumSpace I) : Agree x.val (trim A x).val A :=
  fun _ ha ↦ ⟨fun hx ↦ ⟨hx, ha⟩, And.left⟩

theorem continuous_trim (A : Set I) : Continuous (trim A) := by
  apply continuous_def.mpr
  intro U hu
  refine RankedP.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨L, hl, hs⟩ := RankedP.isOpen_iff.mp hu _ hx
  refine ⟨L, hl, fun y hy ↦ hs ?_⟩
  intro a ha
  exact and_congr (hy a ha) Iff.rfl

/-- A finite set of rows, with the same column tests in every row. -/
def window (x : Power I J) (R : Finset J) (A : Set I) : Set (Power I J) :=
  {y | ∀ j ∈ R, Agree (y j).val (x j).val A}

theorem mem_window {x : Power I J} {R : Finset J} : x ∈ window x R A :=
  fun _ _ ↦ Agree.refl

theorem window_open (x : Power I J) (R : Finset J) (ha : A.Countable) :
    IsOpen (window x R A) :=
  isOpen_set_pi (s := fun j ↦ box (x j) A) R.finite_toSet fun _ _ ↦
    (box_clopen _ ha).isOpen

theorem small {x : Power I J} {U : Set (Power I J)} (hu : U ∈ 𝓝 x) :
    ∃ (R : Finset J) (A : Set I), A.Countable ∧ window x R A ⊆ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨R, W, hw, hs⟩ := isOpen_pi_iff.mp ho x hx
  choose! L hl ht using fun j hj ↦ RankedP.isOpen_iff.mp (hw j hj).1 _ (hw j hj).2
  refine ⟨R, ⋃ j ∈ R, L j, R.countable_toSet.biUnion hl, fun y hy ↦ hv (hs ?_)⟩
  exact fun j hj ↦ ht j hj ((hy j hj).mono (subset_biUnion_of_mem hj))

end TopologyByExample.Leptin
