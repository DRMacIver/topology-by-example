/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanTests
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.TinyBundle017
public import TopologyByExample.Theorems.SequentialCube

/-!
# `TopologyByExample.Spaces.TinyBundle021`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.HighDimDispersionPartition
section _Consolidated_001

/-!
# A closed obstruction to weak infinite dimensionality in the dispersion quotient

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.Spaces.HighDimDispersionPolishSpace

/-- A closed Rubin–Schori–Walsh subspace rules out weak infinite dimensionality. -/
theorem not_weaklyInfiniteDimensional : ¬WeaklyInfiniteDimensionalSpace Space :=
  fun _ ↦ rswSpace_not_weaklyInfiniteDimensional
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      isClosedEmbedding_rswEmbedding)

end TopologyByExample.Spaces.HighDimDispersionPolishSpace
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.FanBridgeTree
section _Consolidated_002

/-!
# A tree of converging families of punctured fans

Each prescribed convergence in a binary cube is carried by the feet of a family of fans.
The other marked point of each fan is attached to the vertex representing the corresponding
term or limit. This separates the convergence requirements at each vertex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.SequentialBridge TopologyByExample.BiconnectedBridge

namespace TopologyByExample

namespace FanBridgeTree

/-- A sequence of defective points with a specified limit in the cube. -/
structure TrialOf (ι : Type) [FanTests.System ι] where
  /-- Terms. -/
  u : ℕ → (Set ι → Bool)
  /-- Limit. -/
  x : (Set ι → Bool)
  bad : ∀ n, FanTests.Defect (u n)
  used : FanTests.Allowed x
  conv : Tendsto u atTop (𝓝 x)

/-- The limit is indexed by `none`. -/
def TrialOf.atIndex {ι : Type} [FanTests.System ι] (s : TrialOf ι) : Option ℕ → (Set ι → Bool)
  | none => s.x
  | some n => s.u n

/-- Tests on the uniform index set. -/
abbrev Test := TrialOf I

/-- All points except the attachment point. -/
abbrev Tip := {z : Z // z ≠ q}

/-- The foot of a fan. -/
def foot : Tip := ⟨p, p_ne_q⟩

end FanBridgeTree

open FanBridgeTree

/-- Principal vertices, ordinary cube points and points of the auxiliary fans. -/
inductive MetricTree (ι : Type) [FanTests.System ι] where
  /-- Global apex. -/
  | apex (i : ι)
  /-- Ordinary point of the cube at a vertex. -/
  | child (w : MetricTree ι) (z : {x : (Set ι → Bool) // FanTests.Defect x})
  /-- A point in one of the fans implementing a convergence test. -/
  | port (w : MetricTree ι) (s : TrialOf ι) (j : Option ℕ) (t : Tip)

/-- The metric fan bridge tree on the uniform index set. -/
abbrev FanBridgeTree := MetricTree I

namespace FanBridgeTree

export MetricTree (apex child port)

variable {ι : Type} [FanTests.System ι]

local notation "Model" => MetricTree ι
local notation "Trial" => TrialOf ι


/-- The vertex corresponding to a cube point. -/
def point (w : Model) (x : (Set ι → Bool)) : Model := by
  classical
  exact if hx : FanTests.Defect x then child w ⟨x, hx⟩
    else if h : ∃ i, FanTests.evalAt i = x then apex h.choose else w

/-- The vertex corresponding to the term or limit of a test. -/
def target (w : Model) (s : Trial) (j : Option ℕ) := point w (s.atIndex j)

/-- Each test gives a block of countably many rows. Every neighbourhood of the
limit foot contains a uniform neighbourhood of the feet of all sufficiently late rows. -/
def BlockOpen (U : Set Model) : Prop :=
  (∀ w s j, IsOpen (port w s j ⁻¹' U)) ∧
    ∀ w s, port w s none foot ∈ U → ∃ r : ℝ, 0 < r ∧
      ∀ᶠ n in atTop, ∀ t ∈ ball foot r, port w s (some n) t ∈ U

/-- A set contains a ball of the same radius in every fan attached at a point of it. -/
def Thick (r : ℝ) (U : Set Model) : Prop :=
  ∀ w s j, target w s j ∈ U → ∀ t : Tip, dist t.val q < r → port w s j t ∈ U

/-- Uniformly thick block-open sets form a base. -/
def Good (U : Set Model) : Prop := BlockOpen U ∧ ∃ r, 0 < r ∧ Thick r U

theorem Good.inter {U V : Set Model} (hu : Good U) (hv : Good V) :
    Good (U ∩ V) := by
  refine ⟨⟨fun w s j ↦ (hu.1.1 w s j).inter (hv.1.1 w s j), ?_⟩, ?_⟩
  · intro w s h
    obtain ⟨r, hr, hU⟩ := hu.1.2 w s h.1
    obtain ⟨t, ht, hV⟩ := hv.1.2 w s h.2
    refine ⟨min r t, lt_min hr ht, ?_⟩
    filter_upwards [hU, hV] with n hn hm
    exact fun z hz ↦ ⟨hn _ (ball_subset_ball (min_le_left _ _) hz),
      hm _ (ball_subset_ball (min_le_right _ _) hz)⟩
  · obtain ⟨r, hr, hU⟩ := hu.2
    obtain ⟨t, ht, hV⟩ := hv.2
    exact ⟨min r t, lt_min hr ht, fun w s j h z hz ↦
      ⟨hU _ _ _ h.1 _ (lt_min_iff.mp hz).1, hV _ _ _ h.2 _ (lt_min_iff.mp hz).2⟩⟩

instance : TopologicalSpace Model where
  IsOpen S := ∀ x ∈ S, ∃ U, x ∈ U ∧ U ⊆ S ∧ Good U
  isOpen_univ := fun _ _ ↦ ⟨univ, trivial, Subset.rfl,
    ⟨fun _ _ _ ↦ isOpen_univ, fun _ _ _ ↦ ⟨1, one_pos,
      Eventually.of_forall fun _ _ _ ↦ trivial⟩⟩, 1, one_pos, fun _ _ _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h k := by
    intro x hx
    obtain ⟨U, hu, hU, gu⟩ := h _ hx.1
    obtain ⟨V, hv, hV, gv⟩ := k _ hx.2
    exact ⟨U ∩ V, ⟨hu, hv⟩, inter_subset_inter hU hV, gu.inter gv⟩
  isOpen_sUnion _ h := by
    intro x hx
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx
    obtain ⟨U, hu, hU, gu⟩ := h _ hs _ hxs
    exact ⟨_, hu, hU.trans (subset_sUnion_of_mem hs), gu⟩

theorem isOpen_iff {S : Set Model} :
    IsOpen S ↔ ∀ x ∈ S, ∃ U, x ∈ U ∧ U ⊆ S ∧ Good U := Iff.rfl

theorem Good.isOpen {U : Set Model} (h : Good U) : IsOpen U :=
  isOpen_iff.mpr fun _ hx ↦ ⟨_, hx, Subset.rfl, h⟩

/-- Rank decreases when moving to the attachment point of a row. -/
def rank : Model → ℕ
  | apex _ => 0
  | child w _ => rank w + 1
  | port w _ _ _ => rank w + 2

theorem rank_target_lt (w : Model) (s : Trial) (j : Option ℕ) (t : Tip) :
    rank (target w s j) < rank (port w s j t) := by
  unfold target point
  split_ifs <;> simp [rank]

end FanBridgeTree
end TopologyByExample
end

end _Consolidated_002
