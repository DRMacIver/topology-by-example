/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SinglePointBoundaries
public import TopologyByExample.Spaces.UniversalDendriteRetainedStages

/-!
# Persistent branch cuts in the constructed dendrite

The positive-height part of each newly attached arm defines an open branch
of the actual inverse limit. Its only possible boundary point is the retained
attachment center. Arms added at different times at the same center give
disjoint nonempty clopen sets in its puncture.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.UniversalDendriteConstruction

open SequentialInverseLimit DendriteTheory

/-- The inverse-limit point at which an arm is attached. -/
def armCenter (n : ℕ) : Space := retained n (attachmentPoint n)

/-- The retained tip of the interval added at a specified step. -/
def armTip (n : ℕ) : Space := retained (n + 1) (ArcAttachment.arm (attachmentPoint n) 1)

/-- Pull the new arm region back through all later finite stages. -/
def futureRegion (n m : ℕ) (hnm : n + 1 ≤ m) : Set (stage m).carrier :=
  Nat.leRecOn hnm (fun {k} U ↦ bonding k ⁻¹' U)
    {x : (stage (n + 1)).carrier | ArcAttachment.height (attachmentPoint n) x ≠ 0}

/-- At its first stage the arm region is exactly the nonzero-height part. -/
theorem futureRegion_self (n : ℕ) : futureRegion n (n + 1) le_rfl =
    {x | ArcAttachment.height (attachmentPoint n) x ≠ 0} := Nat.leRecOn_self _

/-- Future arm regions pull back under each actual bonding retraction. -/
theorem futureRegion_succ (n m : ℕ) (hnm : n + 1 ≤ m) :
    futureRegion n (m + 1) (Nat.le_succ_of_le hnm) = bonding m ⁻¹' futureRegion n m hnm :=
  Nat.leRecOn_succ hnm _

/-- Every finite-stage future region has just the retained center as a possible boundary point. -/
theorem pointBoundary_futureRegion (n m : ℕ) (hnm : n + 1 ≤ m) :
    PointBoundary (futureRegion n m hnm)
      (forward (X := fun n ↦ (stage n).carrier) inclusion (n + 1) m hnm
        (inclusion n (attachmentPoint n))) := by
  induction m, hnm using Nat.le_induction with
  | base =>
    rw [futureRegion_self, forward_self]
    exact ArcAttachment.pointBoundary_newArm (attachmentPoint n)
  | succ m hnm ih =>
    rw [futureRegion_succ n m hnm, forward_succ inclusion (n + 1) m hnm]
    exact ArcAttachment.PointBoundary.preimage_projection (attachmentPoint m) ih

/-- The center in a later finite stage is the projection of the actual retained center. -/
theorem projection_armCenter_above (n m : ℕ) (hnm : n + 1 ≤ m) :
    projection (X := fun n ↦ (stage n).carrier) bonding m (armCenter n) =
      forward (X := fun n ↦ (stage n).carrier) inclusion (n + 1) m hnm
        (inclusion n (attachmentPoint n)) := by
  change projection (X := fun n ↦ (stage n).carrier) bonding m (retained n (attachmentPoint n)) = _
  rw [← retained_inclusion n (attachmentPoint n)]
  exact projection_retainedStage (X := fun n ↦ (stage n).carrier)
    bonding inclusion bonding_inclusion (n + 1) m hnm _

/-- The arm's open branch in the full constructed dendrite. -/
def armRegion (n : ℕ) : Set Space :=
  {z | ArcAttachment.height (attachmentPoint n)
    (projection (X := fun n ↦ (stage n).carrier) bonding (n + 1) z) ≠ 0}

/-- The full inverse-limit arm region has no boundary point except its retained center. -/
theorem pointBoundary_armRegion (n : ℕ) : PointBoundary (armRegion n) (armCenter n) := by
  let U : ∀ m, Set (stage m).carrier := fun m ↦
    if h : n + 1 ≤ m then futureRegion n m h else ∅
  have hU (m : ℕ) (hnm : n + 1 ≤ m) : PointBoundary (U m) ((armCenter n).val m) := by
    simp only [U, dite_eq_left hnm]
    change PointBoundary _ (projection (X := fun n ↦ (stage n).carrier) bonding m (armCenter n))
    rw [projection_armCenter_above n m hnm]
    exact pointBoundary_futureRegion n m hnm
  have hb (m : ℕ) (hnm : n + 1 ≤ m) : U (m + 1) = bonding m ⁻¹' U m := by
    simp only [U, dite_eq_left hnm, dite_eq_left (Nat.le_succ_of_le hnm)]
    exact futureRegion_succ n m hnm
  have h := pointBoundary_limit (X := fun n ↦ (stage n).carrier)
    bonding (armCenter n) (n + 1) U hU hb
  convert h using 1
  ext z
  simp only [armRegion, U, dite_eq_left le_rfl, futureRegion_self, mem_ofPred_eq]
  rfl

/-- The retained tip belongs to its arm region. -/
theorem armTip_mem_armRegion (n : ℕ) : armTip n ∈ armRegion n := by
  change ArcAttachment.height (attachmentPoint n)
    (projection (X := fun n ↦ (stage n).carrier) bonding (n + 1)
      (retained (n + 1) (ArcAttachment.arm (attachmentPoint n) 1))) ≠ 0
  rw [show projection (X := fun n ↦ (stage n).carrier) bonding (n + 1)
      (retained (n + 1) (ArcAttachment.arm (attachmentPoint n) 1)) =
        ArcAttachment.arm (attachmentPoint n) 1 from
    projection_retainedStage_self (X := fun n ↦ (stage n).carrier)
      bonding inclusion bonding_inclusion (n + 1) _]
  exact one_ne_zero

/-- Projection of the retained center back to its source stage is its attachment point. -/
theorem projection_armCenter (n : ℕ) :
    projection (X := fun n ↦ (stage n).carrier) bonding n (armCenter n) = attachmentPoint n :=
  projection_retainedStage_self (X := fun n ↦ (stage n).carrier)
    bonding inclusion bonding_inclusion n _

/-- Every point in an arm region projects to its attachment point in the preceding stage. -/
theorem projection_of_mem_armRegion {n : ℕ} {z : Space} (hz : z ∈ armRegion n) :
    projection (X := fun n ↦ (stage n).carrier) bonding n z = attachmentPoint n := by
  rw [← bonding_projection (X := fun n ↦ (stage n).carrier) bonding n z]
  exact (projection (X := fun n ↦ (stage n).carrier) bonding (n + 1) z).property.resolve_left hz

/-- Distinct arms at the same retained center have disjoint open branches. -/
theorem disjoint_armRegion_of_lt {m n : ℕ} (hmn : m < n) (hc : armCenter m = armCenter n) :
    Disjoint (armRegion m) (armRegion n) := by
  apply disjoint_left.mpr
  intro z hzM hzN
  have hn : projection (X := fun n ↦ (stage n).carrier) bonding n z =
      projection (X := fun n ↦ (stage n).carrier) bonding n (armCenter n) :=
    (projection_of_mem_armRegion hzN).trans (projection_armCenter n).symm
  have hm := projection_eq_of_le (X := fun n ↦ (stage n).carrier) bonding
    (show m + 1 ≤ n by omega) hn
  have hcM : armCenter n ∈ armRegion m := by
    change ArcAttachment.height (attachmentPoint m)
      (projection (X := fun n ↦ (stage n).carrier) bonding (m + 1) (armCenter n)) ≠ 0
    rw [← hm]
    exact hzM
  exact (pointBoundary_armRegion m).not_mem (hc ▸ hcM)

/-- Retaining a point after any finite number of inclusions gives the same limit point. -/
theorem retained_forward (m n : ℕ) (hmn : m ≤ n) (x : (stage m).carrier) :
    retained n (forward (X := fun n ↦ (stage n).carrier) inclusion m n hmn x) = retained m x := by
  induction n, hmn using Nat.le_induction with
  | base => rw [forward_self]; rfl
  | succ n hmn ih =>
    rw [forward_succ inclusion m n hmn]
    change retained (n + 1) (inclusion n (forward inclusion m n hmn x)) = _
    rw [retained_inclusion]
    exact ih

/-- Each retained rational port is the center of arbitrarily late distinct new arms. -/
theorem armCenter_at_retained_port (k i N : ℕ) :
    ∃ n ≥ N, armCenter n = retained k ((stage k).port i) := by
  obtain ⟨n, hkn, hnN, hn⟩ := attachments_at_retained_port k i N
  refine ⟨n, hnN, ?_⟩
  change retained n (attachmentPoint n) = _
  rw [hn, retained_forward]

end TopologyByExample.UniversalDendriteConstruction
