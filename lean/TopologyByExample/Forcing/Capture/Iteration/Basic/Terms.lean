/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Interval
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Size

/-!
# Entries and guides in the coherent iteration

An entry consists of a guide index and an ordinal less than `ω₁`
indexing a choice of condition at that guide. The first coordinates of the entries form the guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E F p q e x y i j n k ξ η : ZFSet.{u}}

/-- Extensionality in the transitive model. -/
theorem internal_ext (hx : x ∈ V) (hy : y ∈ V) :
    x = y ↔ ∀ z ∈ V, z ∈ x ↔ z ∈ y := by
  refine ⟨fun h ↦ by rw [h]; exact fun _ _ ↦ Iff.rfl, fun h ↦ ?_⟩
  exact ZFSet.ext fun z ↦ ⟨fun Hz ↦ (h z (trans hx Hz)).mp Hz,
    fun Hz ↦ (h z (trans hy Hz)).mpr Hz⟩

/-- The graph of application, with output variable first. -/
theorem apply_def : Definable3 V (fun y f i ↦ y = apply f i) := by
  have h : Definable3 V (fun y f i ↦ ∀ z ∈ V, z ∈ y ↔ ∃ b ∈ V,
      ZFSet.pair i b ∈ f ∧ z ∈ b) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change (∀ z ∈ V, z ∈ ρ 0 ↔ ∃ b ∈ V, ZFSet.pair (ρ 2) b ∈ ρ 1 ∧ z ∈ b) ↔
    ρ 0 = apply (ρ 1) (ρ 2)
  rw [internal_ext (hρ 0) (apply_mem (hρ 1) (hρ 2))]
  refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl ?_
  rw [apply, ZFSet.mem_sUnion]
  exact ⟨fun ⟨b, _, hb, hz⟩ ↦ ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hb⟩, hb⟩, hz⟩,
    fun ⟨b, hb, hz⟩ ↦ ⟨b, trans (ran_mem (hρ 1)) (ZFSet.mem_sep.mp hb).1,
      (ZFSet.mem_sep.mp hb).2, hz⟩⟩

/-- Application is internal, in the format used for definable terms. -/
theorem apply_internal : ∀ f ∈ V, ∀ i ∈ V, apply f i ∈ V := fun _ hf _ hi ↦ apply_mem hf hi

open CapturePatterns
variable {wide : Bool} {A : ZFSet.{u}}

/-- The set of possible entries at one coordinate. -/
def entries (V : Set ZFSet.{u}) [TransitiveModel V] (wide : Bool := false) :=
  ZFSet.prod (letters V wide) (aleph1In V)

/-- Entries form a set in the ground model. -/
theorem entries_mem (wide : Bool := false) : entries V wide ∈ V :=
  prod_mem letters_mem aleph1In_mem

/-- The components of a valid entry are a guide index and a countable ordinal. -/
theorem mem_entries : ZFSet.pair n ξ ∈ entries V wide ↔ n ∈ letters V wide ∧ ξ ∈ aleph1In V :=
  ZFSet.pair_mem_prod

/-- There are at most `ℵ₁` entries. -/
theorem size_entries (wide : Bool := false) : HasInjectionIn V (entries V wide) (aleph1In V) :=
  CapturePatterns.size_product 1 letters_mem aleph1In_mem
    (hasInjectionIn_of_subset letters_mem letters_subset)
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h)

/-- The guide of a condition forgets the tags of its entries. -/
def guide (p : ZFSet.{u}) (A : ZFSet.{u} := ZFSet.omega) :=
  ZFSet.pairSep (fun i n ↦ ∃ ξ, ZFSet.pair i (ZFSet.pair n ξ) ∈ p) (dom p) A

/-- Membership in the guide. -/
theorem pair_mem_guide : ZFSet.pair i n ∈ guide p A ↔
    n ∈ A ∧ ∃ ξ, ZFSet.pair i (ZFSet.pair n ξ) ∈ p := by
  rw [guide, Filling.pair_mem_pairSep]
  exact ⟨And.right, fun h ↦ ⟨mem_dom.mpr ⟨_, h.2.choose_spec⟩, h⟩⟩

private theorem tag_internal (hp : p ∈ V) (h : ZFSet.pair i (ZFSet.pair n ξ) ∈ p) : ξ ∈ V :=
  trans (ran_mem (ran_mem hp)) (mem_ran.mpr ⟨n, mem_ran.mpr ⟨i, h⟩⟩)

/-- The guide is internal. -/
theorem guideOn_mem (hA : A ∈ V) (hp : p ∈ V) : guide p A ∈ V := by
  have h : Definable2 V (fun i n ↦ ∃ ξ ∈ V, ZFSet.pair i (ZFSet.pair n ξ) ∈ p) := by zfdef
  refine pairSep_mem (h.of_iff fun _ _ ↦ ?_) (dom_mem hp) hA
  exact ⟨fun ⟨ξ, _, h⟩ ↦ ⟨ξ, h⟩, fun ⟨ξ, h⟩ ↦ ⟨ξ, tag_internal hp h, h⟩⟩

/-- Definability of the guide as a term. -/
theorem guideOn_def (hA : A ∈ V) : Definable2 V (fun g p ↦ g = guide p A) := by
  have h : Definable2 V (fun g p ↦ ∀ z ∈ V, z ∈ g ↔ ∃ i ∈ dom p, ∃ n ∈ A,
      z = ZFSet.pair i n ∧ ∃ ξ ∈ V, ZFSet.pair i (ZFSet.pair n ξ) ∈ p) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = guide (ρ 1) A
  rw [internal_ext (hρ 0) (guideOn_mem hA (hρ 1))]
  refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl ?_
  rw [guide, ZFSet.mem_pairSep]
  exact ⟨fun ⟨i, hi, n, hn, he, ξ, _, h⟩ ↦ ⟨i, hi, n, hn, he, ξ, h⟩,
    fun ⟨i, hi, n, hn, he, ξ, h⟩ ↦ ⟨i, hi, n, hn, he, ξ, tag_internal (hρ 1) h, h⟩⟩

/-- The guide operation is internal, in the format used for definable terms. -/
theorem guideOn_internal (hA : A ∈ V) : ∀ p ∈ V, guide p A ∈ V :=
  fun _ hp ↦ guideOn_mem hA hp

/-- Internality for natural-number guides. -/
theorem guide_mem (hp : p ∈ V) : guide p ∈ V := guideOn_mem omega_mem hp

/-- Definability for natural-number guides. -/
theorem guide_def : Definable2 V (fun g p ↦ g = guide p) := guideOn_def omega_mem

/-- Internality for natural-number guides as a definable operation. -/
theorem guide_internal : ∀ p ∈ V, guide p ∈ V := guideOn_internal omega_mem

/-- The guide of an empty condition is empty. -/
theorem guide_empty : guide (∅ : ZFSet.{u}) A = ∅ := by
  ext z
  refine ⟨fun h ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨_, _, _, _, _, _, h⟩ := ZFSet.mem_pairSep.mp h
  exact (ZFSet.notMem_empty _ h).elim

/-- Restricting a condition restricts its guide. -/
theorem guide_restrict : guide (restrict p E) A = restrict (guide p A) E := by
  ext z
  constructor
  · intro h
    obtain ⟨i, _, n, hn, rfl, ξ, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨h, hi⟩ := pair_mem_restrict.mp h
    exact pair_mem_restrict.mpr ⟨pair_mem_guide.mpr ⟨hn, ξ, h⟩, hi⟩
  · intro h
    obtain ⟨h, i, hi, n, rfl⟩ := mem_restrict.mp h
    obtain ⟨hn, ξ, h⟩ := pair_mem_guide.mp h
    exact pair_mem_guide.mpr ⟨hn, ξ, pair_mem_restrict.mpr ⟨h, hi⟩⟩

/-- Taking guides preserves inclusion of graphs. -/
theorem guide_mono (h : p ⊆ q) : guide p A ⊆ guide q A := by
  intro z hz
  obtain ⟨i, _, n, hn, rfl, ξ, hi⟩ := ZFSet.mem_pairSep.mp hz
  exact pair_mem_guide.mpr ⟨hn, ξ, h hi⟩

/-- Taking guides commutes with union. -/
theorem guide_union : guide (p ∪ q) A = guide p A ∪ guide q A := by
  ext z
  rw [ZFSet.mem_union]
  constructor
  · intro h
    obtain ⟨i, _, n, hn, rfl, ξ, h⟩ := ZFSet.mem_pairSep.mp h
    exact (ZFSet.mem_union.mp h).imp (fun h ↦ pair_mem_guide.mpr ⟨hn, ξ, h⟩)
      fun h ↦ pair_mem_guide.mpr ⟨hn, ξ, h⟩
  · exact fun h ↦ h.elim (fun h ↦ guide_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) h)
      fun h ↦ guide_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) h

end TopologyByExample.Forcing.CaptureIteration
