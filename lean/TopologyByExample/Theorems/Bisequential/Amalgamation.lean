/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Requests

/-!
# Amalgamating the compact-set constraints

Above the cut, the open covers provide a test pattern. We transfer
this pattern into the compact sets, within the scope of the cut.
The recorded witness can then be combined with the entire upper part
of the old condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

namespace Setup

variable {X : Type u} [TopologicalSpace X] {D : Setup X}

open Code

theorem compatible_record {M : D.Support} {p : D.Chain} {E : Set D.Chain}
    (hm : M ∈ p.val) (hp : p ∈ E) (hr : Records M E) :
    ∃ s ∈ E, s.atoms ⊆ M.val ∧ Compatible p s := by
  obtain ⟨e, B, hlist, hB⟩ := p.list_compacts M hm
  obtain ⟨L, hs, hL⟩ := (p.high M).order_requests e p.depth
  let P := accepts E (p.low M) e p.depth
  have hlow := p.low_mem M hm
  have hP : rule P ∈ M.val := hr.rule_mem hlow
  have ha (a : Request X) (h : a ∈ L) : Pattern.Ready D.q P a.target a.scope := by
    obtain ⟨N, hn, c, -, n, -, rfl⟩ := (hL a).mp h
    exact N.ready_U (p.high_mem M hm hn hP) n
  have hb (a : Request X) (_h : a ∈ L) : Pattern.Ready D.q P (B a.colour) M.pts := by
    obtain ⟨N, hn, he⟩ := hB a.colour
    rw [he]
    exact M.ready_K (p.high_mem M hm hn) hP
  have h (w) (hw : ∀ a ∈ L, (column w a.colour ∩ a.target).Nonempty) : P w := by
    refine ⟨p, hp, p.endExt_low M, ?_⟩
    intro N hn hnot c hc n hnd
    have hN : N ∈ (p.high M).val :=
      ⟨hn, le_of_not_gt fun hl ↦ hnot ⟨hn, hl⟩⟩
    exact hw _ ((hL (Chain.ask N c n)).mpr ⟨N, hN, c, hc, n, hnd, rfl⟩)
  obtain ⟨w, hw, hscope, hsub⟩ := Pattern.transfer D.q P L B M.pts hs ha hb h
  obtain ⟨s, he, hs', hcodes⟩ := hr.realization hlow hscope hw
  refine ⟨s, he, hcodes, p.compatible M hm s hs'.1 hcodes ?_⟩
  intro A hA hn N hN n hk hcover
  obtain ⟨c, hc, heq⟩ := hlist N hN
  obtain ⟨x, hx, hnot⟩ := hs'.2 A hA hn c hc n hk
  exact hnot (hcover (heq ▸ hsub c hx))

end Setup

end TopologyByExample.Bisequential
