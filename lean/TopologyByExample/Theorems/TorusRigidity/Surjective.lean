/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CwManifold
import TopologyByExample.Theorems.CwManifoldClasses
import TopologyByExample.Theorems.ManifoldPunctured
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Surjectivity of deformations of the identity

On a compact connected manifold without boundary, a map homotopic to the identity is
surjective. In dimensions at least two, its effect on the top homology modulo two detects
every point. In dimension one we apply this argument to the square of the manifold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function Set

namespace TopologyByExample.LocalModels

open Fundamental

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] [ConnectedSpace X]

private theorem surjective_high {n : ℕ} (hn : 1 ≤ n) (hc : ∀ x : X, At x (Fin (n + 1) → ℝ))
    {f : C(X, X)} (hf : f.Homotopic (ContinuousMap.id X)) : Surjective f := by
  intro x
  by_contra hx
  let A : Set X := {x}ᶜ
  let g : C(X, A) := ⟨fun y ↦ ⟨f y, fun h ↦ hx ⟨y, h⟩⟩,
    f.continuous.subtype_mk _⟩
  have h : ((mvInclUToX A).comp g).Homotopic (ContinuousMap.id X) := hf
  have := modTwo_top hn hc
  obtain ⟨z, hz⟩ := exists_ne (0 : SingularHomology (ZMod 2) X (n + 1))
  have he := singularHomologyMap_congr_homotopic (ZMod 2) h (n + 1)
  rw [singularHomologyMap_comp, singularHomologyMap_id] at he
  apply hz
  exact top_detected_at (ZMod 2) hn hc x z
    ⟨singularHomologyMap (ZMod 2) g (n + 1) z, congrArg (fun m ↦ m.hom z) he⟩

/-- A deformation of the identity of a connected compact Hausdorff manifold without
boundary is surjective. -/
theorem surjective_of_homotopic_id (hc : Fixed false X)
    {f : C(X, X)} (hf : f.Homotopic (ContinuousMap.id X)) : Surjective f := by
  by_cases hs : Subsingleton X
  · exact fun x ↦ ⟨x, hs.elim _ _⟩
  obtain ⟨m, hm, h⟩ := hc.exists_positive_dimension hs
  match m with
  | 0 => omega
  | 1 =>
    have hp (p : X × X) : At p (Fin (1 + 1) → ℝ) :=
      ((h p.1).prod (h p.2)).change (Fin.appendHomeomorph 1 1)
    have hprod : (f.prodMap f).Homotopic (ContinuousMap.id (X × X)) := hf.prodMap hf
    intro x
    obtain ⟨p, he⟩ := surjective_high (n := 1) le_rfl hp hprod (x, x)
    exact ⟨p.1, congrArg Prod.fst he⟩
  | n + 2 => exact surjective_high (n := n + 1) (by omega) h hf

/-- Product circle charts give the usual Euclidean model for a finite torus. -/
theorem torus_fixed (n : ℕ) : Fixed false (Fin n → Circle) := by
  refine ⟨n, fun x ↦ ?_⟩
  choose e he using fun i ↦ circle.out (x i)
  exact ⟨OpenPartialHomeomorph.pi e, fun i _ ↦ he i⟩

end TopologyByExample.LocalModels
