/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.LowerCylinder
import TopologyByExample.OpenProblems.Resolved.IndependentChoice
import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.Real.Cardinality
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A homogeneous core-compact space without compact neighbourhoods

The base and the linear order are the real line, and the fibre over `y` is `θ y + ℚ` for an
additive function `θ`. Then the translations by points of the cylinder are homeomorphisms. The
function `θ` is chosen on a linearly independent set over the rational numbers in such a way that
the fibres avoid all coded functions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoreCompactCylinders

open FrontierMined LowerCylinder

private def fibre (θ : ℝ →ₗ[ℚ] ℝ) (y : ℝ) : Set ℝ := {t | ∃ q : ℚ, t = θ y + q}

private theorem fibre_dense (θ : ℝ →ₗ[ℚ] ℝ) (y a b : ℝ) (h : a < b) :
    ∃ t ∈ fibre θ y, a ≤ t ∧ t < b := by
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn (sub_lt_sub_right h (θ y))
  exact ⟨_, ⟨q, rfl⟩, by linarith, by linarith⟩

private def translate (θ : ℝ →ₗ[ℚ] ℝ) (a : ℝ) (q : ℚ) (p : Cyl (fibre θ)) : Cyl (fibre θ) :=
  ⟨p.fst + a, p.snd + (θ a + q), by
    obtain ⟨r, hr⟩ := p.mem
    exact ⟨r + q, by rw [hr, map_add]; push_cast; ring⟩⟩

private theorem continuous_translate (θ : ℝ →ₗ[ℚ] ℝ) (a : ℝ) (q : ℚ) :
    Continuous (translate θ a q) := by
  refine continuous_def.mpr fun U hU p hp ↦ ?_
  obtain ⟨O, hO, hpO, c, hc, h⟩ := hU _ hp
  refine ⟨(· + a) ⁻¹' O, hO.preimage (by fun_prop), hpO, c - (θ a + q),
    lt_sub_iff_add_lt.mpr hc, fun r hr ↦ h ⟨hr.1, lt_sub_iff_add_lt.mp hr.2⟩⟩

private theorem Cyl.ext' {D : ℝ → Set ℝ} {p q : Cyl D} (h1 : p.fst = q.fst)
    (h2 : p.snd = q.snd) : p = q := by
  cases p
  cases q
  cases h1
  cases h2
  rfl

private theorem homogeneous (θ : ℝ →ₗ[ℚ] ℝ) :
    TopologyByExample.HomogeneousSpace (Cyl (fibre θ)) where
  out x y := by
    obtain ⟨r, hr⟩ := x.mem
    obtain ⟨s, hs⟩ := y.mem
    refine ⟨⟨⟨translate θ (y.fst - x.fst) (s - r), translate θ (x.fst - y.fst) (r - s),
      fun p ↦ Cyl.ext' ?_ ?_, fun p ↦ Cyl.ext' ?_ ?_⟩, continuous_translate _ _ _,
      continuous_translate _ _ _⟩, Cyl.ext' ?_ ?_⟩
    · simp only [translate]
      ring
    · simp only [translate, map_sub]
      push_cast
      ring
    · simp only [translate]
      ring
    · simp only [translate, map_sub]
      push_cast
      ring
    · change x.fst + (y.fst - x.fst) = y.fst
      ring
    · change x.snd + (θ (y.fst - x.fst) + ((s - r : ℚ) : ℝ)) = y.snd
      rw [hr, hs, map_sub]
      push_cast
      ring

private theorem exists_theta {R : Type} (hR : #R ≤ 𝔠) (S : R → Set ℝ) (hS : ∀ r, #(S r) = 𝔠)
    (κ : R → ℝ → ℝ) : ∃ θ : ℝ →ₗ[ℚ] ℝ, ∀ r, ∃ y ∈ S r, θ y = κ r y + √2 := by
  have he (r : R) : Nonempty (ℝ ≃ S r) := Cardinal.eq.mp (mk_real.trans (hS r).symm)
  let e (r : R) : ℝ ≃ S r := (he r).some
  obtain ⟨J, r, z, hr, hli, -⟩ :=
    SharpGraphs.exists_independent_choice (F := ℚ) (K := Unit) (T := ℝ)
    (V := fun _ ↦ ℝ) (A := fun _ ↦ Empty) mk_real hR (fun _ i ↦ i.elim)
    (fun _ ↦ linearIndependent_empty_type) (fun r _ t ↦ (e r t : ℝ))
    (fun r _ ↦ Subtype.val_injective.comp (e r).injective) (fun _ ↦ none) (fun _ _ ↦ id)
    (by simp)
  have hli' : LinearIndependent ℚ fun j ↦ (e (r j) (z j) : ℝ) :=
    (hli ()).comp Sum.inr Sum.inr_injective
  obtain ⟨θ, hθ⟩ := LinearMap.exists_extend ((Module.Basis.span hli').constr ℚ
    fun j ↦ κ (r j) (e (r j) (z j)) + √2)
  refine ⟨θ, fun k ↦ ?_⟩
  obtain ⟨j, rfl⟩ := hr k
  refine ⟨_, (e (r j) (z j)).property, ?_⟩
  have h1 := LinearMap.congr_fun hθ (Module.Basis.span hli' j)
  rw [Module.Basis.constr_basis] at h1
  rw [← h1, LinearMap.comp_apply, Submodule.subtype_apply, Module.Basis.span_apply]

/-- There is a core-compact homogeneous space that is not weakly locally compact. -/
public theorem op10969 : Curated100Frontier10969 := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis ℝ
  obtain ⟨B, rfl⟩ := hbc.exists_eq_range
    (let ⟨u, hu, _⟩ := hb.exists_subset_of_mem_open (mem_univ 0) isOpen_univ; ⟨u, hu⟩)
  let R : Type := {k : Code ℝ // (B k.1).Nonempty}
  have hR : #R ≤ 𝔠 := (mk_subtype_le _).trans (mk_code_le mk_real.le)
  obtain ⟨θ, hθ⟩ := exists_theta hR (fun k ↦ B k.val.1)
    (fun k ↦ (cardinal_eq_of_isOpen ℝ (hb.isOpen (mem_range_self _)) k.property).trans mk_real)
    fun k ↦ decode B k.val
  have : Nonempty (Cyl (fibre θ)) := ⟨⟨0, θ 0, 0, by simp⟩⟩
  refine ⟨Cyl (fibre θ), inferInstance, coreCompactSpace (fibre_dense θ), homogeneous θ,
    not_weaklyLocallyCompactSpace hb (fibre_dense θ) (fun c ↦ ?_) fun k hk ↦ ?_⟩
  · obtain ⟨e, he⟩ := exists_surjective_nat ℚ
    refine ⟨fun n ↦ e n, fun s t hst _ ↦ ?_⟩
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn hst
    obtain ⟨n, rfl⟩ := he q
    exact ⟨n, h1, h2.le⟩
  · obtain ⟨y, hy, h⟩ := hθ ⟨k, hk⟩
    refine ⟨y, hy, fun ⟨q, hq⟩ ↦ irrational_sqrt_two ⟨-q, ?_⟩⟩
    rw [h] at hq
    push_cast
    linarith

/-- There is a core-compact homogeneous space that is not locally compact. -/
public theorem op10968 : Curated100Frontier10968 := by
  obtain ⟨X, _, h1, h2, h3⟩ := op10969
  exact ⟨X, _, h1, h2, fun _ ↦ h3 inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.CoreCompactCylinders
