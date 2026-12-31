/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Image
public import Mathlib.Analysis.Real.Cardinality

/-!
# Closed discrete sets inside every nonempty open set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal hiding univ
open Space

/-- Every horizontal level avoiding the countable set of marked heights
gives a closed discrete trace. -/
theorem at_height {t : ℝ} (ht : t ∉ levels) {A : Set Space}
    (ha : ∀ x ∈ A, j x ∈ e '' (univ ×ˢ {t})) : IsClosed A ∧ IsDiscrete A := by
  let H := e '' (univ ×ˢ {t})
  have hh : IsClosed H := OnePoint.isClosed_image_coe.mpr
    ⟨isClosed_univ.prod isClosed_singleton, isCompact_univ.prod isCompact_singleton⟩
  have hs : closure (j '' A) ⊆ H := closure_minimal (image_subset_iff.mpr ha) hh
  apply trace.closed_discrete
  intro x b n h
  obtain ⟨y, hy, he⟩ := hs h
  obtain ⟨z, hz, he'⟩ := seq_mark x b n
  have : z = y := e_open.injective (he'.trans he.symm)
  subst z
  exact ht ((show y.2 = t from hy.2) ▸ hz.2)

theorem inside {W : Set Space} (hw : IsOpen W) (hn : W.Nonempty) :
    ∃ A : Set Space, A ⊆ W ∧ IsClosed A ∧ IsDiscrete A ∧ 𝔠 ≤ #A := by
  obtain ⟨O, ho, hm, hs⟩ := trace.patch dense hw hn
  obtain ⟨⟨q, r⟩, hqr⟩ := e_dense.exists_mem_open ho hm
  obtain ⟨U, V, hu, hv, hq, hr, hl⟩ := isOpen_prod_iff.mp
    (ho.preimage e_open.continuous) _ _ hqr
  have hV := open_large hv ⟨r, hr⟩
  have hns : ¬ V ⊆ levels := fun h ↦ aleph0_lt_continuum.not_ge
    ((hV.trans (mk_le_mk_of_subset h)).trans levels_countable.le_aleph0)
  obtain ⟨t, ht, ht'⟩ := not_subset.mp hns
  obtain ⟨i, hi, h⟩ := horizontal hu ⟨q, hq⟩ t
  let f := node ∘ i
  have hf : Injective f := fun _ _ he ↦ hi (node.inj he)
  have ha := at_height ht' (A := range f) (by
    rintro _ ⟨z, rfl⟩
    exact mem_image_of_mem e (show (entry (i z)).point ∈ univ ×ˢ {t} from
      ⟨mem_univ _, (h z).2⟩))
  refine ⟨range f, range_subset_iff.mpr ?_, ha.1, ha.2,
    by simpa only [lift_uzero, mk_real] using (mk_range_eq_of_injective hf).ge⟩
  intro z
  exact hs (hl (show (entry (i z)).point ∈ U ×ˢ V from
    ⟨(h z).1, (h z).2.symm ▸ ht⟩))

theorem blocks : ∃ A : Set Space, IsClosed A ∧ IsDiscrete A ∧ 𝔠 ≤ #A := by
  obtain ⟨A, _, h⟩ := inside isOpen_univ univ_nonempty
  exact ⟨A, h⟩

end TopologyByExample.SequenceApex
