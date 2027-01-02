/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.Part
public import TopologyByExample.Forcing.Model.Image
public import TopologyByExample.Forcing.Model.Expressions
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The points of a compact space of height at most three

For a family `A` of sets, take the disjoint union of the one-point
compactifications of its discrete members. Then add one more point
at infinity. We use distinct tags for the tips and the centres so
their disjointness does not depend on Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.Fan

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {A E D x y p q U V : ZFSet.{u}}

/-- The centre of the branch for `E`. -/
def centre (E : ZFSet.{u}) := ZFSet.pair E ∅

/-- An isolated point, tagged with its branch. -/
def tip (E x : ZFSet.{u}) := ZFSet.pair E {x}

/-- The one-point compactification of a single discrete member. -/
def branch (E : ZFSet.{u}) := insert (centre E) (imageOf E (tip E))

/-- The disjoint sum, before adjoining the final point. -/
def total (A : ZFSet.{u}) := ZFSet.sUnion (imageOf A branch)

/-- The point at infinity is coded by the empty set. -/
def carrier (A : ZFSet.{u}) := insert ∅ (total A)

@[simp] theorem centre_ne_empty (E : ZFSet.{u}) : centre E ≠ ∅ := pair_ne_empty _ _
@[simp] theorem tip_ne_empty (E x : ZFSet.{u}) : tip E x ≠ ∅ := pair_ne_empty _ _

@[simp] theorem tip_ne_centre (E x D : ZFSet.{u}) : tip E x ≠ centre D := by
  intro h
  have he : ({x} : ZFSet.{u}) = ∅ := (ZFSet.pair_inj.mp h).2
  exact ZFSet.notMem_empty x (he ▸ ZFSet.mem_singleton.mpr rfl)

@[simp] theorem tip_inj : tip E x = tip D y ↔ E = D ∧ x = y := by
  constructor
  · intro h
    obtain ⟨he, hxy⟩ := ZFSet.pair_inj.mp h
    exact ⟨he, ZFSet.mem_singleton.mp (hxy ▸ ZFSet.mem_singleton.mpr rfl)⟩
  rintro ⟨rfl, rfl⟩
  rfl

theorem mem_branch : p ∈ branch E ↔ p = centre E ∨ ∃ x ∈ E, p = tip E x :=
  ZFSet.mem_insert_iff.trans (or_congr Iff.rfl mem_imageOf)

theorem mem_total : p ∈ total A ↔ ∃ E ∈ A, p ∈ branch E := by
  rw [total, ZFSet.mem_sUnion]
  exact ⟨fun ⟨_, h, hp⟩ ↦ by obtain ⟨E, he, rfl⟩ := mem_imageOf.mp h; exact ⟨E, he, hp⟩,
    fun ⟨E, he, hp⟩ ↦ ⟨_, mem_imageOf.mpr ⟨E, he, rfl⟩, hp⟩⟩

theorem mem_carrier : p ∈ carrier A ↔ p = ∅ ∨ p ∈ total A := ZFSet.mem_insert_iff

@[simp] theorem centre_mem (E : ZFSet.{u}) : centre E ∈ branch E := mem_branch.mpr (.inl rfl)

theorem tip_mem (hx : x ∈ E) : tip E x ∈ branch E :=
  mem_branch.mpr (.inr ⟨x, hx, rfl⟩)

theorem left_of_mem (h : p ∈ branch E) : pairLeft p = E := by
  rcases mem_branch.mp h with rfl | ⟨x, _, rfl⟩
  · exact pairLeft_pair _ _
  · exact pairLeft_pair _ _

theorem same_branch (h : p ∈ branch E) (k : p ∈ branch D) : E = D :=
  (left_of_mem h).symm.trans (left_of_mem k)

theorem ne_empty_of_mem (h : p ∈ branch E) : p ≠ ∅ := by
  rcases mem_branch.mp h with rfl | ⟨x, _, rfl⟩
  · exact centre_ne_empty _
  · exact tip_ne_empty _ _

@[simp] theorem empty_notMem_total (A : ZFSet.{u}) : ∅ ∉ total A := by
  intro h
  obtain ⟨E, _, he⟩ := mem_total.mp h
  exact ne_empty_of_mem he rfl

theorem branch_sub (he : E ∈ A) : branch E ⊆ total A :=
  fun _ h ↦ mem_total.mpr ⟨E, he, h⟩

theorem total_sub (A : ZFSet.{u}) : total A ⊆ carrier A :=
  fun _ h ↦ mem_carrier.mpr (.inr h)

theorem centre_mem_of (he : E ∈ M) : centre E ∈ M := pair_mem he (empty_mem M)
theorem tip_mem_of (he : E ∈ M) (hx : x ∈ E) : tip E x ∈ M :=
  pair_mem he (singleton_mem (trans he hx))

theorem branch_mem (he : E ∈ M) : branch E ∈ M := by
  unfold branch centre tip
  zfmem

theorem total_mem (ha : A ∈ M) : total A ∈ M := by
  unfold total branch centre tip
  zfmem

theorem carrier_mem (ha : A ∈ M) : carrier A ∈ M := insert_mem (empty_mem M) (total_mem ha)

end TopologyByExample.Forcing.Internal.Fan
