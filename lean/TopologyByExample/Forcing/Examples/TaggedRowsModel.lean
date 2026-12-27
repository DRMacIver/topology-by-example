/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsBlocks
public import TopologyByExample.Forcing.Examples.TaggedRowsCollapse
public import TopologyByExample.Forcing.Examples.TaggedRowsDecisions
public import TopologyByExample.Forcing.Examples.TaggedRowsSyntax
public import TopologyByExample.Forcing.Examples.TaggedRowsOrdinals

/-!
# A countable ground model with a matrix forcing

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry RankedP TopologyByExample.TaggedRows.Matrix

theorem below_height {U : ZFSet.{0}} (u : Coding ℝ U) :
    Below Set.univ U (Order.succ (𝔠 : Cardinal.{0})).ord.toZFSet := by
  refine ⟨ZFSet.isOrdinal_toZFSet _, fun x hx ↦ ?_⟩
  let e : Coding Height (Order.succ 𝔠).ord.toZFSet := ord _
  obtain ⟨i, rfl⟩ := e.onto _ hx
  rw [show e.enc i = e.image (Set.Iio i) from (ord_segment i).symm]
  exact ((e.restrict _).injection_iff u).mpr ((height_segment i).trans_eq mk_real.symm)

theorem ambient : Frame Set.univ ZFSet.omega := by
  obtain ⟨T⟩ := template_exists
  obtain ⟨D, ⟨d⟩⟩ := coding Label
  obtain ⟨U, ⟨u⟩⟩ := coding ℝ
  obtain ⟨P, ⟨v⟩⟩ := coding (Condition T)
  let c : Coding OmegaOne (Ordinal.omega 1).toZFSet := ord _
  let e : Coding Height (Order.succ 𝔠).ord.toZFSet := ord _
  have he (i j) : e.enc i ∈ e.enc j ↔ i < j := mem_ord
  have h₁ : max 𝔠 (#OmegaOne) < #Height := by
    rw [max_eq_left omegaOne_le, height_card]
    exact Order.lt_succ _
  have h₂ : max 𝔠 (#Height) < #Label := by
    rw [max_eq_right ((le_max_left _ _).trans h₁.le), label_size]
    exact Order.lt_succ _
  exact ⟨_, Set.mem_univ _, U, Set.mem_univ _, _, Set.mem_univ _, D, Set.mem_univ _,
    P, Set.mem_univ _, order v, Set.mem_univ _, v.enc ⊤, Set.mem_univ _,
    entries v d e Condition.bits, Set.mem_univ _, entries v c u Condition.collapse,
    Set.mem_univ _, first, below_height u, encoded_order v, closure v, blocks v e c h₁,
    blocks v d e h₂, collapse v c u, unbounded v d e he, capturing v d e he⟩

theorem ground : ∃ M : CTM.{0}, Frame M.carrier ZFSet.omega :=
  ground_of_frame ambient

end TopologyByExample.Forcing.TaggedRows
