/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CompactSum
public import TopologyByExample.Theorems.CellLike.Compactum

/-!
# One-point sums of cell-like maps

The fibre over infinity is a singleton. Over a summand the
fibre is homeomorphic to the corresponding original fibre.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set Topology TopologicalSpace
open scoped _root_.OnePoint

namespace CompactSum

variable {X Y : ℕ → Type*}

variable (f : ∀ i, X i → Y i)

theorem surjective_join (hf : ∀ i, Surjective (f i)) : Surjective (join f) := by
  intro z
  cases z using OnePoint.rec with
  | infty => exact ⟨∞, rfl⟩
  | coe y =>
    obtain ⟨i, y⟩ := y
    obtain ⟨x, rfl⟩ := hf i y
    exact ⟨incl i x, rfl⟩

theorem fibre_infty : join f ⁻¹' {∞} = {∞} := by
  ext z
  cases z using OnePoint.rec with
  | infty => exact ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩
  | coe x =>
    exact ⟨fun h ↦ (OnePoint.coe_ne_infty (Sigma.map id f x) h).elim,
      fun h ↦ (OnePoint.coe_ne_infty x h).elim⟩

theorem fibre_incl (i : ℕ) (y : Y i) :
    join f ⁻¹' {incl i y} = incl (X := X) i '' (f i ⁻¹' {y}) := by
  ext z
  constructor
  · intro hz
    cases z using OnePoint.rec with
    | infty => exact (OnePoint.coe_ne_infty _ (Eq.symm hz)).elim
    | coe x =>
      obtain ⟨j, x⟩ := x
      have e : (Sigma.mk j (f j x) : Σ i, Y i) = Sigma.mk i y := OnePoint.coe_injective hz
      obtain rfl : j = i := congrArg Sigma.fst e
      exact ⟨x, sigma_mk_injective e, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    exact congrArg (incl (X := Y) i) (show f i x = y from hx)

variable [∀ i, TopologicalSpace (X i)] [∀ i, TopologicalSpace (Y i)]

theorem cellMap_join [∀ i, CompactSpace (X i)] [∀ i, T2Space (X i)]
    [∀ i, T2Space (Y i)] (hf : ∀ i, CellMap (f i)) : CellMap (join f) := by
  refine ⟨continuous_join f (fun i ↦ (hf i).1), surjective_join f (fun i ↦ (hf i).2.1), ?_⟩
  intro z
  cases z using OnePoint.rec with
  | infty =>
    rw [fibre_infty]
    exact Compactum.of_subsingleton
  | coe x =>
    obtain ⟨i, y⟩ := x
    change Compactum (join f ⁻¹' {incl (X := Y) i y} : Set (Space X))
    rw [fibre_incl]
    exact ((hf i).2.2 y).of_homeomorph
      ((embedding (X := X) i).isEmbedding.homeomorphImage _).symm

end CompactSum

end TopologyByExample.CellLike
