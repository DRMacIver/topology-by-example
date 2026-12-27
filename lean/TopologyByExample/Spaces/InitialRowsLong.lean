/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsDensity
public import TopologyByExample.Spaces.InitialRowsSpread
public import TopologyByExample.Spaces.WideLindelof
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof

/-!
# Truncating the rows of a large Cantor cube

Under CH the columns of the hereditarily Lindelöf matrix can be ordered
with cofinality greater than the continuum. This yields a semiregular
space of countable spread whose density exceeds the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.InitialRows

open WideLindelof Cardinals

/-- The initial ordinal of the power set of the continuum. -/
abbrev LongIndex := ((2 : Cardinal.{0}) ^ 𝔠).ord.ToType

theorem long_size : #LongIndex = 2 ^ 𝔠 := by
  rw [LongIndex, mk_toType, card_ord]

theorem long_cof : 𝔠 < Order.cof LongIndex := by
  unfold LongIndex
  rw [Ordinal.cof_toType]
  exact lt_cof_ord_power aleph0_le_continuum one_lt_two

instance longNonempty : Nonempty LongIndex :=
  Order.cof_ne_zero_iff.mp ((aleph0_pos.trans_le aleph0_le_continuum).trans long_cof).ne'

instance longNoMax : NoMaxOrder LongIndex :=
  (noTopOrder_iff_noMaxOrder _).mp (Order.one_lt_cof_iff.mp
    ((one_lt_aleph0.trans_le aleph0_le_continuum).trans long_cof))

/-- A reindexing of the columns using CH. -/
noncomputable def reindex (ch : continuum.{0} = ℵ₁) :
    Row ≃ₜ (LongIndex → Bool) :=
  Homeomorph.piCongrLeft (Y := fun _ ↦ Bool)
    (Cardinal.eq.mp (show #Column = #LongIndex by
      rw [Column, mk_set, mk_index, long_size, ch])).some

private theorem dense_matrix (m : Matrix) : Dense (range m.row) := by
  intro y
  refine mem_closure_iff.mpr fun U ho hy ↦ ?_
  obtain ⟨F, u, hu, hU⟩ := isOpen_pi_iff.mp ho y hy
  obtain ⟨i, hi⟩ := m.realize F y
  refine ⟨m.row i, hU ?_, mem_range_self i⟩
  intro x hx
  rw [hi x hx]
  exact (hu x hx).2

/-- Full rows for the long example, obtained by reindexing the matrix. -/
noncomputable def longRows (ch : continuum.{0} = ℵ₁) : Set (LongIndex → Bool) :=
  reindex ch '' range (Classical.choice (exists_matrix ch)).row

theorem long_dense (ch : continuum.{0} = ℵ₁) : Dense (longRows ch) :=
  (reindex ch).surjective.denseRange.dense_image (reindex ch).continuous (dense_matrix _)

theorem long_hereditary (ch : continuum.{0} = ℵ₁) :
    HereditarilyLindelofSpace (longRows ch) := by
  let m := Classical.choice (exists_matrix ch)
  have := m.hereditary
  exact ((reindex ch).image (range m.row)).symm.isInducing.hereditarilyLindelofSpace

theorem rows_small (ch : continuum.{0} = ℵ₁) : #(longRows ch) ≤ 𝔠 := by
  unfold longRows
  exact mk_image_le.trans (mk_range_le.trans_eq (mk_index.trans ch.symm))

theorem long_card (ch : continuum.{0} = ℵ₁) : #(Point (longRows ch)) = 2 ^ 𝔠 := by
  refine le_antisymm (size_le.trans ?_) (long_size.symm.trans_le (size_ge (long_dense ch)))
  rw [long_size]
  exact (mul_le_mul' le_rfl ((rows_small ch).trans (cantor 𝔠).le)).trans_eq
    (mul_eq_self (aleph0_le_continuum.trans (cantor 𝔠).le))

end TopologyByExample.InitialRows
