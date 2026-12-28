/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenApproximation.Approximation

/-!
# Stages of an open map construction

A stage is a homeomorphism preceded by a small motion of the parameter space. An
improvement proceeds by approximating the old graph, removing small matching pieces,
and inserting a new motion that covers a uniform neighbourhood of the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

variable {X : Type} [MetricSpace X]

/-- A motion whose sets are saturated on fibres of a parameter map, with image
displacement bounded by `ε` and covering the `δ`-neighbourhood of the diagonal. -/
structure Spread (G : Changes X) (q : X → X) (B : Set X) (ε δ : ℝ) where
  /-- The motion on parameters. -/
  motion : Motion G B
  /-- The values agree over the same quotient point. -/
  saturated : ∀ x ∈ B, ∀ y ∈ B, q x = q y → motion.value x = motion.value y
  /-- The displacement is small in the quotient. -/
  small : ∀ x ∈ B, ∀ y ∈ motion.value x, dist (q x) (q y) ≤ ε
  /-- All nearby parameter pairs are represented. -/
  near : ∀ x ∈ B, ∀ y ∈ B, dist x y < δ → y ∈ motion.value x

/-- The geometric hypotheses on a class of compact parameter domains. -/
structure Model (X : Type) [MetricSpace X] where
  /-- Allowed homeomorphisms. -/
  changes : Changes X
  /-- Allowed parameter domains. -/
  good : Set X → Prop
  /-- The quotient parameter. -/
  q : X → X
  /-- Parameter domains are compact. -/
  compact : ∀ {B}, good B → IsCompact B
  /-- The quotient is continuous on the allowed domains. -/
  continuous : ∀ {B}, good B → ContinuousOn q B
  /-- The diagonal neighbourhood depends only on the displacement, uniformly in
  the parameter domain. -/
  spread : ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ B, good B → Nonempty (Spread changes q B ε δ)

/-- A stage at the given scale. -/
structure Stage (M : Model X) (n : ℕ) where
  /-- Compact parameter domain. -/
  B : Set X
  /-- The domain is allowed. -/
  good : M.good B
  /-- The current matching of domains. -/
  H : X ≃ₜ X
  /-- The motion preceding the matching. -/
  D : Motion M.changes B
  /-- Saturation in quotient coordinates. -/
  saturated : ∀ x ∈ B, ∀ y ∈ B, M.q x = M.q y → D.value x = D.value y
  /-- Small motion at this stage. -/
  small : ∀ x ∈ B, ∀ y ∈ D.value x, dist (M.q x) (M.q y) ≤ scale n

namespace Stage

variable {M : Model X} {n : ℕ} (P : Stage M n)

/-- The spatial domain. -/
def A := P.H '' P.B

/-- The forward approximation. -/
def f (x : X) := M.q (P.H.symm x)

/-- The approximate inverse family in spatial coordinates. -/
def R : Family P.A P.B := P.D.post P.H (mapsTo_image _ _)

/-- Compactness of the spatial domain. -/
theorem compact : IsCompact P.A := (M.compact P.good).image P.H.continuous

/-- The forward approximation is continuous on its spatial domain. -/
theorem continuous : ContinuousOn P.f P.A := by
  apply (M.continuous P.good).comp P.H.symm.continuous.continuousOn
  rintro _ ⟨y, hy, rfl⟩
  simpa using hy

/-- Every spatial point belongs to some approximate inverse image. -/
theorem total (x) (hx : x ∈ P.A) : ∃ y ∈ P.B, x ∈ P.R.value y := by
  obtain ⟨y, hy, rfl⟩ := hx
  exact ⟨y, hy, mem_image_of_mem _ (P.D.refl _ hy)⟩

/-- The forward error is bounded by the stage scale. -/
theorem error (y) (hy : y ∈ P.B) (x) (hx : x ∈ P.R.value y) :
    dist (P.f x) (M.q y) ≤ scale n := by
  obtain ⟨z, hz, rfl⟩ := hx
  rw [f, Homeomorph.symm_apply_apply, dist_comm]
  exact P.small _ hy _ hz

/-- The inverse relation respects quotient fibres. -/
theorem fibre (x) (hx : x ∈ P.B) (y) (hy : y ∈ P.B) (he : M.q x = M.q y) :
    P.R.value x = P.R.value y :=
  congrArg (fun s ↦ P.H '' s) (P.saturated _ hx _ hy he)

/-- The budget estimates between successive stages. -/
structure Follows (Q : Stage M (n + 1)) : Prop where
  /-- Parameters were removed only. -/
  param : Q.B ⊆ P.B
  /-- A new graph witness belonged to the old inverse relation. -/
  graph : ∀ y ∈ Q.B, Q.H y ∈ P.R.value y
  /-- New witnesses are near old ones. -/
  back : ∀ y ∈ Q.B, ∀ x ∈ Q.R.value y, ∃ z ∈ P.R.value y, dist x z ≤ budget n
  /-- Old witnesses are near new ones at all retained parameters. -/
  forth : ∀ y ∈ Q.B, ∀ x ∈ P.R.value y, ∃ z ∈ Q.R.value y, dist x z ≤ budget n

variable {P} {Q : Stage M (n + 1)}

/-- Spatial domains decrease along the sequence of stages. -/
theorem Follows.spatial (h : P.Follows Q) : Q.A ⊆ P.A := by
  rintro _ ⟨y, hy, rfl⟩
  exact P.R.subset _ (h.param hy) (h.graph _ hy)

/-- The approximate forward maps have controlled motion. -/
theorem Follows.move (h : P.Follows Q) (x) (hx : x ∈ Q.A) :
    dist (P.f x) (Q.f x) ≤ scale n := by
  obtain ⟨y, hy, rfl⟩ := hx
  rw [f, f, Homeomorph.symm_apply_apply]
  exact P.error _ (h.param hy) _ (h.graph _ hy)

/-- A small change in the domain in the graph metric of the given homeomorphism. -/
def DenseGraph (H : X ≃ₜ X) (B C : Set X) (δ : ℝ) : Prop :=
  ∀ y ∈ B, ∃ z ∈ C, dist y z < δ ∧ dist (H y) (H z) < δ

variable (P)

/-- Approximate the motion by a homeomorphism, then allow any sufficiently small
removal from its domain before passing to the next stage. -/
theorem prepare :
    ∃ (k : X ≃ₜ X) (τ : ℝ), M.changes.accepts k ∧ (∀ x, x ∉ interior P.B → k x = x) ∧
      0 < τ ∧ ∀ C, M.good C → C ⊆ P.B → DenseGraph (k.trans P.H) P.B C τ →
        ∃ Q : Stage M (n + 1), Q.B = C ∧ Q.H = k.trans P.H ∧ P.Follows Q := by
  have hc := M.compact P.good
  obtain ⟨η, hη, hv⟩ := P.R.uniform P.compact hc M.q (M.continuous P.good) P.fibre (budget_pos n)
  obtain ⟨δ, hδ, hs⟩ := M.spread _ (lt_min hη (scale_pos (n + 1)))
  let τ := min δ (budget n) / 2
  have hτ : 0 < τ := half_pos (lt_min hδ (budget_pos n))
  obtain ⟨k, hk, hfix, hk', hhit⟩ := P.D.approximate hc P.H
    (show MapsTo P.H P.B P.A from mapsTo_image _ _) P.compact hτ
  refine ⟨k, τ, hk, hfix, hτ, ?_⟩
  intro C hC hsub hd
  obtain ⟨D⟩ := hs C hC
  let Q : Stage M (n + 1) :=
    ⟨C, hC, k.trans P.H, D.motion, D.saturated, fun _ hy _ hz ↦
      (D.small _ hy _ hz).trans (min_le_right _ _)⟩
  have hgraph (y) (hy : y ∈ C) : Q.H y ∈ P.R.value y :=
    mem_image_of_mem _ (hk' y (hsub hy))
  refine ⟨Q, rfl, rfl, ⟨hsub, hgraph, ?_, ?_⟩⟩
  · intro y hy x hx
    obtain ⟨z, hz, rfl⟩ := hx
    have hzc : z ∈ C := D.motion.subset _ hy hz
    have hv' : dist (M.q z) (M.q y) ≤ η :=
      (dist_comm _ _).trans_le ((D.small y hy z hz).trans (min_le_left _ _))
    obtain ⟨a, ha, hd'⟩ := hv z (hsub hzc) y (hsub hy) hv' _ (hgraph z hzc)
    exact ⟨a, ha, hd'.le⟩
  · intro y hy x hx
    obtain ⟨v, hv', hyv, hxv⟩ := hhit y (hsub hy) x hx
    obtain ⟨z, hz, hvz, hvz'⟩ := hd v hv'
    have hτ' : τ + τ = min δ (budget n) := add_halves _
    have h₁ := (dist_triangle y v z).trans_lt (add_lt_add hyv hvz)
    have h₂ := (dist_triangle x (Q.H v) (Q.H z)).trans_lt (add_lt_add hxv hvz')
    rw [hτ'] at h₁ h₂
    exact ⟨Q.H z, mem_image_of_mem _ (D.near y hy z hz (h₁.trans_le (min_le_left _ _))),
      h₂.le.trans (min_le_right _ _)⟩

end Stage

end TopologyByExample.OpenApproximation
