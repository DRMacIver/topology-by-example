/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Crown

/-!
# Transporting the children's lists

Every coordinate of an array in the model is in the model.
Hence the pointwise comparison of labels and table traces
suffices for the full list comparison.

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

/-- The isomorphism preserves the array parameters and their comparisons. -/
structure Aligned (K h t : ZFSet.{u}) : Prop where
  /-- Tag in the model. -/
  inside : t ∈ K
  /-- The isomorphism preserves the tag. -/
  tag : apply h t = t
  /-- The arrays are a set in the model. -/
  arrays : B.raw ∈ K
  /-- The isomorphism preserves this set. -/
  raw : apply h B.raw = B.raw
  /-- Labels in the model are fixed. -/
  labels : ∀ l ∈ B.L, l ∈ K → apply h l = l
  /-- Tables in the model agree with their images. -/
  tables : ∀ p ∈ B.U, p ∈ K → apply h p ∈ B.U → B.rel (Model.height V K) p (apply h p)

namespace Aligned

variable {B} (H : B.Aligned K h t) (I : IsoPair V θ K L h)
include H I

/-- Array membership is preserved. -/
theorem iff_raw (hk : x ∈ K) : x ∈ B.raw ↔ apply h x ∈ B.raw := by
  rw [I.mem_iff hk H.arrays, H.raw]

/-- Pointwise agreement of the arrays through the cut of the model. -/
theorem same (hk : x ∈ K) (hx : x ∈ B.raw) :
    B.Same (Model.height V K) x (apply h x) := by
  intro n hn
  have hy := (H.iff_raw I hk).mp hx
  have hnk := I.model₁.countable_subset (I.model₁.omega_mem hk) isCountableIn_omega hn
  have he := I.fix hnk (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In
    (omega_subset_aleph1In hn))
  have hm := Chart.Filters.map_entry I hk (Slots.func B.letters hx)
    (isFunction_of_isFunc (Slots.func B.letters hy)) hn hnk
  obtain ⟨hl, hp, h'⟩ := of_prod (B.letter hx hn)
  obtain ⟨hlk, hpk⟩ := B.letter_model I.model₁ hx hk hn
  have hg := (congrArg (apply h) h').trans (I.map_pair hlk hpk)
  rw [he] at hm
  have eq := hm.symm.trans hg
  have hu := B.letter hy hn
  rw [eq] at hu
  rw [eq, left_pair, right_pair]
  exact ⟨(H.labels _ hl hlk).symm, H.tables _ hp hpk (ZFSet.pair_mem_prod.mp hu).2⟩

/-- The isomorphism takes the tagged arrays of one model onto those of the other. -/
theorem tagged (hk : x ∈ K) (hx : x ∈ B.tagged t) :
    apply h x ∈ B.tagged t ∧ B.Agree (Model.height V K) x (apply h x) := by
  obtain ⟨hx', he⟩ := B.read hx
  obtain ⟨ht, ha⟩ := B.parts_model I.model₁ hx hk
  have he' := (congrArg (apply h) he).trans (I.map_pair ht ha)
  rw [H.tag] at he'
  rw [he']
  refine ⟨B.tag t ((H.iff_raw I ha).mp hx'), ?_⟩
  unfold Agree
  rw [right_pair]
  exact ⟨H.iff_raw I ha, H.same I ha hx'⟩

/-- A tagged array from the second model has a preimage with the same trace. -/
theorem pull (hk : y ∈ L) (hy : y ∈ B.tagged t) :
    ∃ x ∈ K, x ∈ B.tagged t ∧ B.Agree (Model.height V K) y x := by
  obtain ⟨_, hyk⟩ := B.parts_model I.model₂ hy hk
  obtain ⟨x, hx, he⟩ := I.preimage hyk
  have hr := (H.iff_raw I hx).mpr (he.symm ▸ (B.read hy).1)
  refine ⟨_, I.model₁.pair H.inside hx, B.tag t hr, ?_⟩
  unfold Agree
  rw [right_pair, ← he]
  exact ⟨(H.iff_raw I hx).symm, (B.equiv _).symm (H.same I hx hr)⟩

/-- A label suitable for the first model works for the second as well. -/
theorem offers (hr : B.Ready L) (ho : B.Offers K l) : B.Offers L l := by
  refine ⟨ho.label, ho.good, ho.height.trans I.height_eq, ?_⟩
  intro p hp hpk
  obtain ⟨y, hy, hyk, he⟩ := hr.cover _ hp hpk
  obtain ⟨x, hx, rfl⟩ := I.preimage hyk
  have hr' := (H.iff_raw I hx).mpr hy
  have hs := (H.same I hx hr') _ ZFSet.omega_zero
  rw [← he]
  exact B.change ho.label (by rw [ho.height]; exact hs.2) (ho.passes _ (B.table hr')
    (B.letter_model I.model₁ hr' hx ZFSet.omega_zero).2)

end Aligned

end Kit

end TopologyByExample.Forcing.LevelSelection
