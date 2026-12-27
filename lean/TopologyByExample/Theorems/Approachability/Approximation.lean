/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Extraction

/-!
# Approachability at a cut closed under decoding

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr CantorColouring Cardinal Order

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {M : Frame T} {D : ℕ → Query} {a : L}
    {p : List T} {r : Reading T L} {e : Sketch}

/-- Countable pieces of the selected ladder can be covered using bounded
graphs. Their images have size at most that of the chosen input set, even
when many keys name the same output. -/
theorem Generated.approached (h : Generated R s) {μ : Cardinal} {F : Set L → L}
    {V : ℕ → Set (List T)} (hr : Ready R s μ F V) (hc : ℵ₀ < cof (Iio s.top)) :
    Approached μ F s.top := by
  obtain ⟨M, D, p, hg, ha, hp, ht⟩ := h
  obtain ⟨r, e, n, hh, he, hl⟩ := ht.one hc hg hp hr.inputs
  obtain ⟨S, hs, hu⟩ := hh.cofinal_bounds hc hg hp hl
  refine ⟨S, hs, Or.inr fun W hw hn ↦ ?_⟩
  obtain ⟨c, hm, hbc, hi, hwc⟩ := hu W hw hn
  obtain ⟨d, hd, hdt, hwd⟩ := countable_bound hc hr.start (hw.trans hs.1) hn
  let P := encoded M D p r e s d c
  let U := extract s d e.arity (V n) P
  have hv : U ⊆ outputs M D p r e (V n) (Iic c) := extract_subset
  refine ⟨U, (subset_inter hwc hwd).trans (subset_extract (hr.onto d hd hdt)),
    ?_, hr.closed d hd hdt n e.arity P (hh.graphCode hg ha hr.keys hd hdt hm hbc hi he)⟩
  have hb : Iic c ⊆ M.carrier := fun _ hx ↦ hg.lower hx hm
  exact ((mk_le_mk_of_subset hv).trans (hh.outputs_size hb)).trans_lt (hr.small n)

end TopologyByExample.Approachability
