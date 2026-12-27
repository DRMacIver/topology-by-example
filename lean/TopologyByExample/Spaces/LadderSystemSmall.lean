/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemCountable
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Metrizability on all small subspaces

To test a chosen family of labels keep all of their nodes. This
adds only countably many points per label.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Cardinal TopologicalSpace Space

variable {I N : Type} (A : Data I N) {κ : Cardinal}

theorem smallCuts_iff (hk : ℵ₀ ≤ κ) :
    A.SmallCuts κ ↔ ∀ Y : Set A.Space, #Y ≤ κ → MetrizableSpace Y := by
  refine ⟨fun h _ hy ↦ h.metrizable hy, fun h B hb ↦ ?_⟩
  let e (p : B × ℕ) : A.Space :=
    match p.2 with
    | 0 => tip p.1.val
    | n + 1 => node (A.s p.1.val n)
  have he : #(range e) ≤ κ := by
    apply mk_range_le.trans
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul_of_nonneg_right hb (bot_le : (0 : Cardinal) ≤ ℵ₀)).trans_eq (mul_aleph0_eq hk)
  have ht (i) (hi : i ∈ B) : i ∈ labels (range e) := ⟨(⟨i, hi⟩, 0), rfl⟩
  obtain ⟨f, hf⟩ := metrizable_subspace_iff.mp (h _ he)
  refine ⟨f, fun i hi j hj n hn m hm hnm ↦ ?_⟩
  exact hf i (ht i hi) j (ht j hj) (node (A.s i n)) ⟨(⟨i, hi⟩, n + 1), rfl⟩
    (node_mem_basic.mpr ⟨n, hn, rfl⟩) (node_mem_basic.mpr ⟨m, hm, hnm.symm⟩)

theorem smallCuts_iff_pointCountable (hk : ℵ₀ ≤ κ) :
    A.SmallCuts κ ↔ ∀ Y : Set A.Space, #Y ≤ κ → HasPointCountableBase Y :=
  (A.smallCuts_iff hk).trans (forall_congr' fun _ ↦ forall_congr' fun _ ↦
    pointCountable_subspace_iff.symm)

end TopologyByExample.LadderSystems.Data
