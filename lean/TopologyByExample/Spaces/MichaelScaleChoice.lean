/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScalePatterns
public import TopologyByExample.Spaces.MichaelScaleThresholds

/-!
# A dense and a thin version of the Michael scale

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics ScaleSets

namespace Scale

variable (s : Scale) (P : BoundingIndex → Pattern)

/-- A change of prefixes preserving strict eventual increase and unboundedness. -/
def change : Scale where
  seq a := (P a).stamp (s.seq a)
  mono a := (P a).strict (s.mono a)
  grows a b h := (P a).grows (P b) (s.grows a b h)
  escapes := by
    rintro ⟨f, hf⟩
    refine s.escapes ⟨f, ?_⟩
    rintro _ ⟨a, rfl⟩
    exact ((P a).above _).trans (hf _ (mem_range_self a))

/-- The same change also preserves domination. -/
theorem dominates_change (h : IsDominating (range s.seq)) :
    IsDominating (range (s.change P).seq) := by
  intro g
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := h g
  exact ⟨_, mem_range_self a, ha.trans ((P a).above _)⟩

/-- Realizing every finite pattern makes the range codes dense in Cantor space. -/
theorem dense_codes (h : Function.Surjective P) : Dense (s.change P).family.codes := by
  refine dense_iff_inter_open.mpr fun U hu hU ↦ ?_
  obtain ⟨x, hx⟩ := hU
  obtain ⟨m, hm⟩ := exists_uniform_cylinder (isCompact_singleton (x := x)) hu
    (singleton_subset_iff.mpr hx)
  let t := (Finset.range m).filter fun i ↦ x i = true
  obtain ⟨a, ha⟩ := h (t, m)
  refine ⟨rangeCode ((s.change P).seq a), hm x rfl ?_, _, mem_range_self a, rfl⟩
  intro i hi
  have he : rangeCode ((s.change P).seq a) i = true ↔ x i = true := by
    change rangeCode ((P a).stamp (s.seq a)) i = true ↔ _
    rw [ha, Pattern.realizes _ _ (show i < m from hi)]
    simp [t, hi]
  exact Bool.eq_iff_iff.mpr he

end Scale

/-- The countable family of patterns fits into the set of scale indices. -/
theorem exists_table : ∃ P : BoundingIndex → Pattern, Function.Surjective P := by
  have hi : #Pattern ≤ #BoundingIndex := by
    rw [cardinal_boundingIndex]
    exact (mk_le_aleph0_iff.mpr inferInstance).trans
      (aleph0_lt_aleph_one.le.trans aleph_one_le_boundingNumber)
  obtain ⟨e⟩ := hi
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- A scale meeting every open cylinder. -/
def full : Scale := standard.change exists_table.choose

/-- A scale all of whose enumerations omit zero. -/
def thinScale : Scale := standard.change fun _ ↦ (∅, 1)

theorem full_dense : Dense full.family.codes :=
  standard.dense_codes _ exists_table.choose_spec

theorem thin_omits {x : ℕ → Bool} (hx : x ∈ thinScale.family.codes) : x 0 ≠ true := by
  rintro h
  obtain ⟨_, ⟨a, rfl⟩, rfl⟩ := hx
  exact Finset.notMem_empty 0 ((Pattern.realizes (∅, 1) (standard.seq a)
    (k := 0) (by decide)).mp h)

end TopologyByExample.MichaelScale
