/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Separation
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.SparseTwin047

/-!
# Directed sets in the row construction

A directed set meeting the base has a cofinal trace there. Otherwise it
lies in one of the two attachments or in a single row. In the last case it
has a greatest point. Thus monotone convergence has the same conjunction
rule as for disjoint unions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

section Traces

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

private theorem of_upper {D : Set X} {x : X} (hx : x ∈ closure D)
    (hu : ∀ d ∈ D, SpecLE d x) : IsSpecLUB D x :=
  ⟨hu, fun u h ↦ closure_minimal (show D ⊆ closure {u} from fun d hd ↦ h d hd)
    isClosed_closure hx⟩

private theorem of_lift (he : IsEmbedding f)
    (hl : ∀ D : Set Y, ∀ x ∈ closure (f '' D), ∃ y ∈ closure D, SpecLE x (f y))
    (h : DSpace X) : DSpace Y where
  t0 := by
    have := h.t0
    exact he.t0Space
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨x, hu, hc⟩ := h.exists_lub_and_mem_closure _ (hn.image _)
      (directed_image_spec he.continuous hd)
    obtain ⟨y, hy, hxy⟩ := hl D x hc
    refine ⟨y, of_upper hy fun d hm ↦ ?_, hy⟩
    exact specLE_iff_specializes.mpr (he.isInducing.specializes_iff.mp
      (specLE_iff_specializes.mp ((hu.1 _ (mem_image_of_mem f hm)).trans hxy)))

private theorem of_closed (he : IsClosedEmbedding f) (h : DSpace X) : DSpace Y := by
  refine of_lift he.isEmbedding ?_ h
  intro D x hx
  rw [he.closure_image_eq] at hx
  obtain ⟨y, hy, rfl⟩ := hx
  exact ⟨y, hy, specLE_refl _⟩

private theorem of_cofinal (he : IsEmbedding f) (h : DSpace Y)
    {D : Set X} (hd : DirectedOn SpecLE D) {a : X} (ha : a ∈ D)
    (hi : ∀ x ∈ D, x ⤳ a → x ∈ range f) :
    ∃ x, IsSpecLUB D x ∧ x ∈ closure D := by
  have hf : ∀ x ∈ D, ∃ y ∈ f ⁻¹' D, SpecLE x (f y) := by
    intro x hx
    obtain ⟨z, hz, hxz, haz⟩ := hd x hx a ha
    obtain ⟨y, rfl⟩ := hi z hz (specLE_iff_specializes.mp haz)
    exact ⟨y, hz, hxz⟩
  have hp : DirectedOn SpecLE (f ⁻¹' D) := by
    intro x hx y hy
    obtain ⟨z, hz, hxz, hyz⟩ := hd _ hx _ hy
    obtain ⟨w, hw, hzw⟩ := hf _ hz
    refine ⟨w, hw, ?_, ?_⟩
    · exact specLE_iff_specializes.mpr (he.isInducing.specializes_iff.mp
        (specLE_iff_specializes.mp (hxz.trans hzw)))
    · exact specLE_iff_specializes.mpr (he.isInducing.specializes_iff.mp
        (specLE_iff_specializes.mp (hyz.trans hzw)))
  obtain ⟨y, hy, _⟩ := hf a ha
  obtain ⟨z, hz, hc⟩ := h.exists_lub_and_mem_closure _ ⟨y, hy⟩ hp
  have hcl : f z ∈ closure D := closure_mono (image_preimage_subset f D)
    (image_closure_subset_closure_image he.continuous (mem_image_of_mem f hc))
  refine ⟨_, of_upper hcl ?_, hcl⟩
  intro d hm
  obtain ⟨w, hw, hdw⟩ := hf d hm
  exact hdw.trans ((hz.1 w hw).map he.continuous)

end Traces

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

private theorem of_row {D : Set (Space A S T)} (hd : DirectedOn SpecLE D)
    (hn : ¬∃ b, base b ∈ D) {r : A.Index} {i : Option ℕ} (hi : row r i ∈ D) :
    ∃ x, IsSpecLUB D x ∧ x ∈ closure D := by
  classical
  have hm : ∃ j, row r j ∈ D ∧ ∀ k, row r k ∈ D → Below (A.code r) k j → k = j := by
    by_cases h : ∃ n, row r (some n) ∈ D
    · refine ⟨some (Nat.find h), Nat.find_spec h, ?_⟩
      rintro (_ | k) hk hle
      · exact hle.elim
      · exact congrArg some (le_antisymm hle (Nat.find_min' h hk))
    · refine ⟨i, hi, ?_⟩
      rintro (_ | k) hk _
      · cases i with
        | none => rfl
        | some l => exact (h ⟨l, hi⟩).elim
      · exact (h ⟨k, hk⟩).elim
  obtain ⟨j, hj, hjm⟩ := hm
  refine ⟨_, of_upper (subset_closure hj) ?_, subset_closure hj⟩
  intro x hx
  obtain ⟨z, hz, hxz, hjz⟩ := hd x hx _ hj
  have hs := specLE_iff_specializes.mp hjz
  cases z with
  | base b => exact (hn ⟨b, hz⟩).elim
  | left => obtain ⟨_, he, _⟩ := above_left hs; cases he
  | right => obtain ⟨_, he, _⟩ := above_right hs; cases he
  | row s k =>
    obtain ⟨_, he, _⟩ := above_row hs
    obtain ⟨rfl, rfl⟩ := row.inj he
    exact hjm k hz (row_specializes.mp hs) ▸ hxz

/-- The row construction is a d-space exactly when all three pieces are. -/
theorem dSpace_iff : DSpace (Space A S T) ↔ DSpace A.B ∧ DSpace S ∧ DSpace T := by
  constructor
  · intro h
    refine ⟨of_lift embedding_base ?_ h, of_closed closed_left h, of_closed closed_right h⟩
    intro D x hx
    refine ⟨foot x, ?_, specLE_iff_specializes.mpr (foot_specializes x)⟩
    exact closure_mono (by rintro _ ⟨_, ⟨d, hd, rfl⟩, rfl⟩; exact hd)
      (image_closure_subset_closure_image continuous_foot (mem_image_of_mem foot hx))
  rintro ⟨hb, hs, ht⟩
  have := hb.t0
  have := hs.t0
  have := ht.t0
  refine ⟨inferInstance, ?_⟩
  rintro D ⟨x, hx⟩ hd
  by_cases hn : ∃ b, base b ∈ D
  · obtain ⟨b, hm⟩ := hn
    refine of_cofinal embedding_base hb hd hm ?_
    rintro (y | ⟨r, i⟩ | s | t) _ hy
    · exact mem_range_self y
    · obtain ⟨_, he, _⟩ := above_row hy; cases he
    · obtain ⟨_, he, _⟩ := above_left hy; cases he
    · obtain ⟨_, he, _⟩ := above_right hy; cases he
  cases x with
  | base b => exact (hn ⟨b, hx⟩).elim
  | row _ _ => exact of_row hd hn hx
  | left s =>
    refine of_cofinal closed_left.isEmbedding hs hd hx ?_
    rintro (b | ⟨r, i⟩ | y | t) hy h
    · exact (hn ⟨b, hy⟩).elim
    · obtain ⟨_, he, _⟩ := above_row h; cases he
    · exact mem_range_self y
    · obtain ⟨_, he, _⟩ := above_right h; cases he
  | right t =>
    refine of_cofinal closed_right.isEmbedding ht hd hx ?_
    rintro (b | ⟨r, i⟩ | s | y) hy h
    · exact (hn ⟨b, hy⟩).elim
    · obtain ⟨_, he, _⟩ := above_row h; cases he
    · obtain ⟨_, he, _⟩ := above_left h; cases he
    · exact mem_range_self y

end TopologyByExample.CoreCube.Space
