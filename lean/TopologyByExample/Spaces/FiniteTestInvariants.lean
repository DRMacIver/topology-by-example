/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestWidth
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.SparseTwin002

/-!
# Cardinal invariants of finite test spaces

The set of one-entry rows at zero is closed and discrete and also
consists of open singletons. The two lower bounds this gives suffice
to read off the covering and density invariants.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal Cardinals

variable (D : Data)

open Space

variable [Nonempty D.I] [Nonempty D.K]

theorem card_eq : card D.Space = D.width := by
  change max ℵ₀ #D.Space = _
  rw [D.cardinality, max_eq_right (show ℵ₀ ≤ D.width from le_max_left _ _)]

theorem extent_eq : extent D.Space = D.width := by
  refine le_antisymm ((extent_le_lindelofDegree _).trans
    ((lindelofDegree_le_card _).trans_eq D.card_eq)) ?_
  exact max_le (aleph0_le_extent _) (D.singles_size.trans
    (mk_le_extent D.singles_closed D.singles_discrete))

theorem spread_eq : spread D.Space = D.width :=
  ((spread_le_hereditaryLindelof _).trans
    ((hereditaryLindelof_le_card _).trans_eq D.card_eq)).antisymm
    (D.extent_eq.ge.trans (extent_le_spread _))

theorem lindelofDegree_eq : lindelofDegree D.Space = D.width :=
  ((lindelofDegree_le_card _).trans_eq D.card_eq).antisymm
    (D.extent_eq.ge.trans (extent_le_lindelofDegree _))

theorem hereditaryLindelof_eq : hereditaryLindelof D.Space = D.width :=
  ((hereditaryLindelof_le_card _).trans_eq D.card_eq).antisymm
    (D.spread_eq.ge.trans (spread_le_hereditaryLindelof _))

theorem cellularity_eq : cellularity D.Space = D.width := by
  let f (x : D.singles) := ({x.val} : Set D.Space)
  have hf : Function.Injective f :=
    fun _ _ he ↦ Subtype.ext (singleton_injective he)
  refine ((cellularity_le_card _).trans_eq D.card_eq).antisymm
    (max_le (aleph0_le_cellularity _) (D.singles_size.trans ?_))
  rw [← mk_range_eq f hf]
  apply mk_le_cellularity
  · rintro _ ⟨x, rfl⟩
    exact ⟨D.singles_open _ x.property, singleton_nonempty _⟩
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hn
  exact disjoint_singleton.mpr (fun he ↦ hn (congrArg f (Subtype.ext he)))

theorem density_eq : density D.Space = D.width :=
  ((density_le_card _).trans_eq D.card_eq).antisymm
    (D.cellularity_eq.ge.trans (cellularity_le_density _))

theorem hereditaryDensity_eq : hereditaryDensity D.Space = D.width :=
  ((hereditaryDensity_le_card _).trans_eq D.card_eq).antisymm
    (D.density_eq.ge.trans (density_le_hereditaryDensity _))

theorem networkWeight_eq : networkWeight D.Space = D.width :=
  ((networkWeight_le_card _).trans_eq D.card_eq).antisymm
    (D.density_eq.ge.trans (density_le_networkWeight _))

end TopologyByExample.FiniteTests.Data
