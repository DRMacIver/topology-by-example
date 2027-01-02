/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Images
public import TopologyByExample.Theorems.AlphaBranch.Inheritance
public import TopologyByExample.Axioms.CichonDiagram
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Axioms.CichonDiagram
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.MeasureTheory.Measure.Typeclasses.SFinite
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Quasinormality on sets with small traces on null sets

Every measurable map to Baire space admits an almost everywhere
eventual bound. A Sierpiński set meets the exceptional set in only
countably many points. A second bound for these points makes the
whole image bounded, even for maps defined only on the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter MeasureTheory Topology
open scoped ENNReal

namespace TopologyByExample.SelectionPrinciples

open Alpha.Branch CardinalCharacteristics SetTheory

/-- Borel–Cantelli supplies an almost everywhere eventual bound on
the image, without a topology on the domain. -/
theorem ae_bounded {X : Type*} [MeasurableSpace X] (μ : Measure X) [MeasureTheory.SFinite μ]
    {f : X → ℕ → ℕ} (hf : Measurable f) :
    ∃ b : ℕ → ℕ, ∀ᵐ x ∂μ, f x ≤ᶠ[atTop] b := by
  obtain ⟨ν, hν, hμ, -⟩ := exists_isFiniteMeasure_absolutelyContinuous μ
  obtain ⟨δ, hδ, hd⟩ := ENNReal.exists_pos_sum_of_countable ENNReal.top_ne_zero ℕ
  let A (n k : ℕ) := {x | k < f x n}
  have hb (n) : ∃ k, ν (A n k) ≤ δ n := by
    have ha (k) : MeasurableSet (A n k) := (measurable_pi_iff.mp hf n) measurableSet_Ioi
    have hm : Antitone (A n) := fun _ _ h _ hk ↦ h.trans_lt hk
    have he : (⋂ k, A n k) = ∅ :=
      eq_empty_of_forall_notMem fun x hx ↦ lt_irrefl (f x n) (mem_iInter.mp hx (f x n))
    have ht : Tendsto (fun k ↦ ν (A n k)) atTop (𝓝 0) := by
      simpa only [he, measure_empty, comp_def] using tendsto_measure_iInter_atTop
        (fun k ↦ (ha k).nullMeasurableSet) hm ⟨0, measure_ne_top ν _⟩
    exact (ht.eventually_le_const (ENNReal.coe_pos.mpr (hδ n))).exists
  choose b hb' using hb
  have hle : (∑' n, ν (A n (b n))) ≤ ∑' n, (δ n : ℝ≥0∞) := tsum_le_tsum hb'
  have hs := (hle.trans_lt hd).ne
  refine ⟨b, hμ.ae_le ?_⟩
  exact (ae_eventually_notMem hs).mono fun _ h ↦ h.mono fun _ hn ↦ le_of_not_gt hn

/-- Small traces on null sets suffice even when the set itself is not
measurable. Countability can be replaced by size below 𝔟. -/
theorem qn_of_small_null_traces {X : Type} [TopologicalSpace X]
    [MeasurableSpace X] [BorelSpace X] {S : Set X} [PerfectlyNormalSpace S]
    (μ : Measure X) [MeasureTheory.SFinite μ]
    (h : ∀ N : Set X, μ N = 0 → Cardinal.mk (S ∩ N : Set X) < boundingNumber) : QN S := by
  apply qn_iff_borel_bounded.mpr
  intro f hf
  obtain ⟨g, hg, he⟩ := extend_borel IsInducing.subtypeVal hf
  rw [← BorelSpace.measurable_eq (α := X), ← BorelSpace.measurable_eq (α := ℕ → ℕ)] at hg
  obtain ⟨b, hb⟩ := ae_bounded μ hg
  let N := {x | ¬g x ≤ᶠ[atTop] b}
  have hn : μ N = 0 := hb
  obtain ⟨c, hc⟩ := isEventuallyBounded_of_cardinal_lt (F := g '' (S ∩ N))
    (Cardinal.mk_image_le.trans_lt (h _ hn))
  refine ⟨fun i ↦ max (b i) (c i), ?_⟩
  rintro _ ⟨x, rfl⟩
  rw [← he]
  by_cases hx : x.val ∈ N
  · exact (hc _ (mem_image_of_mem g ⟨x.property, hx⟩)).mono fun _ hi ↦ hi.trans (le_max_right _ _)
  exact (not_not.mp hx).mono fun _ hi ↦ hi.trans (le_max_left _ _)

/-- Every Sierpiński set of reals is QN. -/
theorem qn_of_sierpinski {S : Set ℝ} (h : IsSierpinskiSet S) : QN S :=
  qn_of_small_null_traces volume fun N hn ↦
    (h.2 N hn).le_aleph0.trans_lt aleph0_lt_boundingNumber

end TopologyByExample.SelectionPrinciples
