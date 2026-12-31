/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Period
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Transporting small changes between orbit patches

Small isotopies in the initial coordinates may be transported to
separate images of the patch. Only one correction can act at a
given step of a short orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] {U V : Set X} {F G H : Isotopy X} {ε δ : ℝ}

theorem Small.bound (h : Small F U ε) (hd : ε ≤ δ) : Small F U δ :=
  ⟨h.support, fun t x ↦ (h.near t x).trans_le hd⟩

theorem Small.trans (h : Small F U ε) (h' : Small G U δ) : Small (F.trans G) U (ε + δ) := by
  refine ⟨Isotopy.trans_mem_supportedIn h.support h'.support, fun t x ↦ ?_⟩
  rw [add_comm]
  exact (dist_triangle (G.map t (F.map t x)) (F.map t x) x).trans_lt
    (add_lt_add (h'.near _ _) (h.near _ _))

theorem Small.double (h : Small F U (δ / 2)) (h' : Small G U (δ / 2)) :
    Small (F.inverse.trans G) U δ :=
  (h.inverse.trans h').bound (add_halves _).le

theorem carry [CompactSpace X] (g : X ≃ₜ X) (hε : 0 < ε) :
    ∃ δ > 0, ∀ ⦃F : Isotopy X⦄ ⦃V : Set X⦄, Small F V δ →
      Small (F.conjugate g) (g '' V) ε := by
  obtain ⟨δ, hd, hm⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous g.continuous) ε hε
  refine ⟨δ, hd, fun F V h ↦ ⟨?_, ?_⟩⟩
  · rintro t y hy
    obtain ⟨x, rfl⟩ := g.surjective y
    change g (F.map t (g.symm (g x))) = g x
    rw [g.symm_apply_apply, h.support t x (fun h ↦ hy (mem_image_of_mem _ h))]
  intro t y
  obtain ⟨x, rfl⟩ := g.surjective y
  change dist (g (F.map t (g.symm (g x)))) (g x) < ε
  rw [g.symm_apply_apply]
  exact hm (h.near t x)

variable {g : X ≃ₜ X} {i j k : ℕ}

/-- A finite list of pairwise disjoint images of the open patch. -/
def Tower (g : X ≃ₜ X) (V : Set X) (k : ℕ) : Prop :=
  ∀ a ≤ k, ∀ b ≤ k, a ≠ b → Disjoint ((g ^ a) '' V) ((g ^ b) '' V)

theorem Tower.other (h : Tower g V k) {a b : ℕ} (ha : a ≤ k) (hb : b ≤ k) (hne : a ≠ b)
    (hf : F ∈ Isotopy.supportedIn ((g ^ a) '' V)) {x : X} (hx : x ∈ V) :
    F.map 1 ((g ^ b) x) = (g ^ b) x :=
  hf _ _ (fun hm ↦ disjoint_left.mp (h a ha b hb hne) hm (mem_image_of_mem _ hx))

theorem conjugate_apply (F : Isotopy X) (g : X ≃ₜ X) (x : X) :
    (F.conjugate g).map 1 (g x) = g (F.map 1 x) := by
  change g (F.map 1 (g.symm (g x))) = _
  rw [g.symm_apply_apply]

end TopologyByExample.FixedPointIndex.PlaneReturns
