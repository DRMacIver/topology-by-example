/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductPositions

/-!
# Local constancy of the position and its inverse

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I : Type} {L : Set I}

theorem bit_local (m : Status L) (i : I) :
    ∀ᶠ w in 𝓝 m, w.val i = m.val i :=
  (continuous_coord (b := baseBit L) i).continuousAt.preimage_mem_nhds
    ((isOpen_discrete {m.val i}).mem_nhds rfl)

namespace Blocks

variable (d : Blocks L) (m : Status L)

theorem position_local (i : I) : ∀ᶠ w in 𝓝 m, d.position w i = d.position m i := by
  let p := d.index.symm i
  have he : ∀ᶠ w in 𝓝 m, ∀ n ∈ Finset.range p.2,
      w.val (d.index (p.1, n)) = m.val (d.index (p.1, n)) :=
    (eventually_all_finite (Finset.range p.2).finite_toSet).mpr fun n _ ↦
      bit_local m (d.index (p.1, n))
  filter_upwards [he] with w hw
  refine Prod.ext rfl ?_
  simp only [position, Nat.count_eq_card_filter_range]
  exact congrArg Finset.card (Finset.filter_congr fun n hn ↦ by rw [hw n hn])

theorem place_local (p : I × ℕ) : ∀ᶠ w in 𝓝 m, d.place w p = d.place m p := by
  filter_upwards [bit_local m (d.place m p), d.position_local m (d.place m p)] with w hw he
  have h := d.place_position w (hw.trans (d.place_active m p))
  rwa [he, d.position_place] at h

end Blocks

end Switch

end TopologyByExample.WeakProduct
