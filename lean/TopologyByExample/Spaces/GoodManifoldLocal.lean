/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldOldControl
public import TopologyByExample.Spaces.GoodManifoldFibreControl
public import TopologyByExample.Theorems.PrueferAttachmentCharts

/-!
# Controls retained at a completed stage

The stage predicate records the concrete charts and geometric controls needed
at subsequent attachments. All fields refer to the fixed carrier and literal
strip, fibre and origin maps. It is a predicate on a topology, with no existence
assertion. The active ladder indices are exactly the one-level rank rises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- A fibre already present in a completed stage. -/
def stageFibre (a : Index) (b : PositiveIndex) (hb : b.val ≤ a) (r : Fibre) : stage a :=
  ⟨fibrePoint b r, hb⟩

/-- An origin already present in a completed stage. -/
def stageOriginPoint (a : Index) (b : PositiveIndex) (hb : b.val ≤ a) : stage a :=
  stageFibre a b hb icoZero

/-- The original vertical line below an origin already present in the stage. -/
def stageVertical (a : Index) (b : PositiveIndex) (hb : b.val ≤ a)
    (r : Ioo (0 : ℝ) 1) : stage a :=
  ⟨stripPoint (positiveCut b, r), strictMono_cut (hb.trans_lt (lt_next a))⟩

/-- The selected ladder positions that rise by one rank at their limit. -/
def Active (G : ClubGuessingStarSequence) (S : StationaryLevels) (b : LimitStage) (n : ℕ) : Prop :=
  S.level ((G.ladder b).point (n + 1)) + 1 = S.level b

/-- Precisely the geometric controls retained by the actual completed-stage construction. -/
structure LocalControl (G : ClubGuessingStarSequence) (S : StationaryLevels)
    (a : Index) (t : TopologicalSpace (stage a)) : Prop where
  /-- The completed stage is a plane. -/
  plane : letI := t; Nonempty (stage a ≃ₜ (ℝ × ℝ))
  /-- The original bounded strip retains its topology and stays open. -/
  stripEmbedding : @IsOpenEmbedding (BoundedStrip a) (stage a) inferInstance t (boundedStripPoint a)
  /-- Every inserted point is approached by the original strip. -/
  stripDense : letI := t; DenseRange (boundedStripPoint a)
  /-- The literal blowdown remains continuous. -/
  blowdownContinuous : @Continuous (stage a) (LongRay × Ioc (0 : ℝ) 1) t inferInstance
    (fun p ↦ blowdown p.val)
  /-- The entire bounded origin set is closed. -/
  originsClosed : letI := t; IsClosed {p : stage a | ∃ b : PositiveIndex, p.val = origin b}
  /-- Each origin has a neighbourhood whose other origins have smaller rank. -/
  lowerOriginNeighbourhood : letI := t; ∀ b : PositiveIndex, ∀ hb : b.val ≤ a,
    ∃ U : Set (stage a), IsOpen U ∧ stageOriginPoint a b hb ∈ U ∧
      ∀ c : PositiveIndex, ∀ hc : c.val ≤ a, stageOriginPoint a c hc ∈ U →
        c = b ∨ S.level c.val < S.level b.val
  /-- Every earlier fibre retains an actual standard insertion chart. -/
  fibreCharts : letI := t; ∀ b : PositiveIndex, ∀ hb : b.val ≤ a,
    ∃ j : PrueferAttachment.Attached PrueferAttachment.planeSlit → stage a,
      IsOpenEmbedding j ∧ ∀ r : Fibre,
        j (PrueferAttachment.fibre PrueferAttachment.planeSlit r) = stageFibre a b hb r
  /-- The central vertical converges to its inserted origin. -/
  verticalLimit : letI := t; ∀ b : PositiveIndex, ∀ hb : b.val ≤ a,
    Tendsto (stageVertical a b hb) atTop (𝓝 (stageOriginPoint a b hb))
  /-- Every fixed compact fibre head is eventually captured along the active ladder. -/
  compactTail : letI := t; ∀ b : LimitStage, ∀ hb : b.val ≤ a,
    ∀ K : Set Fibre, IsCompact K →
      ∀ U ∈ 𝓝 (stageOriginPoint a (positiveLimit G b) hb), ∃ k : ℕ, ∀ n ≥ k,
        Active G S b n →
          stageFibre a (positiveLadder G b n) (((G.ladder b).below (n + 1)).le.trans hb) '' K ⊆ U

/-- A closed origin set with lower-rank neighbourhoods has closed upper rank levels. -/
theorem isClosed_upper_origin_rank {Y : Type*} {A : Type*} [TopologicalSpace Y]
    (o : A → Y) (rank : A → ℕ) (hc : IsClosed (range o))
    (hlower : ∀ b : A, ∃ U : Set Y, IsOpen U ∧ o b ∈ U ∧
      ∀ c : A, o c ∈ U → c = b ∨ rank c < rank b) (n : ℕ) :
    IsClosed (o '' {b | n ≤ rank b}) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  by_cases hyo : y ∈ range o
  · obtain ⟨b, rfl⟩ := hyo
    have hb : rank b < n := by
      by_contra h
      exact hy ⟨b, le_of_not_gt h, rfl⟩
    obtain ⟨U, hU, hbU, hlow⟩ := hlower b
    refine ⟨U, ?_, hU, hbU⟩
    intro y hyU
    rintro ⟨c, hc, rfl⟩
    rcases hlow c hyU with rfl | hcb
    · exact (not_le_of_gt hb) hc
    · exact (not_le_of_gt (hcb.trans hb)) hc
  · refine ⟨(range o)ᶜ, ?_, hc.isOpen_compl, hyo⟩
    exact compl_subset_compl.2 (image_subset_range _ _)

end TopologyByExample.GoodManifold
