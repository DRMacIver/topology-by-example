/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Grid
public import TopologyByExample.Spaces.CarpetPolygon.Quotient
public import TopologyByExample.Theorems.OpenApproximation.OpenLimit
import Mathlib.Tactic.Linarith

/-!
# The open approximation model for perforated square annuli

First saturate the outer rim by tangential motions in a narrow collar. Follow this
by a uniform neighbourhood of the diagonal. The resulting motion has equal values
along the collapsed rim and gives the required displacement control in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

open OpenApproximation

/-- A square annulus with finitely many additional disjoint square holes. -/
def Good (B : Set P) : Prop :=
  ∃ I : Set Square, I.Finite ∧ centre ∈ I ∧ Configuration outer I ∧ B = domain outer I

variable {B : Set P} {D : Square}

theorem initial_good : Good annulus :=
  ⟨{centre}, finite_singleton _, mem_singleton _, initially, rfl⟩

theorem Good.compact (h : Good B) : IsCompact B := by
  obtain ⟨I, _, _, _, rfl⟩ := h
  exact compact_domain _ _

theorem Good.subset (h : Good B) : B ⊆ annulus := by
  obtain ⟨I, _, hc, _, rfl⟩ := h
  exact domain_anti (singleton_subset_iff.mpr hc)

theorem Good.remove (h : Good B) (hd : D.disk ⊆ interior B) : Good (B \ D.hole) := by
  obtain ⟨I, hf, hc, H, rfl⟩ := h
  exact ⟨insert D I, hf.insert _, mem_insert_of_mem _ hc, H.insert hd,
    (domain_insert _ _ _).symm⟩

private theorem collar {ε : ℝ} (hε : 0 < ε) :
    ∃ U : Set P, IsOpen U ∧ outer.rim ⊆ U ∧
      ∀ x ∈ U, ∀ y ∈ U, dist (q x) (q y) ≤ ε / 2 := by
  let V := q ⁻¹' ball o (ε / 4)
  refine ⟨interior V, isOpen_interior, ?_, ?_⟩
  · intro x hx
    have hf := q_continuousAt (off_centre (initially.outer hx))
    exact mem_interior_iff_mem_nhds.mpr (hf.preimage_mem_nhds
      (by rw [q_outer hx]; exact ball_mem_nhds _ (by linarith)))
  · intro x hx y hy
    have h₁ : dist (q x) o < ε / 4 := interior_subset hx
    have h₂ : dist (q y) o < ε / 4 := interior_subset hy
    linarith [dist_triangle (q x) o (q y), dist_comm (q y) o]

/-- The same parameter radius works for every placement of finitely many holes. -/
theorem spread (ε : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ B, Good B → Nonempty (Spread changes q B ε δ) := by
  obtain ⟨U, hu, hs, hd⟩ := collar hε
  obtain ⟨η, hη, hv⟩ := Metric.uniformContinuousOn_iff_le.mp
    (initial_good.compact.uniformContinuousOn_of_continuous q_continuous) _ (half_pos hε)
  have hδ : 0 < η / 13824 := by positivity
  refine ⟨_, hδ, ?_⟩
  rintro _ ⟨I, hf, hc, H, rfl⟩
  have hb := compact_domain outer I
  have he : domain outer I ⊆ annulus := domain_anti (singleton_subset_iff.mpr hc)
  obtain ⟨L, hl, hl'⟩ := H.tangent_saturation hf hu hs
  obtain ⟨R, hr, hr'⟩ := H.uniform hf hδ
  refine ⟨⟨L.trans R hb, ?_, ?_, ?_⟩⟩
  · intro x hx y hy h
    rcases q_fibre (he hx) (he hy) h with rfl | ⟨hx', hy'⟩
    · rfl
    exact congrArg (fun K ↦ {z | ∃ w ∈ K, z ∈ R.value w})
      ((hl' x hx').trans (hl' y hy').symm)
  · rintro x hx z ⟨y, hy, hz⟩
    have hy' := L.subset _ hx hy
    have h₁ : dist (q x) (q y) ≤ ε / 2 := by
      rcases hl _ hx _ hy with rfl | ⟨hxU, hyU⟩
      · rw [dist_self]
        exact (half_pos hε).le
      exact hd _ hxU _ hyU
    have h₂ := hv _ (he hy') _ (he (R.subset _ hy' hz))
      (by linarith [hr _ hy' _ hz])
    linarith [dist_triangle (q x) (q y) (q z)]
  · intro x hx y hy h
    exact ⟨x, L.refl x hx, hr' x hx y hy h⟩

/-- The plane model using the radial quotient of a perforated annulus. -/
def model : Model P where
  changes := changes
  good := Good
  q := q
  compact := Good.compact
  continuous h := q_continuous.mono h.subset
  spread := spread

/-- The full initial relation, with arbitrarily separated endpoints up to the
diameter of the unit square. -/
theorem start : ∃ A : Stage model 0, A.B = annulus ∧ A.H = Homeomorph.refl P ∧
    ∀ y ∈ A.B, ∃ u ∈ A.R.value y, ∃ v ∈ A.R.value y, 1 / 8 < dist u v := by
  obtain ⟨L, h⟩ := initially.full (finite_singleton _)
  have hs (x) (hx : x ∈ annulus) (y) (hy : y ∈ annulus) (_ : q x = q y) :
      L.value x = L.value y := (h x hx).trans (h y hy).symm
  have hd (x) (hx : x ∈ annulus) (y) (hy : y ∈ L.value x) : dist (q x) (q y) ≤ scale 0 := by
    have h' := outer.diameter (q_maps hx) (q_maps (L.subset _ hx hy))
    norm_num [outer, scale] at h' ⊢
    exact h'
  refine ⟨⟨annulus, initial_good, Homeomorph.refl _, L, hs, hd⟩, rfl, rfl, ?_⟩
  intro y hy
  have h₀ : (0 : P) ∈ L.value y := by rw [h y hy]; exact initially.outer corner_zero
  have h₁ : (1 : P) ∈ L.value y := by rw [h y hy]; exact initially.outer corner_one
  exact ⟨0, ⟨0, h₀, rfl⟩, 1, ⟨1, h₁, rfl⟩, by norm_num [dist_eq_max]⟩

end TopologyByExample.CarpetPolygon
