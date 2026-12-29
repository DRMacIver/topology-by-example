/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Answers.Bounded
public import TopologyByExample.Forcing.CompactChains.Cells.Commitment

/-!
# Reflecting a response into a larger model

A response to a promise consists of a smaller usable set of ordinals
and an index. It makes all points in the resulting cell contain
unboundedly many sets of the promise simultaneously. The empty set
in place of a promise requests separation from a level. The test on
a proposed response is bounded, so all requests in a model containing
the model of indices have responses there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open PartitionTight hiding reals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K β N A B t f p : ZFSet.{u}}

/-- The set of ordinals is separated from a level. -/
def Separated (V : Set ZFSet.{u}) [TransitiveModel V] (R k I B : ZFSet.{u}) : Prop :=
  ∃ W ∈ realsIn V, (∀ ξ ∈ B, In k ξ W) ∧ ∃ b ∈ realsIn V,
    Far R W b ∧ ∃ γ ∈ aleph1In V, Within V k I γ b

/-- A restriction and index which answer a request. -/
def AnswerFor (V : Set ZFSet.{u}) [TransitiveModel V] (R k I K : ZFSet.{u})
    (C : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (A f B t : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ B, ξ ∈ A) ∧ t ∈ labels V K ∧
    (∀ s ∈ labels V K, ∃ y ∈ Model.height V K, C B s y) ∧
    (f = ∅ → Separated V R k I B) ∧
    (f ≠ ∅ → Often V (fun W ↦ ∀ y ∈ Model.height V K, C B t y → In k y W) f)

/-- A response expressed using the cells. -/
abbrev Answer (V : Set ZFSet.{u}) [TransitiveModel V] (R k I K : ZFSet.{u}) :=
  AnswerFor V R k I K (Cell V R k I K)

namespace Params

variable (h : Params V θ K R k I)

include h

private theorem answer_iff :
    AnswerFor V R k I K (CellB V R k I K) A f B t ↔ Answer V R k I K A f B t := by
  refine and_congr_right fun _ ↦ and_congr_right fun ht ↦ and_congr ?_ (and_congr_right
    fun _ ↦ imp_congr_right fun _ ↦ ?_)
  · exact forall₂_congr fun s hs ↦ exists_congr fun y ↦ and_congr_right fun _ ↦ h.cell_iff hs
  · exact forall₂_congr fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr (h.cell_iff ht) Iff.rfl

theorem bounded_answer (hN : Model V β N) (hKN : K ∈ N)
    {a f b t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : BTerm N a) (hf : BTerm N f)
    (hb : BTerm N b) (ht : BTerm N t) :
    BDef N (fun ρ ↦ Answer V R k I K (a ρ) (f ρ) (b ρ) (t ρ)) := by
  have h1 := hN.aleph1 hKN
  have hδ := height_mem_model hN hKN
  have hl := h.labels_mem_model hN hKN
  have hm := hN.countable_subset hKN h.elem.2.1
  have h0 := hm h.zero
  have hR := hm h.rel
  have hk := hm h.list
  have hI := hm h.seq
  have hr := hm h.real
  have hn : ∃ x, x ∈ N := ⟨K, hKN⟩
  refine BDef.of_iff ?_ (fun ρ ↦ h.answer_iff)
  unfold AnswerFor Separated Within Often At In Far Ne
  bdef hn
  all_goals first
    | exact ha.shift
    | exact hf
    | exact hf.shift.shift.shift
    | exact ht
    | exact hb
    | exact hb.shift
    | exact h.bounded_cell hN hKN hb.shift.shift (.var hn 1) (.var hn 0)
    | exact h.bounded_cell hN hKN hb.shift.shift.shift.shift ht.shift.shift.shift.shift (.var hn 0)

theorem exists_answer (S : PointSetting V R k I) (P : PointList V R k)
    (hL : LevelClosed V R k I) (hF : NoFree V R) (hP : Pointed V R k I)
    (hC : Close V R k I) (hN : Model V β N) (hKN : K ∈ N) (hAN : A ∈ N)
    (hA : Usable V R k I K A) (hp : p ∈ conds V R k I) (hpK : p ∈ K)
    (hfK : f ∈ K) (hf : f = ∅ ∨ f ∈ proms V R k I) :
    ∃ B ∈ N, ∃ t ∈ labels V K, Answer V R k I K A f B t := by
  have hAV := hN.trans hAN
  have hn : ∃ x, x ∈ N := ⟨K, hKN⟩
  have hfN := hN.countable_subset hKN h.elem.2.1 hfK
  have hresp {W t} (hW : W ∈ realsIn V) (ha : Answer V R k I K A f (restrict k A W) t) :=
    exists_mem_model hN hAN (R := fun B ↦ ∃ t ∈ labels V K, Answer V R k I K A f B t)
      (.bex (BTerm.const (h.labels_mem_model hN hKN))
        (h.bounded_answer hN hKN (.const hAN) (.const hfN) (.var hn 1) (.var hn 0)))
      (restrict_mem S.filt_mem hAV hW) ZFSet.sep_subset ⟨t, ha.2.1, ha⟩
  rcases hf with rfl | hf
  · obtain ⟨W, hW, hu, hs⟩ := h.exists_apart S P hL hF hP hAV hA
    obtain ⟨t, ht⟩ := h.one
    exact hresp hW (t := t) ⟨fun _ h ↦ ZFSet.sep_subset h, ht, hu,
      fun _ ↦ ⟨W, hW, fun _ h ↦ (ZFSet.mem_sep.mp h).2, hs⟩, fun h ↦ (h rfl).elim⟩
  · obtain ⟨W, hW, hu, t, ht, hs⟩ := h.exists_kept S P hL hF hC hAV hA hp hpK hf hfK
    obtain ⟨γ, _, U, _, hm, -⟩ := hs ∅ (omega_subset_aleph1In ZFSet.omega_zero)
    exact hresp hW (t := t) ⟨fun _ h ↦ ZFSet.sep_subset h, ht, hu,
      fun h ↦ (ZFSet.notMem_empty _ (h ▸ hm)).elim, fun _ ↦ hs⟩

end Params

end TopologyByExample.Forcing.CompactPoints.Cells
