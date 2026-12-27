/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Charts

/-!
# Lifting a closed substructure through the smaller presentation

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr

variable {T : Type} [LinearOrder T] {M N : Frame T} {D : ℕ → Query}
    {p : List T} {b : T} {H K : Set T}

theorem Witnesses.inter_span (h : Witnesses (chart M D p b) K) (hs : K ⊆ Iio b) :
    span M D p K ∩ Iio b = K := by
  apply le_antisymm
  · rintro x ⟨⟨a, v, hv, ha⟩, hx⟩
    obtain ⟨j, hj⟩ := chart_test M D p b (input.join a) .equal
    have he (y) : (chart M D p b).rel j (y :: v) ↔ y = x := by
      have h' : input.Computes M D p [y] [y] := ⟨rfl, rfl⟩
      rw [hj]
      exact (Check.equal.computed (h'.join ha)).trans (Query.eval_equal M y x)
    obtain ⟨y, hy, h'⟩ := h.one (j := j) (inside_nil _) hx hv ((he x).mpr rfl)
    exact (he y).mp h' ▸ hy
  · exact subset_inter subset_span hs

variable [WellFoundedLT T]

theorem Covers.relative (h : Covers M D p b) (hd : Tests D) (hs : K ⊆ Iio b)
    (hw : Witnesses (chart M D p b) K) :
    Relative ((chart M D p b).on K) (M.on (span M D p K)) p (span M D p K) := by
  let H := span M D p K
  have he : H ∩ Iio b = K := hw.inter_span hs
  have hi : H ⊆ M.carrier := span_sub h.params (hs.trans h.sub)
  have hc : ClosedFor M D H := span_closed h.params (hs.trans h.sub)
  have hp : Inside H p := param_span
  refine ⟨Subset.rfl, subset_span, rfl, ?_, ?_⟩
  · intro A v x hv hx hx'
    have hb : (fun _ : A ↦ b) ∈ v := hv (List.mem_map_of_mem h.bound)
    exact (read_lt hx hb).congr fun i ↦ by
      change x i < b ↔ x i ∈ K
      rw [← he]
      exact (and_iff_right (hx' i)).symm
  · intro j A v w hv hw hi'
    apply (Check.read_params (D := D) (M := M.on H) (enumeration j).1
      (enumeration j).2 hv hw hp hi').congr
    exact fun i ↦ (Check.restrict _ hc hd hi hp (hi' i)).symm

theorem Covers.earlier (h : Covers M D p b) (hd : Tests D) (hs : K ⊆ Iio b)
    (hw : Witnesses (chart M D p b) K) {R : Ground T}
    (he : Earlier R (M.on (span M D p K))) : Earlier R ((chart M D p b).on K) :=
  he.relative (h.relative hd hs hw) param_span

end TopologyByExample.Approachability
