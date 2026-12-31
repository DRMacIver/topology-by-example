/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Projection
import TopologyByExample.Forcing.Definability.Choice

/-!
# Tracking a section supported in the remainder

The track eventually lies in every projected closure. In contrast, each
initial segment misses one such closure. Interpolation gives two families
of neighbourhoods with a far relation between each smaller member and the
complement of the larger one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {E F H A B b z p t r d c : ZFSet.{u}}

namespace Track

/-- A sequence eventually in each projected closure but with each initial
segment missing some projected closure. -/
structure Walk (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (R k z E t : ZFSet.{u}) : Prop where
  mem : t ∈ V
  func : ZFSet.IsFunc (aleph1In V) T.R t
  late : ∀ W ∈ realsIn V, Around V R z W → ∃ α ∈ aleph1In V,
    ∀ c ∈ aleph1In V, α ∈ c → Sees V T k E W (apply t c)
  early : ∀ α ∈ aleph1In V, ∃ W ∈ realsIn V, Around V R z W ∧
    ∀ c ∈ α, ¬ Sees V T k E W (apply t c)

theorem exists_walk (hT : T.WithTracks V) (hc : T.Close V) (S : PointList V R k) (hz : z ∈ V)
    (hzu : IsUltra V (· ∈ z)) (hE : E ∈ V) (hs : sectionAt V T R k z E ⊆ T.R)
    (hp : p ∈ sectionAt V T R k z E) : ∃ t, Walk V T R k z E t := by
  obtain ⟨t, ht, htf, h1, h2⟩ := hT.track _ (section_mem hT.toInternal S hz hE)
    closed_sectionAt hs p hp
  refine ⟨t, ht, htf, fun W hW hi ↦ ?_, fun α hα ↦ ?_⟩
  · have ha : Sees V T k E W p := fun b hb hpb ↦ (ZFSet.mem_sep.mp hp).2 b hb hpb W hW hi
    obtain ⟨d, hd, hds, hdc, had⟩ := Space.tight_of_close hT.toGood hc
      (projection_mem hT.toInternal S hE hW) ZFSet.sep_subset (sees_iff.mp ha)
    obtain ⟨α, hα, hh⟩ := h1 d hd (fun _ h ↦ ZFSet.sep_subset (hds h)) hdc had
    exact ⟨α, hα, fun c hcc hac ↦ sees_iff.mpr ((hh c hcc hac).mono hds)⟩
  · obtain ⟨A, hA, hcl, hm, hh⟩ := h2 α hα
    obtain ⟨W, hW, hi, hw⟩ := miss_projection hT.toGood S hz hzu hE hA hcl.1 hm
    exact ⟨W, hW, hi, fun c hca ↦ hw _ (hh c hca)⟩

/-- The two sequences of neighbourhoods. -/
structure Pairs (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (R k z E t W H : ZFSet.{u}) : Prop where
  outer : W ∈ V
  inner : H ∈ V
  outer_real : ∀ α ∈ aleph1In V, apply W α ∈ realsIn V
  inner_real : ∀ α ∈ aleph1In V, apply H α ∈ realsIn V
  inner_around : ∀ α ∈ aleph1In V, Around V R z (apply H α)
  far : ∀ α ∈ aleph1In V, Far R (co (apply W α)) (apply H α)
  miss : ∀ α ∈ aleph1In V, ∀ c ∈ α, ¬ Sees V T k E (apply W α) (apply t c)

theorem Walk.exists_pairs (h : Walk V T R k z E t) (hT : T.Internal V) (S : PointList V R k)
    (hz : z ∈ V) (hE : E ∈ V) : ∃ W H, Pairs V T R k z E t W H := by
  have ht := h.mem
  have h1 := aleph1In_mem (M := V)
  have hr := realsIn_mem (V := V)
  obtain ⟨W, hW, hWf, hWs⟩ := exists_selector_of_definable h1 hr
    (P := fun α W ↦ Around V R z W ∧ ∀ c ∈ α, ¬ Sees V T k E W (apply t c))
    (by zfdef [definable_around S.toFarRel hz, definable_sees hT S hE]) h.early
  obtain ⟨H, hH, hHf, hHs⟩ := exists_selector_of_definable h1 hr
    (P := fun α A ↦ Far R (co (apply W α)) A ∧ Around V R z A)
    (.and (.mem' (.pair (defTerm_co (.apply (.const hW) (.var 0))) (.var 1))
      (.const S.rel_mem)) ((definable_around S.toFarRel hz).app (.var 1))) fun α hα ↦ by
        obtain ⟨F, hF, hFz, hf⟩ := (hWs α hα).1
        obtain ⟨A, hA, h1, h2⟩ := S.between (co_mem (apply_mem_codomain hWf hα)) hF hf
        exact ⟨A, hA, h1, F, hF, hFz, h2⟩
  exact ⟨W, H, hW, hH, fun _ h ↦ apply_mem_codomain hWf h, fun _ h ↦ apply_mem_codomain hHf h,
    fun α hα ↦ (hHs α hα).2, fun α hα ↦ (hHs α hα).1, fun α hα ↦ (hWs α hα).2⟩

end Track

end TopologyByExample.Forcing.Tracked
