/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionClosureLimits
public import TopologyByExample.Spaces.OrdinalFunctionLargeClosure
public import TopologyByExample.Spaces.OrdinalFunctionSmallIndices

/-!
# Failures of normality and realcompactness

For any uncountable domain the first uncountable sequence of
indicators gives an uncountable closed discrete family with the
large closure property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

variable {α : Ordinal.{0}} {G : Type} [TopologicalSpace G] [Zero G] [T1Space G] {y : G}

/-- The family selected by the first uncountable ordinal. -/
def test (α : Ordinal.{0}) (hy : y ≠ 0) : ClosureFamily (first α) (Space α G) where
  p i := initial y i.val
  inj := (initial_injective hy).comp Subtype.val_injective
  closed S := by
    simpa only [image_image] using initial_closed hy (Subtype.val '' S)
  large := by
    obtain ⟨v, hv⟩ := first_constant α y
    exact large_closure _ v hv

/-- The closed discrete family of all initial-segment indicators. -/
theorem initial_discrete (hy : y ≠ 0) :
    IsClosed (range (initial (α := α) y)) ∧ IsDiscrete (range (initial (α := α) y)) := by
  refine ⟨by simpa only [image_univ] using initial_closed hy (univ : Set (Index α)), ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
    ⟨_, initial_closed hy (initial y ⁻¹' S), ?_⟩
  rw [image_preimage_eq_of_subset hs, inter_eq_left.mpr hs]

variable (G : Type) [TopologicalSpace G] [Zero G] [T1Space G] [Nontrivial G]

theorem closed_discrete (α : Ordinal.{0}) :
    ∃ S : Set (Space α G), IsClosed S ∧ IsDiscrete S ∧ #S = aleph α := by
  obtain ⟨y, hy⟩ := exists_ne (0 : G)
  exact ⟨_, (initial_discrete hy).1, (initial_discrete hy).2,
    (mk_range_eq _ (initial_injective hy)).trans index_size⟩

theorem not_extent (h : 0 < α) :
    ¬∀ S : Set (Space α G), ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  obtain ⟨S, hc, hd, hs⟩ := closed_discrete G α
  intro he
  have hu : ¬ S.Countable := fun hh ↦ (aleph_lt_aleph.mpr h).not_ge
    (hs.symm.trans_le (hh.le_aleph0.trans_eq aleph_zero.symm))
  obtain ⟨x, hx⟩ := he S hu
  exact hx.ne (isClosed_and_discrete_iff.mp ⟨hc, hd⟩ x).eq_bot

theorem not_normal (h : 0 < α) : ¬ NormalSpace (Space α G) := by
  obtain ⟨y, hy⟩ := exists_ne (0 : G)
  have := first_uncountable h
  exact (test α hy).not_normal

theorem not_countablyParacompact (h : 0 < α) : ¬ CountablyParacompactSpace (Space α G) := by
  obtain ⟨y, hy⟩ := exists_ne (0 : G)
  have := first_uncountable h
  exact (test α hy).not_countablyParacompact

theorem not_realcompact (h : 0 < α) : ¬ RealcompactSpace (Space α G) := by
  obtain ⟨y, hy⟩ := exists_ne (0 : G)
  have := first_uncountable h
  exact (test α hy).not_realcompact

end TopologyByExample.OrdinalFunction
