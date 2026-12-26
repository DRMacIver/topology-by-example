/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingSupports
public import TopologyByExample.Theorems.DiscretePartitionRetract
import all TopologyByExample.Spaces.OscillatingSupports
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.DiscreteKernels

/-!
# Continuous binary choices in the space of oscillating supports

The diagonal construction for a closed discrete set can prescribe
arbitrary bits on the representatives of its points. It can do so
continuously in the prescribed bits. In particular the space contains
a retract homeomorphic to Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingSupports

variable {D : Set Space}

open Classical in
private def writeBits (g : Space → D) (α : Ω) (v : D → Bool) (d : Label) : Bool :=
  if h : Valid d then
    let x := g (pt d h)
    if (rep x.val).1 = d.1 then v x else base α d
  else false

private theorem bits_admitted (g : Space → D)
    (hg : ∀ x, ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, g y = g x) (α : Ω) (v : D → Bool) :
    ∃ a, a.1 = α ∧ Valid a ∧ EqOn (raw a) (writeBits g α v) (earlier α) := by
  apply admit_row α α le_rfl
  · intro d hd
    obtain ⟨W, hw, hx, h⟩ := hg (pt d hd.2)
    obtain ⟨n, hn, hs⟩ := agree_near_code α d hd.2 W hw hx
    refine ⟨n, hn, fun e he hr he' ↦ ?_⟩
    obtain ⟨hmem, heq⟩ := hs e he.2 hr he'
    simp only [writeBits, dite_eq_left he.2, dite_eq_left hd.2, h _ hmem, heq, hr]
  intro b hb
  obtain ⟨W, hw, hx, h⟩ := hg (pt b hb.2)
  obtain ⟨K, hk, hv, he⟩ := basic_at hw b hb.2 hx
  refine ⟨K ∩ earlier α, hk.inter_of_left _, inter_subset_right,
    {(rep (g (pt b hb.2)).val).1}, finite_singleton _, fun d hd hdt heq ↦ ?_⟩
  have he' : EqOn (raw d) (raw b) K := by
    intro u hu
    by_cases hlt : u.1 < α
    · exact heq ⟨hu, hlt, hv u hu⟩
    rw [above (hd.1.le.trans (not_lt.mp hlt)), above (hb.1.le.trans (not_lt.mp hlt))]
  have hn : (rep (g (pt b hb.2)).val).1 ≠ d.1 := fun e ↦ hdt (mem_singleton_iff.mpr e.symm)
  simp only [writeBits, dite_eq_left hd.2, h _ (he _ hd.2 he'), ite_eq_right hn]

/-- Every binary assignment on a nonempty closed discrete set can be read on chosen
representatives, with the row depending continuously on the assignment. -/
theorem cube_section [Nonempty D] (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ (i : (D → Bool) → Space) (r : Space → D → Bool),
      Continuous i ∧ Continuous r ∧ LeftInverse r i := by
  classical
  have : HereditarilyLindelofSpace Space := hereditarilyLindelof
  have : ZeroDimensionalSpace Space := zeroDimensional
  have : UltraparacompactSpace Space := ultra_of_zero_lindelof
  obtain ⟨g, hg, hp⟩ := UltraparacompactSpace.discrete_retract hc hd
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    ((hc.isLindelof.countable_of_isDiscrete hd).image fun x ↦ (rep x).1)
  obtain ⟨α, hα⟩ := exists_gt β
  choose a ha hv he using bits_admitted g hp α
  let i (v : D → Bool) := pt (a v) (hv v)
  let r (y : Space) (x : D) := y.val (rep x.val)
  refine ⟨i, r, ?_, continuous_pi fun x ↦ (continuous_apply _).comp continuous_subtypeVal, ?_⟩
  · apply Continuous.subtype_mk
    apply continuous_pi
    intro d
    change Continuous fun v ↦ row (a v) d
    by_cases hdv : Valid d
    · by_cases hlt : d.1 < α
      · have hrow (v : D → Bool) : row (a v) d = writeBits g α v d := by
          simpa only [row, hdv, ↓reduceIte] using he v (show d ∈ earlier α from ⟨hlt, hdv⟩)
        simp only [hrow, writeBits, dite_eq_left hdv]
        by_cases h : (rep (g (pt d hdv)).val).1 = d.1
        · simp only [h, ↓reduceIte]
          exact continuous_apply _
        simp only [h, ↓reduceIte]
        exact continuous_const
      have hz (v : D → Bool) : row (a v) d = false := by
        simp only [row, hdv, ↓reduceIte, above ((ha v).le.trans (not_lt.mp hlt))]
      simp only [hz]
      exact continuous_const
    simp only [row, hdv, ↓reduceIte]
    exact continuous_const
  intro v
  funext x
  have hr : rep x.val ∈ earlier α :=
    ⟨(hβ (mem_image_of_mem _ x.property)).trans_lt hα, rep_valid x.val⟩
  change row (a v) (rep x.val) = v x
  simp only [row, rep_valid, ↓reduceIte, he v hr, writeBits, rep_eq, hg x, dite_true]

/-- Oscillating supports contain a retract homeomorphic to Cantor space. -/
theorem cantor_retract :
    ∃ (i : (ℕ → Bool) → Space) (r : Space → ℕ → Bool),
      Continuous i ∧ Continuous r ∧ LeftInverse r i := by
  have : HereditarilyLindelofSpace Space := hereditarilyLindelof
  have hn : ¬CompactSpace Space := fun _ ↦ not_vanDouwenDSpace VanDouwenDSpace.of_compact_t0
  obtain ⟨D, hi, hc, hd⟩ := exists_infinite_closed_discrete_of_not_compact Space hn
  have := hi.to_subtype
  have := (hc.isLindelof.countable_of_isDiscrete hd).to_subtype
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := D) (β := ℕ)
  obtain ⟨i, r, hci, hcr, h⟩ := cube_section hc hd
  refine ⟨fun v ↦ i (v ∘ e), fun x ↦ r x ∘ e.symm,
    hci.comp (continuous_pi fun d ↦ continuous_apply (e d)),
    continuous_pi fun n ↦ (continuous_apply (e.symm n)).comp hcr, fun v ↦ ?_⟩
  funext n
  simp only [comp_apply, h (v ∘ e), Equiv.apply_symm_apply]

end TopologyByExample.OscillatingSupports
