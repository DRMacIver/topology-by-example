/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.PatchCompact
public import TopologyByExample.Theorems.ScottGames.ScottGame.Stable

/-!
# The complete lattice has a Corson compact patch

Record the height together with the indicators of the support
multiplied by the height. The open tests and the complementary
compact bands give continuity of these coordinates in the patch.
Coherence and sobriety supply compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Columns

variable {P : System}

theorem patch_compact (P : System) : CompactSpace (Patch (X P)) := by
  have : WellFilteredSpace (X P) := wellFilteredSpace_of_soberSpace
  exact Patch.compact

theorem band_closed (hs : Stable P) {t : ℚ} (ht : 0 < (t : ℝ)) (ht' : (t : ℝ) ≤ 1)
    (F : Finset OmegaOne) :
    IsClosed ((Patch.val : Patch (X P) → X P) ⁻¹' band P t F) := by
  apply Patch.closed (compact_band hs ht ht' F)
  refine isSaturated_iff_forall_specLE.mpr fun x hx y h ↦ ?_
  have he : x ≤ y := FirstCountableScott.specLE_iff_le.mp h
  exact ⟨hx.1.trans he.1, fun a ha hm ↦ hx.2 a ha (he.2 hm)⟩

theorem continuous_height (hs : Stable P) :
    Continuous fun z : Patch (X P) ↦ z.val.ht := by
  apply continuous_iff_continuousAt.mpr
  intro z
  apply tendsto_order.mpr
  constructor
  · intro a ha
    by_cases hl : a < 0
    · exact Eventually.of_forall fun y ↦ hl.trans_le y.val.pos
    obtain ⟨t, ht, ht'⟩ := exists_rat_btwn ha
    have h := (open_high P t ((le_of_not_gt hl).trans ht.le)).preimage Patch.continuous_val
    exact (h.eventually_mem (show z ∈ _ from ht')).mono fun _ hy ↦ ht.trans hy
  intro a ha
  by_cases hl : 1 < a
  · exact Eventually.of_forall fun y ↦ y.val.bound.trans_lt hl
  obtain ⟨t, ht, ht'⟩ := exists_rat_btwn ha
  have h := (band_closed hs (z.val.pos.trans_lt ht) (ht'.le.trans (le_of_not_gt hl))
    ∅).isOpen_compl
  have he : z ∈ (Patch.val ⁻¹' band P t ∅)ᶜ := fun hb ↦ ht.not_ge hb.1
  exact (h.eventually_mem he).mono fun _ hy ↦
    lt_trans (lt_of_not_ge fun hl ↦ hy ⟨hl, by simp⟩) ht'

open Classical in
/-- The height and weighted support of a point. -/
def vector (z : Patch (X P)) : Option OmegaOne → ℝ
  | none => z.val.ht
  | some i => if i ∈ z.val.E then z.val.ht else 0

theorem vector_le (z : Patch (X P)) (i : OmegaOne) :
    0 ≤ vector z (some i) ∧ vector z (some i) ≤ z.val.ht := by
  by_cases h : i ∈ z.val.E <;> simp [vector, h, z.val.pos]

theorem continuous_vector (hs : Stable P) :
    Continuous (vector (P := P)) := by
  apply continuous_pi
  rintro (_ | i)
  · exact continuous_height hs
  apply continuous_iff_continuousAt.mpr
  intro z
  have ht := tendsto_order.mp ((continuous_height hs).tendsto z)
  apply tendsto_order.mpr
  constructor
  · intro a ha
    by_cases hl : a < 0
    · exact Eventually.of_forall fun y ↦ hl.trans_le (vector_le y i).1
    have hp : 0 < vector z (some i) := (le_of_not_gt hl).trans_lt ha
    have hi : i ∈ z.val.E := by
      by_contra hn
      simp [vector, hn] at hp
    obtain ⟨t, hg, he⟩ := exists_rat_btwn (ha.trans_le (vector_le z i).2)
    have hn : z ∈ (Patch.val ⁻¹' band P t {i})ᶜ :=
      fun h ↦ h.2 i (Finset.mem_singleton_self i) hi
    have ho := (band_closed hs ((le_of_not_gt hl).trans_lt hg)
      (he.le.trans z.val.bound) {i}).isOpen_compl
    filter_upwards [ho.eventually_mem hn, ht.1 _ he] with y hy hh
    have hyi : i ∈ y.val.E := by
      by_contra h
      exact hy ⟨hh.le, by simpa⟩
    simpa [vector, hyi] using hg.trans hh
  intro a ha
  by_cases hi : i ∈ z.val.E
  · have he : z.val.ht < a := by simpa [vector, hi] using ha
    exact (ht.2 a he).mono fun y h ↦ (vector_le y i).2.trans_lt h
  have ho := (open_miss P i).preimage Patch.continuous_val
  exact (ho.eventually_mem (show z ∈ Patch.val ⁻¹' miss P i from hi)).mono fun y hy ↦ by
    simpa [vector, show i ∉ y.val.E from hy] using ((vector_le z i).1.trans_lt ha)

theorem vector_inj : Function.Injective (vector (P := P)) := by
  classical
  rintro ⟨x⟩ ⟨y⟩ h
  have ht : x.ht = y.ht := congrFun h none
  apply congrArg Patch.mk
  refine X.ext ht ?_
  by_cases he : x.ht = 0
  · rw [x.zero he, y.zero (ht.symm.trans he)]
  ext i
  have hi := congrFun h (some i)
  simp only [vector, ← ht] at hi
  split_ifs at hi <;> simp_all

theorem patch_corson (hs : Stable P) : CorsonCompactSpace (Patch (X P)) := by
  have := patch_compact P
  have := local_compact hs
  refine ⟨inferInstance, inferInstance, Option OmegaOne, vector,
    ((continuous_vector hs).isClosedEmbedding vector_inj).isEmbedding, fun z ↦ ?_⟩
  rcases z.val.pos.eq_or_lt with he | he
  · convert countable_empty (α := Option OmegaOne) using 1
    ext i
    cases i <;> simp [vector, ← he]
  apply (((z.val.countable he).image some).insert none).mono
  rintro (_ | i) hi
  · exact mem_insert _ _
  right
  exact mem_image_of_mem _ (by_contra fun h ↦ hi (by simp [vector, h]))

end TopologyByExample.ScottGame.Columns
