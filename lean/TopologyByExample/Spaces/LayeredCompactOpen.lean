/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyExamples

/-!
# Compact-open operations for networks with isometric symmetries

Each vertex and edge permutation acts by an isometry on the corresponding
uniform cube. The remaining coordinates are fixed. If these permutations
exhaust the homeomorphisms, joint evaluation and inverse evaluation are
continuous, even at vertices lacking compact neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.Cayley.Plan

open Filter
open scoped UniformConvergence

section Coordinate

variable {X A : Type} [TopologicalSpace X] [PseudoMetricSpace A] (q : X → A)
  (hq : Continuous q) (hle : ∀ (h : X ≃ₜ X) x y, dist (q (h x)) (q (h y)) ≤ dist (q x) (q y))

/-- The compact-open topology on forward maps. -/
local instance : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

private theorem fixed_eval (x : X) : Continuous (fun h : X ≃ₜ X ↦ h x) :=
  (show Continuous (fun f : C(X, X) ↦ f x) from continuous_eval_const x).comp
    (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from continuous_induced_dom)

include hq hle in
private theorem coordinate_eval :
    Continuous (fun p : (X ≃ₜ X) × X ↦ q (p.1 p.2)) := by
  rw [continuous_iff_continuousAt]
  intro p
  have hc : Continuous (fun r : (X ≃ₜ X) × X ↦ q (r.1 p.2)) :=
    hq.comp ((fixed_eval p.2).comp continuous_fst)
  apply (hc.continuousAt (x := p)).tendsto.congr_dist
  apply squeeze_zero (fun _ ↦ dist_nonneg) (fun r : (X ≃ₜ X) × X ↦ hle r.1 p.2 r.2)
  have hd : Continuous (fun r : (X ≃ₜ X) × X ↦ q r.2) := hq.comp continuous_snd
  simpa using (((continuous_const (y := q p.2)).dist hd).continuousAt (x := p)).tendsto

include hq hle in
private theorem coordinate_inverse :
    Continuous (fun p : (X ≃ₜ X) × X ↦ q (p.1.symm p.2)) := by
  rw [continuous_iff_continuousAt]
  intro p
  let x := p.1.symm p.2
  have hc : Continuous (fun r : (X ≃ₜ X) × X ↦ q (r.1 x)) :=
    hq.comp ((fixed_eval x).comp continuous_fst)
  have hd : Continuous (fun r : (X ≃ₜ X) × X ↦ q r.2) := hq.comp continuous_snd
  apply (tendsto_const_nhds (x := q x)).congr_dist
  have hu (r : (X ≃ₜ X) × X) :
      dist (q x) (q (r.1.symm r.2)) ≤ dist (q (r.1 x)) (q r.2) := by
    simpa using hle r.1.symm (r.1 x) r.2
  apply squeeze_zero (fun _ ↦ dist_nonneg) hu
  simpa [x] using ((hc.dist hd).continuousAt (x := p)).tendsto

end Coordinate

variable {V E : Type} (P : Plan V E)

private theorem nonexpanding {A : Type} (p : Perm A) (f g : A →ᵤ I) :
    dist (Symmetry.switch p f) (Symmetry.switch p g) ≤ dist f g := by
  have h : LipschitzWith 1 (Symmetry.switch p) :=
    UniformFun.lipschitzWith_iff.mpr fun _ ↦ UniformFun.lipschitzWith_eval _
  simpa using h.dist_le_mul f g

theorem compactOpen_of_symmetries (hw : P.weak = false)
    (ha : ∀ h : P.Space ≃ₜ P.Space, ∃ a : P.Symmetry, a.act = h) :
    CompactOpenHomeoGroup P.Space := by
  let X := P.Space
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let f (z : X) := z.val.1
  let g (z : X) := z.val.2.1
  let k (z : X) := z.val.2.2
  have hf : Continuous f := P.continuous_val.fst
  have hg : Continuous g := P.continuous_val.snd.fst
  have hk : Continuous k := P.continuous_val.snd.snd
  have lf (h : X ≃ₜ X) (x y) : dist (f (h x)) (f (h y)) ≤ dist (f x) (f y) := by
    obtain ⟨a, rfl⟩ := ha h
    exact nonexpanding a.nodes _ _
  have lg (h : X ≃ₜ X) (x y) : dist (g (h x)) (g (h y)) ≤ dist (g x) (g y) := by
    obtain ⟨a, rfl⟩ := ha h
    exact nonexpanding a.edges _ _
  have lk (h : X ≃ₜ X) (x) : k (h x) = k x := by
    obtain ⟨a, rfl⟩ := ha h
    rfl
  have ev : Continuous (fun r : (X ≃ₜ X) × X ↦ r.1 r.2) := by
    rw [(P.induced hw).continuous_iff]
    exact (coordinate_eval f hf lf).prodMk ((coordinate_eval g hg lg).prodMk
      ((hk.comp continuous_snd).congr fun r ↦ (lk r.1 r.2).symm))
  have inv : Continuous (fun r : (X ≃ₜ X) × X ↦ r.1.symm r.2) := by
    rw [(P.induced hw).continuous_iff]
    exact (coordinate_inverse f hf lf).prodMk ((coordinate_inverse g hg lg).prodMk
      ((hk.comp continuous_snd).congr fun r ↦ (lk r.1.symm r.2).symm))
  constructor
  · rw [continuous_induced_rng]
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact ev.comp (continuous_fst.snd.prodMk (ev.comp (continuous_fst.fst.prodMk continuous_snd)))
  rw [continuous_induced_rng]
  exact ContinuousMap.continuous_of_continuous_uncurry _ inv

end TopologyByExample.Cayley.Plan
