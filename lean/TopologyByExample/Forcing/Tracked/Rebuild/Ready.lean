/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.Saturation
public import TopologyByExample.Forcing.Tracked.Completion
import TopologyByExample.Forcing.Tracked.Rebuild.Construction
import TopologyByExample.Forcing.Tracked.BoundaryTransfer
import TopologyByExample.Forcing.Tracked.Boundary.Close
import TopologyByExample.Forcing.Tracked.Good
import TopologyByExample.Forcing.Tracked.Ground
import TopologyByExample.Forcing.Tracked.Avoidance

/-!
# Completing the path space after adding reals

A code on the original base suffices at every stage. When the algebra
condition holds, the reconstructed space has countable witnesses for
adherence to a branch. It also recovers the algebra condition after the
later steps which add no countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y p s i A B C D : ZFSet.{u}}

/-- A labelled table with the original closure properties admits the
required completion in every extension preserving the first uncountable ordinal. -/
theorem boundary_ready (h0 : Splits V H (aleph1In V)) (hr : Labelled V H)
    (hl : Lines V H (aleph1In V)) (ht : (space V H).Good V) (hc : (space V H).Close V) :
    (boundary V H).Ready V := by
  refine ⟨ht.toInternal, exceptions_mem, fun ha hx ↦ ht.at_mono ha hx, ?_⟩
  intro W _ hsub ho hh
  obtain ⟨F, h, g⟩ := exists_extension hsub ho h0 hr
  have hline := g.lines hl
  have hs := g.saturated h0 h hline hh
  have ht' := (h.good hs (hline.track hs h) exists_end).toGood
  have hp := h.persists hs hline
  have lifted := g.lifting h
  have hc' := Boundary.close_of_lifted_fibres hsub ho ht hc ht' lifted
    (g.saturate_old h0 h hline hh)
  have hm : (boundary V H).T.Internal W :=
    ⟨hsub ht.k_mem, hsub ht.x_mem, hsub ht.r_mem, hsub ht.b_mem, hsub ht.tails_mem⟩
  obtain ⟨hk, hs'⟩ := Boundary.cluster_and_restores hm ht' lifted (exceptions_eq ho).symm
    h hline (fun p hP a ha ↦ ht.at_nonempty p hP a (ho ▸ ha)) hh hp
  exact ⟨hk, _, ht', hc', hp, hs'⟩

/-- The initial algebra condition follows from coverage of compact subsets
of the remainder by finite families of rows. -/
theorem boundary_holds (ht : (space V H).Good V) (hc : (space V H).Close V)
    (hcov : ∀ G ∈ V, (space V H).Closed G → G ⊆ branches V → ∃ J ∈ exceptions V, G ⊆ J) :
    (boundary V H).Holds V :=
  Boundary.holds_of_close ht.toInternal ht (Boundary.Lifting.refl ht)
    (fun _ hj ↦ exception_sub hj) hc hcov

end TopologyByExample.Forcing.Tracked
