/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Height
public import TopologyByExample.Forcing.FanGuides.Sentence
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The interpretation of guided prediction

Use the prescribed cost and take one family of predictions. The closure
map carries each ordinal above a code for a majorant of its requested
subsequence and above ω. The tests then ensure that every such code occurs
on the chosen path, where the delay condition applies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel UniverseCode Filter
open _root_.TopologyByExample.Capturing.Guided
open OrdinalCombinatorics (OmegaOne)
open scoped Finset

open Decode

private def pairCode (x : ZFSet.{0} × ZFSet.{0}) : ZFSet.{0} := ZFSet.pair x.1 x.2

private theorem pairCode_injective : Function.Injective pairCode :=
  fun _ _ h ↦ Prod.ext (ZFSet.pair_inj.mp h).1 (ZFSet.pair_inj.mp h).2

private def table (γ T : ZFSet.{0}) (δ : OmegaOne) : Prediction :=
  let z := Function.invFun pairCode (apply T (W.enc δ))
  prediction γ z.1 z.2

private theorem table_eq {γ T b v : ZFSet.{0}} {δ : OmegaOne}
    (h : apply T (W.enc δ) = ZFSet.pair b v) : table γ T δ = prediction γ b v := by
  change apply T _ = pairCode (b, v) at h
  unfold table
  rw [h, Function.leftInverse_invFun pairCode_injective]

/-- In the universe the internal statement supplies prediction along paths. -/
theorem GuidedIn.guided (h : GuidedIn (Set.univ : Set ZFSet.{0})) : Principle := by
  obtain ⟨H, -, hH, γ, -, hg, T, -, ht⟩ := h cost (graph_mem bound)
  refine ⟨fun a ↦ major H a 0, ?_, table γ T, ?_⟩
  · intro n
    obtain ⟨a, ha⟩ := exists_major hH (fun _ ↦ n)
    exact ⟨a, (ha 0).le⟩
  intro D hd Φ hf hm g F
  choose j hj using fun d ↦ exists_major hH (F d)
  let G (a : OmegaOne) := max (g a) (max (j a) limitIndex)
  obtain ⟨x, hx, ⟨z, hz, -⟩, hl, hc, b, -, v, -, he, hb, hr, hu, hp⟩ :=
    ht _ (Set.mem_univ _) (W.isFunc_graph W G) _ (Set.mem_univ _) (dense_tests hd)
      _ (Set.mem_univ _) (reading_ok hf hm)
  obtain ⟨δ, rfl⟩ := (W.mem_iff _).mp hx
  have hG (a : OmegaOne) (ha : a < δ) : G a < δ := by
    have hx := hc _ (ord_mem_ord.mpr ha)
    rw [W.apply_graph W] at hx
    exact ord_mem_ord.mp hx
  obtain ⟨a, ha, -⟩ := mem_ord.mp hz
  have hl' : limitIndex < δ :=
    lt_of_le_of_lt ((le_max_right _ _).trans (le_max_right _ _)) (hG a ha)
  refine ⟨δ, ?_⟩
  rw [table_eq he]
  refine ⟨valid hH hg hl hb hr hd hu, fun d h ↦ (le_max_left _ _).trans_lt (hG d h),
    fun d h ↦ ?_, passes hb hd hu hl', predicted hb hf hm hp⟩
  have hjd : j d < δ :=
    lt_of_le_of_lt ((le_max_left _ _).trans (le_max_right _ _)) (hG d h)
  obtain ⟨i, hi⟩ := (test_at hb hd hu hjd).1
  exact slow hH hg hb hr (hj d) _ hi

assert_standard_axioms GuidedIn.guided

end TopologyByExample.Forcing.FanIteration
