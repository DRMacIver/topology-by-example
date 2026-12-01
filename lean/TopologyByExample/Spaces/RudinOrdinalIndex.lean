/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinStrata

/-!
# Regular ordinal indices for Rudin's transfinite arguments

The index type at level `n` has order type `ω_(n+1)`. Its proper initial
segments have smaller cardinality, while its cofinality is `ℵ_(n+1)`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A small type of order type `ω_(n+1)`. -/
abbrev Index (n : ℕ) : Type := (Ordinal.omega (n + 1)).ToType

instance (n : ℕ) : Nonempty (Index n) :=
  Ordinal.nonempty_toType_iff.2 (Ordinal.omega_pos _).ne'

instance (n : ℕ) : NoMaxOrder (Index n) := by
  apply Ordinal.isSuccPrelimit_type_lt_iff.1
  simpa only [Ordinal.type_toType] using (Cardinal.isSuccLimit_omega (n + 1)).isSuccPrelimit

/-- The index type has its expected cardinality. -/
theorem cardinal_index (n : ℕ) : Cardinal.mk (Index n) = Cardinal.aleph (n + 1) := by
  simp only [Index, Cardinal.mk_toType, Ordinal.card_omega]

/-- Every proper initial segment of the index type has smaller cardinality. -/
theorem cardinal_initial_lt {n : ℕ} (a : Index n) :
    Cardinal.mk (Iio a) < Cardinal.aleph (n + 1) := by
  rw [← cardinal_index]
  exact Cardinal.mk_Iio_lt a (by simp only [Index, Cardinal.mk_toType,
    Ordinal.card_omega, Cardinal.ord_aleph, Ordinal.type_toType])

instance (a : Index 0) : Countable (Iio a) := by
  apply Cardinal.mk_le_aleph0_iff.1
  apply Cardinal.lt_aleph_one_iff.1
  simpa using cardinal_initial_lt a

/-- The index type is regular. -/
theorem cof_index (n : ℕ) : Order.cof (Index n) = Cardinal.aleph (n + 1) := by
  simp only [Index, Ordinal.cof_toType, Cardinal.cof_omega_add_one]

/-- A strictly increasing ordinal sequence of this length has the same cofinality. -/
theorem cof_iSup_index {n : ℕ} {f : Index n → Ordinal.{0}} (hf : StrictMono f) :
    (⨆ i, f i).cof = Cardinal.aleph (n + 1) := by
  rw [Ordinal.cof_iSup hf, cof_index]

/-- Fewer than `ℵ_(n+1)` chosen indices have a common strict upper bound. -/
theorem exists_index_above {n : ℕ} {ι : Type}
    (hι : Cardinal.mk ι < Cardinal.aleph (n + 1)) (f : ι → Index n) :
    ∃ a : Index n, ∀ i, f i < a := by
  let b : Ordinal := ⨆ i, ((f i).toOrd : Ordinal) + 1
  have hb : b < Ordinal.omega (n + 1) :=
    Ordinal.iSup_add_one_lt_of_lt_cof (by simpa only [Cardinal.cof_omega_add_one] using hι)
      (fun i ↦ (f i).toOrd.property)
  refine ⟨Ordinal.ToType.mk ⟨b, hb⟩, fun i ↦ ?_⟩
  have hi : (f i).toOrd < (⟨b, hb⟩ : Iio (Ordinal.omega (n + 1))) := by
    change ((f i).toOrd : Ordinal) < b
    exact (lt_add_one ((f i).toOrd : Ordinal)).trans_le
      (Ordinal.le_iSup (fun i ↦ ((f i).toOrd : Ordinal) + 1) i)
  simpa only [Ordinal.ToType.toOrd, OrderIso.apply_symm_apply] using
    (Ordinal.ToType.mk (o := Ordinal.omega (n + 1))).strictMono hi

end TopologyByExample.RudinDowker
