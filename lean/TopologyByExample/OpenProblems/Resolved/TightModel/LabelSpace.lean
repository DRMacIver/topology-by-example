/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PointBounds

/-!
# Labels at countable heights and the indices of earlier views

A label consists of a row on the stated level and a node used
to read insertion tests. At any one height there are countably
many earlier levels and countably many source nodes.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

/-- Label with a given height, row and test node. -/
abbrev triple (δ z a : ZFSet.{u}) := ZFSet.pair δ (ZFSet.pair z a)

/-- All possible labels, before imposing the local restrictions. -/
def cards := relation (aleph1In V) (ZFSet.prod D.allRows D.T)
  fun δ p ↦ left p ∈ D.rows δ

/-- The label space belongs to the model. -/
theorem cards_mem : D.cards ∈ V := by
  apply relation_mem aleph1In_mem (prod_mem D.allRows_mem D.tree)
  zfdef [Kit.fst_def (V := V), D.def_rows]
  all_goals first | exact fun _ ha ↦ (closed ha).1 | exact fun _ h ↦ D.rows_at h

/-- The product bounding the label space. -/
theorem cards_sub : D.cards ⊆ ZFSet.prod (aleph1In V) (ZFSet.prod D.allRows D.T) := by
  unfold cards relation
  exact ZFSet.sep_subset

/-- A well-typed triple belongs to the label space. -/
theorem card (hd : δ ∈ aleph1In V) (hz : z ∈ D.rows δ) (ha : a ∈ D.T) :
    triple δ z a ∈ D.cards :=
  mem_relation.mpr ⟨hd, ZFSet.pair_mem_prod.mpr ⟨D.to_all hd hz, ha⟩, by rwa [left_pair]⟩

/-- The three components of a label are well typed. -/
theorem unpack (hl : l ∈ D.cards) : left l ∈ aleph1In V ∧ line l ∈ D.rows (left l) ∧
    point l ∈ D.T ∧ l = triple (left l) (line l) (point l) := by
  obtain ⟨ha, hp, he⟩ := of_prod (D.cards_sub hl)
  obtain ⟨_, ht, he'⟩ := of_prod hp
  exact ⟨ha, (mem_relation.mp (show ZFSet.pair (left l) (right l) ∈ D.cards from
    he ▸ hl)).2.2, ht, he.trans (congrArg (ZFSet.pair _) he')⟩

variable (I₀ : Index V D.allRows)

/-- At one fixed row, a common strict bound for the indices of
all its projections to smaller levels. -/
theorem view_bound (hm : Merging D.T) (hd : δ ∈ aleph1In V) (hz : z ∈ D.rows δ) :
    ∃ γ ∈ aleph1In V, ∀ α ∈ δ, ∀ w ∈ level D.T δ,
      apply I₀.f (D.view (level D.T α) w z) ∈ γ := by
  have hv := trans aleph1In_mem hd
  have hw := level_mem D.tree hd
  have ht := D.tree
  have hzv := trans (D.rows_mem hd) hz
  have hf := I₀.graph
  let R (p i : ZFSet.{u}) := ∃ α ∈ δ, ∃ w ∈ level D.T δ, p = ZFSet.pair α w ∧
    ZFSet.pair (D.view (level D.T α) w z) i ∈ I₀.f
  have hr : Definable2 V R := by
    unfold R
    simp only [D.view_restrict]
    zfdef [D.def_level, D.def_view ht]
    all_goals first
      | exact fun _ ha _ hb ↦ D.view_mem ht ha hb
      | exact fun _ ha ↦ D.level_at ha
  obtain ⟨γ, hg, h⟩ := exists_countable_bound (prod_mem hv hw)
    (isCountableIn_prod hv hw (isCountableIn_of_mem_aleph1In hd) (level_count ht D.souslin hd))
    hr (by
      intro p hp
      obtain ⟨α, ha, w, hw, rfl⟩ := ZFSet.mem_prod.mp hp
      have hα := isOrdinal_aleph1In.isTransitive _ hd ha
      have hx := D.to_all hα (D.view_row hm hα ((isOrdinal_aleph1In.mem hd).isTransitive _ ha)
        hw hz)
      exact ⟨_, apply_mem_codomain I₀.inj.1 hx, α, ha, w, hw, rfl, CohenSymmetry.graph I₀.inj.1 hx⟩)
  refine ⟨γ, hg, fun α ha w hw ↦ ?_⟩
  obtain ⟨i, hi, _, _, _, _, he, hp⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨ha, hw⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rwa [apply_eq_of_mem (isFunction_of_isFunc I₀.inj.1) hp]

end Chart

end TopologyByExample.Forcing.LevelSelection
