/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Relabel

/-!
# Sets under change of coordinates

The maps on subsets and families are induced by the original labels.
Quantifier lemmas turn tests on a copy into tests on its source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Relabel

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X Y A B x y : ZFSet.{u}} (e : Relabel M X)

/-- Restrict to an element of the internal powerset. -/
def part (ha : A ∈ powersetIn M X) : Relabel M A :=
  e.restrict ((mem_powersetIn e.mem).mp ha).1 ((mem_powersetIn e.mem).mp ha).2

include e in
theorem sub (ha : A ∈ powersetIn M X) : A ⊆ X := ((mem_powersetIn e.mem).mp ha).2

include e in
theorem whole : X ∈ powersetIn M X :=
  (mem_powersetIn e.mem).mpr ⟨e.mem, fun _ h ↦ h⟩

theorem label_part (hx : x ∈ X) (ha : A ∈ powersetIn M X) :
    e.label x ∈ e.image A ↔ x ∈ A := e.label_mem hx (e.sub ha)

theorem image_subset (ha : A ∈ powersetIn M X) (hb : B ∈ powersetIn M X) :
    e.image A ⊆ e.image B ↔ A ⊆ B := e.subset_iff (e.sub ha) (e.sub hb)

theorem member (ha : A ∈ powersetIn M X) : e.image A ∈ powersetIn M (e.image X) :=
  (mem_powersetIn (e.image_mem e.mem)).mpr ⟨e.image_mem (e.part ha).mem, e.mono (e.sub ha)⟩

theorem forall_power {P : ZFSet.{u} → Prop} :
    (∀ B ∈ powersetIn M (e.image X), P B) ↔ ∀ A ∈ powersetIn M X, P (e.image A) :=
  e.powerset.symm ▸ e.power.forall_image

theorem exists_power {P : ZFSet.{u} → Prop} :
    (∃ B ∈ powersetIn M (e.image X), P B) ↔ ∃ A ∈ powersetIn M X, P (e.image A) :=
  e.powerset.symm ▸ e.power.exists_image

theorem forall_subsets (ha : A ∈ powersetIn M X) {P : ZFSet.{u} → Prop} :
    (∀ B ∈ powersetIn M (e.image A), P B) ↔ ∀ B ∈ powersetIn M A, P (e.image B) :=
  (e.part ha).forall_power

theorem exists_subsets (ha : A ∈ powersetIn M X) {P : ZFSet.{u} → Prop} :
    (∃ B ∈ powersetIn M (e.image A), P B) ↔ ∃ B ∈ powersetIn M A, P (e.image B) :=
  (e.part ha).exists_power

theorem countable_part (ha : A ∈ powersetIn M X) :
    IsCountableIn M (e.image A) ↔ IsCountableIn M A := (e.part ha).countable

theorem finite_part (ha : A ∈ powersetIn M X) :
    IsFiniteIn M (e.image A) ↔ IsFiniteIn M A := (e.part ha).finite

theorem exists_fin {P : ZFSet.{u} → Prop} :
    (∃ B ∈ finSubsetsIn M (e.image X), P B) ↔ ∃ A ∈ finSubsetsIn M X, P (e.image A) := by
  have test {C : ZFSet.{u}} (hc : C ∈ M) (Q : ZFSet.{u} → Prop) :
      (∃ A ∈ finSubsetsIn M C, Q A) ↔
        ∃ A ∈ powersetIn M C, IsFiniteIn M A ∧ Q A := by
    simp only [mem_finSubsetsIn hc, mem_powersetIn hc, and_assoc]
  rw [test (e.image_mem e.mem), test e.mem, e.exists_power]
  exact exists_congr fun A ↦ and_congr_right fun ha ↦ and_congr_left' (e.finite_part ha)

omit [TransitiveZF M] in
theorem inter (ha : A ⊆ X) (hb : B ⊆ X) :
    e.image A ∩ e.image B = e.image (A ∩ B) := by
  ext y
  rw [ZFSet.mem_inter, e.mem_image (A := A), e.mem_image (A := A ∩ B)]
  constructor
  · rintro ⟨⟨x, hx, rfl⟩, hy⟩
    exact ⟨x, ZFSet.mem_inter.mpr ⟨hx, (e.label_mem (ha hx) hb).mp hy⟩, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨h, k⟩ := ZFSet.mem_inter.mp hx
    exact ⟨⟨x, h, rfl⟩, e.maps k⟩

omit [TransitiveZF M] in
theorem sdiff (ha : A ⊆ X) (hb : B ⊆ X) :
    e.image A \ e.image B = e.image (A \ B) := by
  ext y
  rw [ZFSet.mem_sdiff, e.mem_image (A := A), e.mem_image (A := A \ B)]
  constructor
  · rintro ⟨⟨x, hx, rfl⟩, hy⟩
    exact ⟨x, ZFSet.mem_sdiff.mpr ⟨hx, fun h ↦ hy (e.maps h)⟩, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨h, k⟩ := ZFSet.mem_sdiff.mp hx
    exact ⟨⟨x, h, rfl⟩, fun h' ↦ k ((e.label_mem (ha h) hb).mp h')⟩

theorem sUnion : ZFSet.sUnion (e.power.image A) = e.image (ZFSet.sUnion A) := by
  ext y
  rw [ZFSet.mem_sUnion, e.power.exists_image, e.mem_image]
  constructor
  · rintro ⟨U, hu, hy⟩
    obtain ⟨x, hx, rfl⟩ := e.mem_image.mp hy
    exact ⟨x, ZFSet.mem_sUnion.mpr ⟨U, hu, hx⟩, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨U, hu, hx⟩ := ZFSet.mem_sUnion.mp hx
    exact ⟨U, hu, e.maps hx⟩

omit [TransitiveZF M] in
theorem disjoint (ha : A ⊆ X) (hb : B ⊆ X) :
    (∀ x ∈ e.image A, x ∉ e.image B) ↔ ∀ x ∈ A, x ∉ B := by
  rw [e.forall_image]
  exact forall₂_congr fun x hx ↦ not_congr (e.label_mem (ha hx) hb)

end TopologyByExample.Forcing.Relabel
