/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.LiftHull

/-!
# Transporting the smaller presentation through a collapse

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr

variable {T : Type} [LinearOrder T] {M N : Frame T} {D : ℕ → Query}
    {p : List T} {b : T} {H K : Set T}

variable [WellFoundedLT T] {π : T → T}

theorem Copy.covers (g : Copy π (M.on H) N) (hd : Tests D)
    (hs : H ⊆ M.carrier) (hp : Inside M.carrier p) (hb : b ∈ p)
    (hk : K ⊆ M.carrier) (he : H = span M D p K) (hi : H ∩ Iio b = K) :
    Covers N D (p.map π) (π b) := by
  have hh : Inside H p := he.symm ▸ param_span
  have ho := g.order.below (hh b hb)
  change Compression π (H ∩ Iio b) (Iio (π b)) at ho
  rw [hi] at ho
  refine ⟨hh.map g.order.maps, List.mem_map_of_mem hb, ?_,
    g.generates he hs hd hp hk ho.maps⟩
  exact fun _ hl ↦ g.order.lower (le_of_lt hl) (g.order.maps (hh b hb))

theorem Covers.copy (h : Covers M D p b) (hd : Tests D)
    (hs : K ⊆ Iio b) (hw : Witnesses (chart M D p b) K)
    (hl : ∀ c, M.label c ∈ K) (g : Copy π (M.on (span M D p K)) N) :
    Covers N D (p.map π) (π b) ∧
      Copy π ((chart M D p b).on K) (chart N D (p.map π) (π b)) := by
  have he := hw.inter_span hs
  have hm := hs.trans h.sub
  have hu := span_sub (D := D) h.params hm
  have hp : Inside (span M D p K) p := param_span
  have hc : ClosedFor M D (span M D p K) := span_closed h.params hm
  have ht := g.order.below (hp _ h.bound)
  change Compression π (span M D p K ∩ Iio b) _ at ht
  rw [he] at ht
  refine ⟨g.covers hd hu h.params h.bound hm rfl he, ht, hl, g.label, ?_⟩
  intro j v hv
  have hv' : Inside (span M D p K) v := hv.mono subset_span
  let a := (enumeration j).1
  let c := (enumeration j).2
  exact (c.restrict (a := a) hc hd hu hp hv').trans (c.pull_copy g hp hv')

end TopologyByExample.Approachability
