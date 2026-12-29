/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Theorems.SparseTwin012

/-!
# Descending a relative homotopy to the sphere

Collapse the boundary of a cube to a point. A map out of the resulting
sphere is nullhomotopic as soon as its pullback to the cube contracts
relative to the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Topology
open scoped OnePoint unitInterval

namespace TopologyByExample.CWComplexes

open CubeBoundary

/-- A map out of a positive-dimensional sphere is nullhomotopic if it
kills all based loops in the matching dimension. -/
theorem euclSphere_nullhomotopic_of_genLoopMap_null {Y : Type*} [TopologicalSpace Y]
    {n : ℕ} (hn : 1 ≤ n) (f : C(EuclSphere n, Y))
    (h : ∀ {x : EuclSphere n} (p : GenLoop (Fin n) (EuclSphere n) x),
      GenLoop.Homotopic (genLoopMap f x p) GenLoop.const) : f.Nullhomotopic := by
  have : NeZero n := ⟨by omega⟩
  let e : OnePoint (Fin n → ℝ) ≃ₜ EuclSphere n :=
    onePointEquivSphereOfFinrankEq (by rw [Module.finrank_pi, Fintype.card_fin, Fintype.card_fin])
  let q := e.toContinuousMap.comp (cubicalSphere (Fin n))
  have hq : Function.Surjective q := e.surjective.comp (cubicalSphere_surjective _)
  let p : GenLoop (Fin n) (EuclSphere n) (e ∞) :=
    ⟨q, fun t ht ↦ congrArg e (cubicalSphere_boundary (Fin n) ht)⟩
  obtain ⟨H⟩ := h p
  let Q : C(I × (Fin n → I), I × EuclSphere n) :=
    ContinuousMap.fst.prodMk (q.comp ContinuousMap.snd)
  have hs : Function.Surjective Q := by
    rintro ⟨t, y⟩
    obtain ⟨x, hx⟩ := hq y
    exact ⟨(t, x), Prod.ext rfl hx⟩
  have hQ := IsQuotientMap.of_surjective_continuous hs Q.continuous
  have hfactor : Function.FactorsThrough H.toContinuousMap Q := by
    rintro ⟨t, x⟩ ⟨s, y⟩ he
    have hts : t = s := congrArg Prod.fst he
    subst s
    have hxy : q x = q y := congrArg Prod.snd he
    obtain rfl | ⟨hx, hy⟩ := eq_or_boundary_of_cubicalSphere_eq (Fin n) (e.injective hxy)
    · rfl
    exact (H.eq_snd t hx).trans (H.eq_snd t hy).symm
  let F := hQ.lift H.toContinuousMap hfactor
  have hF (t : I) (x : Fin n → I) : F (t, q x) = H (t, x) :=
    DFunLike.congr_fun (hQ.lift_comp H.toContinuousMap hfactor) (t, x)
  refine ⟨f (e ∞), ⟨⟨F, ?_, ?_⟩⟩⟩
  · intro y
    obtain ⟨x, rfl⟩ := hq y
    exact (hF 0 x).trans (H.apply_zero x)
  · intro y
    obtain ⟨x, rfl⟩ := hq y
    exact (hF 1 x).trans (H.apply_one x)

end TopologyByExample.CWComplexes
