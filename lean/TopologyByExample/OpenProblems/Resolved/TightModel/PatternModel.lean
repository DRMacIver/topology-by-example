/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.LabelPatterns

/-!
# Forgetting the tags and lower entries in a dense-set request

The relation on nodes and sets of labels can be computed by
bounded separation in the submodel. It still allows an actual
condition to be recovered in that model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
variable {h l c d e v w γ L E F : ZFSet.{u}}

open Parts

namespace Kit

variable (B : Kit V)

/-- A bound independent of the tag, the cut and the old part. -/
abbrev domain (T : ZFSet.{u}) := ZFSet.prod T (powersetIn V B.L)

/-- Its powerset contains all of the projected requests. -/
theorem domain_mem (hT : T ∈ V) : B.domain T ∈ V :=
  prod_mem hT (powersetIn_mem B.labels)

/-- Fixed parameters used in bounded separation. -/
structure Aware (K T : ZFSet.{u}) : Prop where
  /-- The tree. -/
  tree : T ∈ K
  /-- The untagged arrays. -/
  raw : B.raw ∈ K
  /-- The labels. -/
  labels : B.L ∈ K
  /-- The label assignment. -/
  names : B.names ∈ K
  /-- The height function. -/
  heights : B.heights ∈ K
  /-- The sets of labels. -/
  sets : powersetIn V B.L ∈ K
  /-- The domain of the projected request. -/
  pairs : B.domain T ∈ K

/-- One parameter at all cuts. -/
theorem tagged_aware (hT : T ∈ V) : Tagged V (fun K ↦ B.Aware K T) := by
  apply (((((((Tagged.has hT).both (Tagged.has B.raw_mem)).both (Tagged.has B.labels)).both
    (Tagged.has B.names_mem)).both (Tagged.has B.heights_mem)).both
    (Tagged.has (powersetIn_mem B.labels))).both (Tagged.has (B.domain_mem hT))).imp
  rintro θ K _ ⟨⟨⟨⟨⟨⟨ht, hr⟩, hl⟩, hn⟩, hh⟩, hs⟩, hp⟩
  exact ⟨ht, hr, hl, hn, hh, hs, hp⟩

variable {Q : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Cover the labels above the cut by Y, recording the old part separately. -/
def project (t A T r α : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → Prop) :=
  Chart.relation T (powersetIn V B.L) fun d Y ↦ ∃ p ∈ A,
    Q p d ∧ B.Matches t A r α p Y

namespace Aware

variable {B} (H : B.Aware K T) (N : Model V θ K)
  (hq : Copies.Local K T Q) (ht : t ∈ K) (ha : α ∈ K) (hr : r ∈ K) (hA : A ∈ K)
include H N hq ht ha hr hA

set_option maxHeartbeats 600000 in
-- The test has a bounded quantifier for each part of the comparison.
/-- The projected request is in the elementary submodel. -/
theorem inside : B.project t A T r α Q ∈ K := by
  have hn : ∃ a, a ∈ K := ⟨t, ht⟩
  have h₁ := H.raw
  have h₂ := H.names
  have h₃ := H.heights
  have h₄ := H.labels
  have h₅ := H.sets
  have h₆ := H.tree
  have h₇ := N.aleph1 ht
  unfold project Chart.relation
  apply sep_mem_model N H.pairs
  rcases hq with ⟨E, he, rfl⟩ | ⟨E, he, rfl, _⟩ <;>
    unfold Matches Describes <;> bdef hn

set_option maxHeartbeats 600000 in
-- Here the bounded witness sought is a whole finite condition.
/-- A positive pair in the submodel has a witnessing list there. -/
theorem witness (hd : d ∈ K) (hy : Y ∈ K) (h : ZFSet.pair d Y ∈ B.project t A T r α Q) :
    ∃ p ∈ K, p ∈ A ∧ Q p d ∧ B.Matches t A r α p Y := by
  have hn : ∃ a, a ∈ K := ⟨t, ht⟩
  have h₁ := H.raw
  have h₂ := H.names
  have h₃ := H.heights
  have h₄ := H.labels
  have h₇ := N.aleph1 ht
  apply pick_bounded N hA _ (Chart.mem_relation.mp h).2.2
  rcases hq with ⟨E, he, rfl⟩ | ⟨E, he, rfl, _⟩ <;>
    unfold Matches Describes <;> bdef hn

end Aware

end Kit

end TopologyByExample.Forcing.LevelSelection
