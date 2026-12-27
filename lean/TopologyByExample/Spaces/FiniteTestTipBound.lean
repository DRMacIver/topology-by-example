/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestSubmetric
public import TopologyByExample.Spaces.FiniteTestTraceCuts
public import TopologyByExample.Spaces.FiniteTestNormal

/-!
# The continuum cutoff for normal test spaces

When each test has countable range, countably many tests encode at
most continuum many tips. For normal spaces one can conversely find
enough such tests by encoding the tips in binary sequences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal

variable (D : Data)

open Space

variable {D}

theorem SmallColumns.tip_bound (hc : D.SmallColumns) (h : D.CountableSeparator) :
    #D.Y ≤ 𝔠 := by
  obtain ⟨L, hl, hh⟩ := h
  have := hl.to_subtype
  have he (i : D.I) : ∃ f : D.K → ℕ, InjOn f (range (D.label i)) :=
    countable_iff_exists_injOn.mp (hc i)
  choose f hf using he
  let g (y : D.Y) (i : L) := f i.val (D.label i.val y)
  have hi : Function.Injective g := fun x y he ↦ hh x y fun i hi ↦
    hf i (mem_range_self x) (mem_range_self y) (congrFun he ⟨i, hi⟩)
  apply (mk_le_of_injective hi).trans
  rw [mk_arrow, mk_nat, lift_id, lift_id]
  exact (power_le_power_left aleph0_ne_zero mk_le_aleph0).trans_eq aleph0_power_aleph0

theorem SmallColumns.separator_of_normal (hc : D.SmallColumns)
    (hn : NormalSpace D.Space) (hs : #D.Y ≤ 𝔠) : D.CountableSeparator := by
  have he : #(ℕ → Bool) = 𝔠 := by
    rw [mk_arrow, mk_nat, mk_bool, lift_id, lift_id, two_power_aleph0]
  obtain ⟨e⟩ := hs.trans_eq he.symm
  let A (n : ℕ) := {y | e y n = true}
  choose L hl ht using fun n ↦ hc.traces (D.normal_iff.mp hn (A n))
  refine ⟨⋃ n, L n, countable_iUnion hl, fun x y h ↦ e.injective (funext fun n ↦ ?_)⟩
  obtain ⟨J, hj, hh⟩ := ht n x
  have h' : e x n = true ↔ e y n = true :=
    hh y fun i hi ↦ h i (mem_iUnion.mpr ⟨n, hj hi⟩)
  exact Bool.eq_iff_iff.mpr h'

theorem SmallColumns.submetric_iff_size (hc : D.SmallColumns)
    (hn : NormalSpace D.Space) : SubmetrizableSpace D.Space ↔ #D.Y ≤ 𝔠 :=
  hc.submetric_iff.trans ⟨hc.tip_bound, hc.separator_of_normal hn⟩

end TopologyByExample.FiniteTests.Data
