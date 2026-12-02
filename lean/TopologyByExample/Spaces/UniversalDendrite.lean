/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAttachmentPorts

/-!
# A scheduled inverse limit of actual dendrite attachments

The stages begin with the unit interval. At each step a new interval is
attached at a retained rational port. A pairing schedule revisits every port
of every earlier stage infinitely often. The actual inverse limit is a
nondegenerate dendrite. Universality and the precise branch-point structure
are established separately from the existence of this carrier.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- One actual compact metric dendrite with a retained rational port sequence. -/
structure Stage where
  /-- The stage's carrier. -/
  carrier : Type
  /-- The compatible metric. -/
  [metric : MetricSpace carrier]
  /-- Compactness of the stage. -/
  [compact : CompactSpace carrier]
  /-- Connectedness and nonemptiness of the stage. -/
  [connected : ConnectedSpace carrier]
  /-- Local connectedness of the stage. -/
  [locallyConnected : LocallyConnectedSpace carrier]
  /-- At least two points remain at every stage. -/
  [nontrivial : Nontrivial carrier]
  /-- The stage contains no simple closed curve. -/
  noCircle : NoSimpleClosedCurve carrier
  /-- The compact linear cover giving continuumwise-dense rational points. -/
  cover : CountableLinearCover carrier
  /-- The retained points available for future attachments. -/
  port : ℕ → carrier
  /-- Every rational cover point occurs in the port sequence. -/
  coversRationals : cover.rationalSet ⊆ range port

attribute [instance] Stage.metric Stage.compact Stage.connected
  Stage.locallyConnected Stage.nontrivial

/-- Each stage satisfies the standard dendrite definition. -/
theorem Stage.dendriteSpace (A : Stage) : DendriteSpace A.carrier :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, A.noCircle⟩

/-- Ports meet every nondegenerate subcontinuum of their stage. -/
theorem Stage.port_meets_subcontinuum (A : Stage) {S : Set A.carrier}
    (hS : IsCompact S) (hSc : IsPreconnected S) (hSn : ¬S.Subsingleton) :
    (S ∩ range A.port).Nonempty := by
  obtain ⟨x, hxS, hx⟩ := A.cover.rationalSet_meets_subcontinuum hS hSc hSn
  exact ⟨x, hxS, A.coversRationals hx⟩

/-- The initial interval, with its rational ports. -/
def initialStage : Stage := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let D := CountableLinearCover.ofRealInjection
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(I, ℝ)) Subtype.val_injective
  have hI : HereditarilyUnicoherentSpace I := fun _ _ _ hS _ hT ↦
    (hS.ordConnected.inter hT.ordConnected).isPreconnected
  exact {
    carrier := I
    noCircle := hI.noSimpleClosedCurve
    cover := D
    port := rationalIntervalPort
    coversRationals := by
      intro x hx
      obtain ⟨n, y, hy, rfl⟩ := mem_iUnion.mp hx
      rw [range_rationalIntervalPort]
      exact hy }

/-- Construct the next actual stage by attaching an interval at a specified point. -/
def nextStage (A : Stage) (p : A.carrier) : Stage := by
  let : Nontrivial (ArcAttachment.Space p) := (ArcAttachment.surjective_projection p).nontrivial
  exact {
    carrier := ArcAttachment.Space p
    noCircle := (ArcAttachment.dendriteSpace p A.dendriteSpace).2.2.2.2
    cover := ArcAttachment.linearCover A.cover p
    port := ArcAttachment.nextPort p A.port
    coversRationals := ArcAttachment.rationalSet_subset_range_nextPort A.cover p
      A.port A.coversRationals }

/-- The source stage scheduled for a given attachment. -/
def scheduledStage (n : ℕ) : ℕ := (Nat.unpair n).1

/-- The source port scheduled for a given attachment. -/
def scheduledPort (n : ℕ) : ℕ := (Nat.unpair (Nat.unpair n).2).1

/-- Every scheduled source already exists when it is requested. -/
theorem scheduledStage_le (n : ℕ) : scheduledStage n ≤ n := Nat.unpair_left_le n

/-- Convert a retained source port to its index at the current stage. -/
def currentPortIndex (n : ℕ) : ℕ := 2 ^ (n - scheduledStage n) * scheduledPort n

/-- Every source-stage and port pair is scheduled at arbitrarily large times. -/
theorem schedule_unbounded (k i N : ℕ) :
    ∃ n ≥ N, scheduledStage n = k ∧ scheduledPort n = i := by
  refine ⟨Nat.pair k (Nat.pair i N), ?_, ?_, ?_⟩
  · exact (Nat.right_le_pair i N).trans (Nat.right_le_pair k _)
  · simp [scheduledStage]
  · simp [scheduledPort]

/-- The actual recursive sequence of finite arc attachments. -/
def stage : ℕ → Stage
  | 0 => initialStage
  | n + 1 => nextStage (stage n) ((stage n).port (currentPortIndex n))

/-- The point at which the next interval is actually attached. -/
def attachmentPoint (n : ℕ) : (stage n).carrier := (stage n).port (currentPortIndex n)

/-- The retraction forgetting the newest interval. -/
def bonding (n : ℕ) : C((stage (n + 1)).carrier, (stage n).carrier) :=
  ArcAttachment.projection (attachmentPoint n)

/-- The retained inclusion into the next stage. -/
def inclusion (n : ℕ) : C((stage n).carrier, (stage (n + 1)).carrier) :=
  ArcAttachment.base (attachmentPoint n)

/-- The retraction is a left inverse of the retained inclusion. -/
theorem bonding_inclusion (n : ℕ) (x : (stage n).carrier) : bonding n (inclusion n x) = x := rfl

/-- The retained port's next index is exactly twice its old index. -/
theorem inclusion_port (n i : ℕ) : inclusion n ((stage n).port i) = (stage (n + 1)).port (2 * i) :=
  (ArcAttachment.nextPort_even (attachmentPoint n) (stage n).port i).symm

/-- Every actual bonding map is surjective. -/
theorem surjective_bonding (n : ℕ) : Function.Surjective (bonding n) :=
  ArcAttachment.surjective_projection (attachmentPoint n)

/-- Every actual bonding map has connected fibres. -/
theorem hasConnectedFibers_bonding (n : ℕ) : HasConnectedFibers (bonding n) :=
  ArcAttachment.hasConnectedFibers_projection (attachmentPoint n)

/-- The actual inverse-limit carrier of the universal-dendrite construction. -/
abbrev Space := SequentialInverseLimit.Limit (X := fun n ↦ (stage n).carrier) bonding

/-- The constructed inverse limit is a dendrite in the standard sense. -/
theorem dendriteSpace : DendriteSpace Space :=
  SequentialInverseLimit.dendriteSpace (X := fun n ↦ (stage n).carrier) bonding
    (fun n ↦ (stage n).dendriteSpace) hasConnectedFibers_bonding

instance : CompactSpace Space := dendriteSpace.1
instance : MetrizableSpace Space := dendriteSpace.2.1
instance : ConnectedSpace Space := dendriteSpace.2.2.1
instance : LocallyConnectedSpace Space := dendriteSpace.2.2.2.1

instance : Nontrivial Space :=
  (SequentialInverseLimit.surjective_projection (X := fun n ↦ (stage n).carrier)
    bonding surjective_bonding 0).nontrivial

end TopologyByExample.UniversalDendriteConstruction
