/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetOpen.Realize

/-!
# Stabilization at the allocated boundaries

A new coordinate change fixes every point outside the old interior. In particular,
once a point on the annulus side lies outside the interior, its assigned inverse
coordinate never changes. Its limiting image is exactly the radial quotient of
that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetOpen

open Metric CarpetPlane CarpetPolygon CarpetHoles CarpetMatching OpenApproximation

namespace Sequence

variable (C : Sequence)

variable {n m : ℕ} {x : P}

theorem source_anti (h : n ≤ m) : (C.pair m).stage.A ⊆ (C.pair n).stage.A :=
  C.chain.scheme.anti_A h

theorem freeze_step (hx : x ∉ interior (C.pair n).stage.A) :
    (C.pair (n + 1)).stage.H.symm x = (C.pair n).stage.H.symm x := by
  obtain ⟨k, hk, he⟩ := (C.next n).adjust
  have hn : (C.pair n).stage.H.symm x ∉ interior (C.pair n).stage.B := by
    intro h
    apply hx
    rw [Stage.A, ← Homeomorph.image_interior]
    exact ⟨_, h, Homeomorph.apply_symm_apply _ _⟩
  rw [he]
  exact hk.symm _ hn

theorem frozen (hx : x ∉ interior (C.pair n).stage.A) (hm : n ≤ m) :
    (C.pair m).stage.H.symm x = (C.pair n).stage.H.symm x := by
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    have hn : x ∉ interior (C.pair m).stage.A :=
      fun h ↦ hx (interior_mono (C.source_anti hm) h)
    exact (C.freeze_step hn).trans ih

theorem in_annulus (x : C.source) (n : ℕ) : (C.pair n).stage.H.symm x.val ∈ annulus := by
  obtain ⟨y, hy, he⟩ := mem_iInter.mp x.property n
  rw [← he, Homeomorph.symm_apply_apply]
  exact (C.good n).subset hy

/-- Whenever a coordinate has frozen, the limiting map takes exactly its
prescribed value there. -/
def Stable (f : C.source → C.target) : Prop :=
  ∀ (x : C.source) (n : ℕ), x.val ∉ interior (C.pair n).stage.A →
    (f x).val = CarpetPolygon.q ((C.pair n).stage.H.symm x.val)

theorem limiting :
    ∃ f : C.source → C.target, Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
      (∀ y, (f ⁻¹' {y}).Nontrivial) ∧ C.Stable f := by
  obtain ⟨f, hc, ho, hs, hn, he⟩ := C.chain.open_limit C.initial.large
  refine ⟨f, hc, ho, hs, hn, ?_⟩
  intro x n hx
  apply he
  exact (eventually_ge_atTop n).mono fun m hm ↦ congrArg CarpetPolygon.q (C.frozen hx hm)

variable {C} {f : C.source → C.target}

theorem Stable.outer_value (hf : C.Stable f) {x : carpet} (hx : x.val ∈ outer.rim) :
    (f (C.α x)).val = o := by
  have hn : (C.α x).val ∉ interior (C.pair 0).stage.A := by
    rw [Stage.A, C.initial.map, C.initial.base, C.alpha_outer hx]
    have he : (Homeomorph.refl P) '' annulus = annulus := image_id _
    rw [he, interior_annulus]
    exact fun h ↦ h.2.ne hx
  rw [hf _ 0 hn, C.initial.map, C.alpha_outer hx]
  exact q_outer hx

/-- Two distinct peripheral points can share an image only at the centre of the
quotient square. -/
theorem Stable.separate (hf : C.Stable f) {x y : carpet}
    (hx : peripheral x.val) (hy : peripheral y.val)
    (he : f (C.α x) = f (C.α y)) (hne : (f (C.α x)).val ≠ o) : x = y := by
  obtain ⟨n, hn, hm⟩ := ((C.alpha_frozen hx).and (C.alpha_frozen hy)).exists
  have h : CarpetPolygon.q ((C.pair n).stage.H.symm (C.α x).val) =
      CarpetPolygon.q ((C.pair n).stage.H.symm (C.α y).val) := by
    rw [← hf _ n hn, ← hf _ n hm, he]
  rcases q_fibre (C.in_annulus _ n) (C.in_annulus _ n) h with hv | hv
  · exact C.α.injective (Subtype.ext ((C.pair n).stage.H.symm.injective hv))
  exact (hne ((hf _ n hn).trans (q_outer hv.1))).elim

end Sequence

end TopologyByExample.CarpetOpen
