/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsClosures
public import TopologyByExample.Spaces.DiamondRowsSize
public import TopologyByExample.Theorems.CountableBinaryProducts
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Connectedness

/-!
# Covers, point games and density of powers of the diamond rows

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DiamondRows

open Tsaban

namespace MatchedRun

variable (C : MatchedRun)

/-- The finite-coordinate clopen cylinders form a basis in every power. -/
theorem zero (J : Type) : ZeroDimensionalSpace (J → C.Space) := by
  have : ZeroDimensionalSpace C.Space :=
    zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  infer_instance

/-- Every subspace of a countable power is ultraparacompact. -/
theorem ultra {J : Type} [Countable J] (A : Set (J → C.Space)) :
    UltraparacompactSpace A := by
  have := C.power J
  have := C.zero J
  have : ZeroDimensionalSpace A :=
    zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  exact ultra_of_zero_lindelof

/-- A countable power embeds in a topological W-group. -/
theorem wgroup (J : Type) [Countable J] : EmbedsInWGroup (J → C.Space) :=
  PointGames.binary_product (fun _ : J ↦ range C.toRun.x) (by
    rintro _ x ⟨i, rfl⟩
    exact C.toRun.small i)

end MatchedRun

namespace Construction

variable (C : Construction)

/-- Every power of the diamond row space is zero-dimensional. -/
theorem zero (J : Type) : ZeroDimensionalSpace (J → C.Space) :=
  C.matched.zero J

/-- Subspaces of countable powers admit disjoint clopen refinements. -/
theorem ultra {J : Type} [Countable J] (A : Set (J → C.Space)) :
    UltraparacompactSpace A :=
  C.matched.ultra A

/-- The countable powers embed in topological W-groups. -/
theorem wgroup (J : Type) [Countable J] : EmbedsInWGroup (J → C.Space) :=
  C.matched.wgroup J

/-- Projection to any coordinate witnesses nonseparability. -/
theorem not_separable (J : Type) [Nonempty J] : ¬ SeparableSpace (J → C.Space) := by
  intro h
  obtain ⟨j⟩ := ‹Nonempty J›
  obtain ⟨D, hd, hdense⟩ := h.exists_countable_dense
  have : Uncountable C.Space := C.matched.uncountable
  refine not_countable_univ ((C.countable_closure (hd.image (fun x ↦ x j))).mono ?_)
  intro y _
  exact image_closure_subset_closure_image (continuous_apply j)
    (mem_image_of_mem _ (hdense (fun _ ↦ y)))

end Construction

end TopologyByExample.DiamondRows
