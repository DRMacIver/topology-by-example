/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Codes
public import TopologyByExample.OpenProblems.Resolved.TallLevels.Reach
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A cut reflecting the codes

Find a cut δ of large cofinality so that any code involving
only points below δ that occurs in the given family already
occurs on a support contained in δ, at an index below δ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace Params

variable (c : Params M) {F x y r : ZFSet.{u}}

/-- At y every code at x which occurs anywhere in F is already represented. -/
def Reflects (F x y : ZFSet.{u}) : Prop :=
  ∀ r ∈ M, c.Code x r → c.Hit F r c.K → c.Hit F r y

theorem reflects_def (hf : F ∈ M) : Definable2 M (c.Reflects F) := by
  have hc := c.code_def
  have hd := c.hit_def hf
  have hk := c.km
  unfold Reflects
  zfdef [hc, hd]

theorem reflection_step (hg : GCHIn M) (hf : F ∈ M)
    (hc : ∀ i ∈ c.K, apply F i ∈ c.pool) (hx : x ∈ c.K) :
    ∃ y ∈ c.K, x ∈ y ∧ c.Reflects F x y := by
  have hd := c.hit_def hf
  have hk := c.km
  obtain ⟨b, hb, hh⟩ := MillerReflect.regular_bound c.km c.kr c.wk
    (c.codes_mem (c.kmem hx)) (c.codes_size hg hx)
    (P := fun r y ↦ c.Hit F r c.K → c.Hit F r y) (by zfdef [hd]) (by
      intro r _
      by_cases h : c.Hit F r c.K
      case neg => exact ⟨_, hx, fun e ↦ (h e).elim⟩
      obtain ⟨i, hi, hs, he⟩ := h
      obtain ⟨d, hd, ht⟩ := exists_bound_lt_of_regular c.km c.kr c.ok
        (dom_mem (c.obj (hc i hi))) hs ⟨_, c.dk, c.size (hc i hi)⟩
      obtain ⟨y, hy, hiy, hdy⟩ := c.above_two hi hd
      exact ⟨y, hy, fun _ ↦ ⟨i, hiy, fun z hz ↦
        (c.ord.mem hy).subset_of_mem hdy (ht z hz), he⟩⟩)
  obtain ⟨y, hy, he, ht⟩ := c.above_two hx hb
  refine ⟨y, hy, he, fun r _ h hr ↦ ?_⟩
  obtain ⟨z, hz, hh'⟩ := hh r ((c.mem_codes (c.kmem hx)).mpr h)
  exact c.hit_mono (hh' hr) ((c.ord.mem hb).subset_of_mem hz |>.trans
    ((c.ord.mem hy).subset_of_mem ht))

theorem reflection (hg : GCHIn M) (hf : F ∈ M) (hc : ∀ i ∈ c.K, apply F i ∈ c.pool) :
    ∃ δ ∈ c.K, ∃ x ∈ δ, dom (apply F δ) ∩ δ ⊆ x ∧ c.Reflects F x δ := by
  obtain ⟨δ, hδ, hlim, hb, h⟩ := MillerReflect.exists_regular_closure c.wr c.dw c.km c.kr
    c.wm c.limW c.wk (c.reflects_def hf) (fun _ hx ↦ c.reflection_step hg hf hc hx)
    fun _ _ _ _ _ hz hyz he r hr h hr' ↦
      c.hit_mono (he r hr h hr') ((c.ord.mem hz).subset_of_mem hyz)
  have hm := dom_mem (c.obj (hc δ hδ))
  have hk := inter_mem hm (c.kmem hδ)
  obtain ⟨b, hb, he⟩ := hb _ hk
    (c.small_sub hk hm (fun _ h ↦ (mem_inter.mp h).1) (c.size (hc δ hδ)))
    (fun _ h ↦ (mem_inter.mp h).2)
  obtain ⟨x, hx, hbx, hu⟩ := h _ hb
  exact ⟨δ, hδ, x, hx, he.trans ((hlim.1.mem hx).subset_of_mem hbx), hu⟩

end Params

end TopologyByExample.Forcing.TallOrder
