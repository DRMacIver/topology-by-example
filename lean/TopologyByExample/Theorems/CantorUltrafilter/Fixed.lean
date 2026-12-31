/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.SparseTwin006

/-!
# Common fixed points in ultrafilter closed extensions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

open UltrafilterClosedExtension

variable {R : Type*} [TopologicalSpace R] {u : Ultrafilter ℕ}

/-- A continuous self-map whose image contains a large set of natural
numbers agrees with the identity on some large set. -/
theorem fixed_of_large {f : UltrafilterClosedExtension R u → UltrafilterClosedExtension R u}
    (hf : Continuous f) (hl : inr ⁻¹' range f ∈ u) :
    {n : ℕ | f (inr n) = inr n} ∈ u := by
  let p : UltrafilterClosedExtension R u → ℕ := fun x ↦
    match x with
    | .inl _ => 0
    | .inr n => n
  have hit (A : Set ℕ) (ha : A ∈ u) : inr ⁻¹' (f ⁻¹' (inr '' A)) ∈ u := by
    obtain ⟨n, hn, x, hx⟩ := Ultrafilter.nonempty_of_mem (inter_mem ha hl)
    exact preimage_inr_mem_of_isOpen ((isOpen_image_inr ha).preimage hf)
      ⟨x, n, hn, hx.symm⟩
  let g := p ∘ f ∘ inr
  have hu : u.map g = u := by
    apply Ultrafilter.eq_of_le
    intro A ha
    change g ⁻¹' A ∈ u
    refine mem_of_superset (hit A ha) ?_
    rintro n ⟨m, hm, he⟩
    change p (f (inr n)) ∈ A
    rw [← he]
    exact hm
  have hk := KatetovUltrafilter.fixed_mem hu
  refine mem_of_superset (inter_mem hk (hit univ univ_mem)) ?_
  rintro n ⟨hn, m, -, he⟩
  change p (f (inr n)) = n at hn
  change f (inr n) = inr n
  rw [← he] at hn ⊢
  exact congrArg inr hn

variable [TotallyDisconnectedSpace R] (hu : (u : Filter ℕ) ≤ cofinite)

include hu

/-- Every nonconstant continuous self-map fixes an open dense subset
of the natural numbers pointwise. -/
theorem large_fixed {f : UltrafilterClosedExtension R u → UltrafilterClosedExtension R u}
    (hf : Continuous f) (hn : ¬ (range f).Subsingleton) :
    {n : ℕ | f (inr n) = inr n} ∈ u := by
  have : PreirreducibleSpace (UltrafilterClosedExtension R u) := preirreducibleSpace
  exact fixed_of_large hf (preimage_inr_mem_of_isPreconnected hu (isPreconnected_range hf) hn)

/-- No commutativity is required for the finite common fixed-point
conclusion. -/
theorem finite_fixed {ι : Type*} [Finite ι]
    {f : ι → UltrafilterClosedExtension R u → UltrafilterClosedExtension R u}
    (hf : ∀ i, Continuous (f i)) (hn : ∀ i, ¬ (range (f i)).Subsingleton) :
    {n : ℕ | ∀ i, f i (inr n) = inr n} ∈ u := by
  rw [ofPred_forall]
  exact iInter_mem.mpr fun i ↦ large_fixed hu (hf i) (hn i)

theorem fixed_point : FixedPointProperty (UltrafilterClosedExtension R u) := by
  constructor
  intro f hf
  by_cases hn : (range f).Subsingleton
  · exact ⟨f (inr 0), hn (mem_range_self _) (mem_range_self _)⟩
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (large_fixed hu hf hn)
  exact ⟨inr n, hn⟩

end TopologyByExample.CantorUltrafilter
