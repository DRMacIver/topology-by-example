/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TenSphere.Order
public import TopologyByExample.Theorems.CliqueComplex.CrossPolytope
public import TopologyByExample.Theorems.CliqueComplex.Relabel
public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# An octahedral triangulation of the ten-point order complex

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.TenSphere

open CliqueComplex

set_option synthInstance.maxSize 4096

private abbrev V := Fin 3 × Bool

private abbrev p : V := (0, true)
private abbrev q : V := (0, false)
private abbrev r : V := (1, true)
private abbrev s : V := (1, false)
private abbrev t : V := (2, true)
private abbrev u : V := (2, false)

-- Turn the square equator into a hexagon, then subdivide two edges at opposite poles.
private abbrev first := subdivide cross u r
private abbrev second := subdivide first (some u) (some s)
private abbrev third := subdivide second (some (some p)) (some (some u))
private abbrev fourth := subdivide third (some (some (some q))) (some (some (some u)))

private abbrev W := Option (Option (Option (Option V)))

private def label : W → order.Space
  | none => ⟨6, by decide⟩
  | some none => ⟨5, by decide⟩
  | some (some none) => ⟨9, by decide⟩
  | some (some (some none)) => ⟨8, by decide⟩
  | some (some (some (some (0, true)))) => ⟨0, by decide⟩
  | some (some (some (some (0, false)))) => ⟨1, by decide⟩
  | some (some (some (some (1, true)))) => ⟨3, by decide⟩
  | some (some (some (some (1, false)))) => ⟨4, by decide⟩
  | some (some (some (some (2, true)))) => ⟨7, by decide⟩
  | some (some (some (some (2, false)))) => ⟨2, by decide⟩

private theorem bij : Function.Bijective label := by
  have h : (∀ i j, label i = label j → i = j) ∧ ∀ k, ∃ i, label i = k := by decide +kernel
  exact ⟨fun _ _ ↦ h.1 _ _, h.2⟩

private theorem edges :
    ∀ i j, fourth i j ↔ label i ≤ label j ∨ label j ≤ label i := by decide +kernel

/-- The order complex is a fourfold subdivision of the boundary of the octahedron. -/
def octahedron : Realization (cross (V := Fin 3)) ≃ₜ McCord.Realization order.Space := by
  let e₁ : Realization (cross (V := Fin 3)) ≃ₜ Realization first :=
    subdivision (by decide) (by decide +kernel)
  let e₂ : Realization first ≃ₜ Realization second :=
    subdivision (by decide) (by decide +kernel)
  let e₃ : Realization second ≃ₜ Realization third :=
    subdivision (by decide) (by decide +kernel)
  let e₄ : Realization third ≃ₜ Realization fourth :=
    subdivision (by decide) (by decide +kernel)
  exact (((e₁.trans e₂).trans e₃).trans e₄).trans
    (relabel (R := fourth) (S := fun i j : order.Space ↦ i ≤ j ∨ j ≤ i)
      (Equiv.ofBijective label bij) edges)

/-- The ten-point order realizes a triangulation of the Euclidean two-sphere. -/
def sphere : McCord.Realization order.Space ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 :=
  octahedron.symm.trans (crossSphere (Fin 3))

end TopologyByExample.FinitePoset.TenSphere
