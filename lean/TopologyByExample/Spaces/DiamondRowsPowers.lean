/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsColumns
public import TopologyByExample.Spaces.DiamondRowsAvoidance
import TopologyByExample.Theorems.FactorTransfers

/-!
# Hereditarily Lindelöf countable powers of a non-D space

A basic neighbourhood specifies bits in only finitely many factors
and columns. There are countably many choices for the set of factors.
With the factors fixed, the column-matching theorem applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology

namespace TopologyByExample.DiamondRows

open Tsaban

variable {J : Type} {X : Set Cantor}

private theorem finite_control {W : Set (J → X)} (hw : IsOpen W) {x} (hx : x ∈ W) :
    ∃ (K : Finset J) (L : Finset Ω), ∀ y : J → X,
      (∀ i ∈ K, EqOn (y i).val (x i).val ↑L) → y ∈ W := by
  classical
  obtain ⟨K, U, hu, hs⟩ := isOpen_pi_iff.mp hw x hx
  have control (i : J) : ∃ L : Finset Ω, ∀ y : X,
      EqOn y.val (x i).val ↑L → i ∈ K → y ∈ U i := by
    by_cases hi : i ∈ K
    · obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (hu i hi).1
      have hxi : (x i).val ∈ V := by
        change x i ∈ Subtype.val ⁻¹' V
        rw [he]
        exact (hu i hi).2
      obtain ⟨L, u, ho, hm⟩ := isOpen_pi_iff.mp hv _ hxi
      refine ⟨L, fun y hy _ ↦ ?_⟩
      rw [← he]
      refine hm fun j hj ↦ ?_
      rw [hy hj]
      exact (ho j hj).2
    exact ⟨∅, fun _ _ h ↦ (hi h).elim⟩
  choose L hL using control
  refine ⟨K, K.biUnion L, fun y hy ↦ hs fun i hi ↦ hL i (y i) ?_ hi⟩
  exact (hy i hi).mono fun _ hj ↦ Finset.mem_biUnion.mpr ⟨i, hi, hj⟩

/-- Matching on disjoint column tuples rules out right-separated sequences
of length ω₁ in every countable power. -/
theorem Matching.power (h : Matching X) (J : Type) [Countable J] :
    HereditarilyLindelofSpace (J → X) := by
  classical
  refine OpenProblems.Solutions.MooreLSpace.hereditarilyLindelofSpace_of_forall_not_rightSeparated
    isTopologicalBasis_opens ?_
  intro z U ho hz
  choose K L hh using fun a ↦ finite_control (show IsOpen (U a) from ho a) (hz a)
  obtain ⟨T, -, ht, hk⟩ := thin not_countable_univ K
  obtain ⟨c, hc⟩ : T.Nonempty := ne_empty_iff_nonempty.mp (fun h ↦ ht (h ▸ countable_empty))
  obtain ⟨a, ha, b, -, hab, hp⟩ :=
    h.columns ht (fun a (i : K c) ↦ (z a i).val) (fun a i ↦ (z a i).property) L
  refine ⟨a, b, hab, hh a (z b) ?_⟩
  rw [hk a ha c hc]
  exact fun i hi ↦ hp ⟨i, hi⟩

/-- Simultaneous patterns give the matching property. -/
theorem Simultaneous.hasMatching (h : Simultaneous X) : Matching X :=
  fun ht z hz v hi hd ↦ h.matching ht z hz v hi hd

/-- Simultaneous patterns outside a countable set give hereditary Lindelöfness
of every countable power. -/
theorem Simultaneous.power (h : Simultaneous X) (J : Type) [Countable J] :
    HereditarilyLindelofSpace (J → X) :=
  Matching.power h.hasMatching J

/-- A run in which the finite patterns match on disjoint column tuples. -/
structure MatchedRun extends Run where
  /-- Matching for the space of rows. -/
  hasMatching : Matching (range toRun.x)

namespace MatchedRun

variable (C : MatchedRun)

/-- The subspace of the cube consisting of the rows. -/
abbrev Space := C.toRun.Space

/-- All countable powers are hereditarily Lindelöf. -/
theorem power (J : Type) [Countable J] : HereditarilyLindelofSpace (J → C.Space) :=
  Matching.power C.hasMatching J

/-- Nevertheless no closed discrete kernel works for the label assignment. -/
theorem not_vanDouwenDSpace : ¬ VanDouwenDSpace C.Space := by
  have := C.power ℕ
  have : HereditarilyLindelofSpace C.Space := Factors.Power.hereditaryLindelof
  exact C.toRun.notD_of_lindelof inferInstance

end MatchedRun

namespace Construction

variable (C : Construction)

/-- The diamond recursion yields a run with matching patterns. -/
def matched : MatchedRun := ⟨C.toRun, C.simultaneous.hasMatching⟩

/-- All countable powers, including all finite ones, are hereditarily Lindelöf. -/
theorem power (J : Type) [Countable J] : HereditarilyLindelofSpace (J → C.Space) :=
  C.simultaneous.power J

/-- The row space itself is hereditarily Lindelöf. -/
theorem hereditarilyLindelof : HereditarilyLindelofSpace C.Space := by
  have := C.power ℕ
  exact Factors.Power.hereditaryLindelof

/-- The space of diamond rows fails the D-property. -/
theorem not_vanDouwenDSpace : ¬ VanDouwenDSpace C.Space :=
  C.matched.not_vanDouwenDSpace

end Construction

end TopologyByExample.DiamondRows
