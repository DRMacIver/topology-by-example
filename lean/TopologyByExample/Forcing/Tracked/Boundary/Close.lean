/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Lifting
import TopologyByExample.Forcing.Tracked.Separable
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable witnesses of closure in the completed space

If an old fibre lies in the closure of a set of terminals, take a countable
part of the old fibre adhering to its branch. This adherence survives by
taking traces. First countability at each of the countably many terminals
now gives a countable witness in the original set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {T : Space.{u}} {A : Boundary.{u}} {D x a p : ZFSet.{u}}

private theorem countable_at_terminal (h : T.Good W) (hD : D ∈ W)
    (hx : x ∈ T.X) (ha : T.Adh D x) :
    ∃ d ∈ cntSubsetsIn W D, T.Adh d x := by
  obtain ⟨B, hB, hbs, hbc, hu⟩ := h.first x hx
  let C := ZFSet.sep (fun b ↦ x ∈ b) B
  have hm := trans h.x_mem hx
  have hC : C ∈ W := sep_mem_of_definable (by zfdef) hB
  obtain ⟨f, hf, hfn, hs⟩ := exists_selector_of_definable hC hD
    (P := fun b y ↦ y ∈ b) (by zfdef) fun b hb ↦
      ha b (hbs (ZFSet.mem_sep.mp hb).1) (ZFSet.mem_sep.mp hb).2
  have hc : IsCountableIn W C := isCountableIn_of_subset hC hB ZFSet.sep_subset hbc
  refine ⟨_, (mem_cntSubsetsIn hD).mpr ⟨ran_mem hf, ran_subset_of_isFunc hfn,
    isCountableIn_ran hC hc hf hfn⟩, fun b hb hxb ↦ ?_⟩
  obtain ⟨c, hc, hxc, hcb⟩ := hu b hb hxb
  have hc' : c ∈ C := ZFSet.mem_sep.mpr ⟨hc, hxc⟩
  exact ⟨_, apply_mem_ran_of_isFunc hfn hc', hcb (hs c hc')⟩

private theorem old_fibre (h0 : A.T.Good V) (hc : A.T.Close V)
    (hl : A.Lifting T) (hp : p ∈ T.R) (ha : a ∈ aleph1In V) :
    ∃ d ∈ V, IsCountableIn V d ∧ T.Adh d p ∧ ∀ y ∈ d, y ∈ A.T.X ∧ A.T.At p a y := by
  have hp' : p ∈ A.T.R := hl.rem ▸ hp
  have hm := trans h0.r_mem hp'
  have ha' := trans aleph1In_mem ha
  have ht := h0.tails_mem
  let F := ZFSet.sep (A.T.At p a) A.T.X
  have hF : F ∈ V := sep_mem_of_definable (by unfold Space.At; zfdef) h0.x_mem
  obtain ⟨d, hd, hs, hd', hh⟩ := hc F hF ZFSet.sep_subset p hp' fun b hb ↦ by
    obtain ⟨c, hc, hac, hbc⟩ := exists_mem_aleph1In_above ha hb
    obtain ⟨y, hy, hy'⟩ := h0.at_nonempty p hp' c hc
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, h0.at_mono hac hy'⟩, h0.at_mono hbc hy'⟩
  refine ⟨d, hd, hd', fun B hB hpb ↦ ?_, fun _ hy ↦ ZFSet.mem_sep.mp (hs hy)⟩
  obtain ⟨y, hy, hyb⟩ := hh _ (hl.trace _ hB) (ZFSet.mem_inter.mpr ⟨hpb, hl.oldR hp'⟩)
  exact ⟨y, hy, (ZFSet.mem_inter.mp hyb).1⟩

/-- Adherence of the old terminal fibres gives countable witnesses
at every branch of the completion. -/
theorem close_of_lifted_fibres (hsub : V ⊆ W) (ho : aleph1In W = aleph1In V)
    (h0 : A.T.Good V) (hc : A.T.Close V) (h : T.Good W) (hl : A.Lifting T)
    (hs : ∀ D ∈ W, D ⊆ T.X → ∀ p ∈ T.R, T.Adh D p → ∃ a ∈ aleph1In W,
      ∀ y ∈ A.T.X, A.T.At p a y → T.Adh D y) : T.Close W := by
  intro D hD hd p hp hu
  have ha : T.Adh D p := by
    intro B hB hpb
    obtain ⟨b, hb, hb'⟩ := h.small p hp B hB hpb
    obtain ⟨x, hx, hx'⟩ := hu b hb
    exact ⟨x, hx, hb' x (hd hx) hx'⟩
  obtain ⟨a, ha', ht⟩ := hs D hD hd p hp ha
  obtain ⟨d, hm, hc', hh, hf⟩ := old_fibre h0 hc hl hp (ho ▸ ha')
  have hb := h.b_mem
  obtain ⟨e, he, hes, hec, he'⟩ := Space.collect (hsub hm) (HasInjectionIn.mono hc' hsub) hD
    (P := fun y r ↦ T.Adh r y) (by unfold Space.Adh; zfdef) fun y hy ↦ by
      obtain ⟨hy', hat⟩ := hf y hy
      exact countable_at_terminal h hD (h.at_sub (hl.fibre hat)).2.2 (ht y hy' hat)
  refine ⟨e, he, hes, hec, hh.of_dense fun y hy ↦ ?_⟩
  obtain ⟨r, hr, hr'⟩ := he' y hy
  exact hr'.mono hr

end TopologyByExample.Forcing.Tracked.Boundary
