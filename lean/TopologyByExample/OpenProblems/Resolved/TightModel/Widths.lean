/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.LabelSpace

/-!
# Label bounds for the level forcing

The bound controls both the comparisons between entries
and the availability of small indices for regularity.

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

variable (I₀ : Index V D.allRows)

/-- Range is a definable operation on relations. -/
theorem def_range : Definable2 V (fun Z f ↦ Z = ran f) := by
  have h : DefinablePred V (fun ρ ↦ ∀ y ∈ V, y ∈ ρ 0 ↔ ∃ x ∈ V, ZFSet.pair x y ∈ ρ 1) :=
    by zfdef
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (ran_mem (hv 1))]
  apply forall_congr'
  intro y
  apply forall_congr'
  intro _
  rw [mem_ran]
  exact iff_congr Iff.rfl ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩,
    fun ⟨x, h⟩ ↦ ⟨x, (components (trans (hv 1) h)).1, h⟩⟩

/-- Information to be visible at each strictly later entry. -/
def Wide (l β : ZFSet.{u}) := left l ⊆ β ∧ line l ∈ I₀.cut β ∧
  (∀ α ∈ left l, ∀ w ∈ level D.T (left l), D.view (level D.T α) w (line l) ∈ I₀.cut β) ∧
  ∀ y ∈ ran (line l), D.Provided y β

set_option maxHeartbeats 500000 in
-- Variable levels, projections and cuts are used together.
/-- A ground test for a proposed bound. -/
theorem wide_def : Definable2 V (D.Wide I₀) := by
  have ht := D.tree
  unfold Wide line
  simp only [D.view_restrict]
  zfdef [Kit.fst_def (V := V), Kit.snd_def (V := V), D.def_level, D.def_view ht,
    I₀.def_cut, D.provided_def, def_range (V := V)]
  all_goals first
    | exact fun _ ha ↦ (closed ha).1
    | exact fun _ ha ↦ (closed ha).2
    | exact fun _ ha _ hb ↦ D.view_mem ht ha hb
    | exact fun _ ha ↦ D.level_at ha
    | exact fun _ ha ↦ I₀.cut_mem ha
    | exact fun _ ha ↦ ran_mem ha

/-- A sufficiently large countable ordinal exists at each label. -/
theorem wide (hm : Merging D.T) (hs : D.Supplies) (hl : l ∈ D.cards) :
    ∃ β ∈ aleph1In V, D.Wide I₀ l β := by
  obtain ⟨hδ, hz, _, _⟩ := D.unpack hl
  obtain ⟨γ, hg, hp⟩ := D.row_bound hs hz hδ
  obtain ⟨δ, hd, hv⟩ := D.view_bound I₀ hm hδ hz
  have hy := D.to_all hδ hz
  have hi := apply_mem_codomain I₀.inj.1 hy
  have hj := isLimitOrdinal_aleph1In.2.2 _ hi
  refine ⟨_, union_mem_of_isOrdinal isOrdinal_aleph1In
    (union_mem_of_isOrdinal isOrdinal_aleph1In hδ hj)
    (union_mem_of_isOrdinal isOrdinal_aleph1In hd hg), ?_, ?_, ?_, ?_⟩
  · exact fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h)))
  · exact ZFSet.mem_sep.mpr ⟨hy, ZFSet.mem_union.mpr (.inl
      (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _))))⟩
  · intro α ha w hw
    have hα := isOrdinal_aleph1In.isTransitive _ hδ ha
    exact ZFSet.mem_sep.mpr ⟨D.to_all hα (D.view_row hm hα
      ((isOrdinal_aleph1In.mem hδ).isTransitive _ ha) hw hz),
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl (hv α ha w hw))))⟩
  intro y h
  exact D.provided_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h))))
    (hp y h)

/-- A ground assignment of bounds. -/
structure Widths where
  /-- The bound graph. -/
  f : ZFSet.{u}
  /-- The graph belongs to the model. -/
  mem : f ∈ V
  /-- The bound is a countable ordinal. -/
  func : ZFSet.IsFunc D.cards (aleph1In V) f
  /-- All earlier views and all basic pairs are covered. -/
  wide : ∀ l ∈ D.cards, D.Wide I₀ l (apply f l)

/-- Choose all label bounds in the model. -/
theorem widths (hm : Merging D.T) (hs : D.Supplies) : Nonempty (D.Widths I₀) := by
  obtain ⟨f, hf, hF, hu⟩ := Singular.select_rel D.cards_mem aleph1In_mem
    (D.wide_def I₀) fun _ ↦ D.wide I₀ hm hs
  exact ⟨f, hf, hF, fun _ hl ↦ hu _ _ (CohenSymmetry.graph hF hl)⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
