/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Support
public import TopologyByExample.Cardinals.Basic

/-!
# Continuous maps on dense subspaces of a product with a Boolean cube

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X Y K J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace K] {e : X → K × (J → Bool)} {κ θ : Cardinal.{0}}

/-- A continuous map from an induced subspace pulls opens back to
traces of ambient opens. -/
theorem lift_open (hi : IsInducing e) {f : X → Y} (hf : Continuous f)
    {V : Set Y} (hv : IsOpen V) :
    ∃ O : Set (K × (J → Bool)), IsOpen O ∧ e ⁻¹' O = f ⁻¹' V := by
  apply isOpen_induced_iff.mp
  rw [← hi.eq_induced]
  exact hv.preimage hf

/-- For a dense subspace and a Hausdorff target of small weight,
the K coordinate and a small set of bits determine the map. -/
theorem dependencies [T2Space Y] (hd : DenseRange e) (hi : IsInducing e)
    (ht : ℵ₀ ≤ θ) (hc : #K ≤ θ) (hy : Cardinals.weight Y ≤ θ)
    {f : X → Y} (hf : Continuous f) :
    ∃ F : Set J, #F ≤ θ ∧ ∀ x y : X, (e x).1 = (e y).1 →
      (∀ j ∈ F, (e x).2 j = (e y).2 j) → f x = f y := by
  obtain ⟨B, hb, hm⟩ := Cardinals.exists_basis_mk_le_weight Y
  choose U hu he using fun b : B ↦ lift_open hi hf (hb.isOpen b.property)
  choose F hF hs using fun b : B ↦ open_support ht hc (hu b)
  refine ⟨⋃ b, F b, small_union ht (hm.trans hy) hF, fun x y heq ha ↦ ?_⟩
  by_contra hn
  obtain ⟨V, W, hv, hw, hx, hy', h⟩ := t2_separation hn
  obtain ⟨A, hA, hx', hsv⟩ := hb.exists_subset_of_mem_open hx hv
  let b : B := ⟨A, hA⟩
  obtain ⟨O, ho, hO⟩ := lift_open hi hf hw
  have hdis : Disjoint (U b) O := by
    by_contra hd'
    obtain ⟨t, hz, hz'⟩ := hd.exists_mem_open ((hu b).inter ho)
      (not_disjoint_iff_nonempty_inter.mp hd')
    exact disjoint_left.mp h (hsv (show t ∈ f ⁻¹' b.val by rw [← he]; exact hz))
      (show t ∈ f ⁻¹' W by rw [← hO]; exact hz')
  refine disjoint_left.mp (hs b O ho hdis)
    (show x ∈ e ⁻¹' U b by rw [he]; exact hx') ⟨e y, ?_, heq.symm, fun j hj ↦ ?_⟩
  · exact show y ∈ e ⁻¹' O by rw [hO]; exact hy'
  exact (ha j (subset_iUnion F b hj)).symm

end

end TopologyByExample.StarUltrafilters
