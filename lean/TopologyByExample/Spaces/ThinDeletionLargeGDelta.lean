/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionPerfect
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Dense Gδ subsets of Cantor space

Baire category rules out countability. The resulting Polish
subspace therefore has cardinality continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal

theorem cantor_polish : PolishSpace Cantor := by
  let := metrizableSpaceMetric Cantor
  infer_instance

theorem dense_gdelta {W : Set Cantor} (hd : Dense W) (hg : IsGδ W) : #W = 𝔠 := by
  have := cantor_polish
  have : PolishSpace W := hg.polishSpace
  have : Uncountable W := by
    rw [uncountable_iff_not_countable]
    intro hc
    let E (x : W) := ({x.val}ᶜ : Set Cantor)
    have ho (x : W) : IsOpen (E x) := isOpen_compl_singleton
    have ht : Dense (⋂ x, E x) :=
      dense_iInter_of_isOpen ho fun x ↦ dense_compl_singleton x.val
    obtain ⟨x, hx, hn⟩ := (hd.inter_of_Gδ hg (IsGδ.iInter_of_isOpen ho) ht).nonempty
    exact (mem_iInter.mp hn ⟨x, hx⟩) rfl
  exact polish_size W

theorem cantor_test (X : Type) [TopologicalSpace X] [PolishSpace X] [Uncountable X] :
    ∃ f : Cantor → X, Continuous f ∧ Injective f ∧ IsNowhereDense (range f) := by
  obtain ⟨N, hn, he, hc⟩ := large_set X
  obtain ⟨f, hf, ht, hi⟩ := hc.exists_nat_bool_injection_of_not_countable
    (fun h ↦ aleph0_lt_continuum.not_ge (he.ge.trans (le_aleph0_iff_set_countable.mpr h)))
  exact ⟨f, ht, hi, hn.mono hf⟩

end TopologyByExample.ThinDeletion
