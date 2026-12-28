/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Native
public import TopologyByExample.Spaces.CarpetPlane.Germs
public import TopologyByExample.Theorems.OpenApproximation.Scheme

/-!
# Quantitative stages of the auxiliary matching

The ambient diameters of unallocated holes decrease geometrically. One step has a
summable forward displacement bound. The change of inverse coordinates is measured
by a walk among the unallocated native holes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

/-- A finite allocation and its current plane homeomorphism. -/
structure Level (M : Set P) (n : ℕ) extends Native M where
  /-- The change from native to ambient coordinates. -/
  H : P ≃ₜ P
  regular : Regular H
  small : toNative.Small H (OpenApproximation.scale n)

variable {M : Set P} {n : ℕ}

namespace Level

/-- The current ambient domain. -/
def image (A : Level M n) : Set P := A.H '' A.base

/-- Allocate one additional square, freezing the earlier matches. -/
structure Progress (A : Level M n) (B : Level M (n + 1)) (D : Square) : Prop where
  chosen : D ∈ A.todo
  allocated : B.I = insert D A.I
  fixed : ∀ x, x ∉ A.region → B.H x = A.H x
  close : ∀ x, dist (A.H x) (B.H x) ≤ 12 * OpenApproximation.scale n
  inverse : ∀ x, Walk A.todo (A.H.symm x) (B.H.symm x)

variable {A : Level M n} {B : Level M (n + 1)} {D : Square}

theorem Progress.mono (h : A.Progress B D) : A.I ⊆ B.I := by
  rw [h.allocated]
  exact subset_insert _ _

theorem Progress.domain (h : A.Progress B D) : B.base = A.base \ D.hole := by
  change CarpetPolygon.domain outer B.I = CarpetPolygon.domain outer A.I \ _
  rw [h.allocated, domain_insert]

theorem Progress.old (h : A.Progress B D) : B.H '' A.base = A.image := by
  have hs : Supported A.base (B.H.trans A.H.symm) := by
    intro x hx
    exact (congrArg A.H.symm (h.fixed x (fun hn ↦ hx (A.region_subset hn)))).trans
      (A.H.symm_apply_apply x)
  have he := congrArg (fun s ↦ A.H '' s) hs.invariant
  rw [image, ← he, ← image_comp]
  congr 1
  funext z
  simp

theorem Progress.updated (h : A.Progress B D) : B.image = A.image \ B.H '' D.hole := by
  rw [image, h.domain, Set.image_sdiff B.H.injective, h.old]

theorem interior_image (A : Level M n) : interior A.image = A.H '' interior A.base :=
  (A.H.image_interior _).symm

/-- A level-zero change may be any regular homeomorphism preserving the outer
square. -/
def initial (A : Native M) (H : P ≃ₜ P) (hr : Regular H) (hm : MapsTo H outer.disk outer.disk) :
    Level M 0 where
  toNative := A
  H := H
  regular := hr
  small := by
    intro D hd x hx y hy
    have h (z) (hz : z ∈ D.disk) : H z ∈ outer.disk :=
      hm (A.subset (A.region_subset (A.free hd hz)))
    have hv := outer.diameter (h _ hx) (h _ hy)
    norm_num [outer, OpenApproximation.scale] at hv ⊢
    exact hv

end Level

end TopologyByExample.CarpetMatching
