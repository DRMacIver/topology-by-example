/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Compact
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Closure, density and separation in the marked sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} [TopologicalSpace K] {p : Ultrafilter ℕ} {a : ℕ → K}

omit [TopologicalSpace K] in
theorem preimage_eq (A : Set (Space p a)) : put p a ⁻¹' A = val '' A := by
  ext y
  exact ⟨fun h ↦ ⟨put p a y, h, rfl⟩, by rintro ⟨x, hx, rfl⟩; exact hx⟩

theorem closed_of_small {A : Set (Space p a)} (hc : IsClosed (val '' A))
    (hs : mark p a ⁻¹' A ∉ p) : IsClosed A := by
  apply isOpen_compl_iff.mp
  rw [open_iff, preimage_compl, preimage_eq, preimage_compl]
  exact ⟨hc.isOpen_compl, fun _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr hs⟩

/-- The old closure determines whether the set is dense. -/
theorem dense_iff (A : Set (Space p a)) :
    Dense A ↔ {n | (n, a n) ∈ closure (val '' A)} ∈ p := by
  constructor
  · intro h
    by_contra he
    let C : Set (ℕ × K) := closure (val '' A)
    let B : Set (Space p a) := val ⁻¹' C
    have hc : IsClosed B := by
      refine closed_of_small (A := B) ?_ he
      rw [← preimage_eq B]
      change IsClosed (closure (val '' A))
      exact isClosed_closure
    have hs : A ⊆ B := by
      intro x hx
      change val x ∈ closure (val '' A)
      exact subset_closure (mem_image_of_mem val hx)
    exact he (mem_of_superset univ_mem fun n _ ↦ closure_minimal hs hc (h (mark p a n)))
  · intro h
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨n, hm, hc⟩ := Ultrafilter.nonempty_of_mem (inter_mem ((open_iff.mp hu).2 hn) h)
    obtain ⟨_, hw, x, hx, rfl⟩ := mem_closure_iff.mp hc _ ((open_iff.mp hu).1) hm
    exact ⟨x, hw, hx⟩

theorem closed_of_finite_rows (hp : (p : Filter ℕ) ≤ cofinite)
    {A : Set (Space p a)} (hc : IsClosed (val '' A)) (hf : (row '' A).Finite) :
    IsClosed A := by
  refine closed_of_small hc (Ultrafilter.compl_mem_iff_notMem.mp ?_)
  exact mem_of_superset (show (row '' A)ᶜ ∈ p from hp hf.compl_mem_cofinite) fun n hn h ↦
    hn ⟨mark p a n, h, rfl⟩

theorem stronglyKC (hp : (p : Filter ℕ) ≤ cofinite) [StronglyKCSpace (ℕ × K)] :
    StronglyKCSpace (Space p a) :=
  ⟨fun A h ↦ closed_of_finite_rows hp (StronglyKCSpace.out _ ((cc_iff hp A).mp h))
    (finite_rows h)⟩

theorem kcSquare (hp : (p : Filter ℕ) ≤ cofinite) [T2Space K] : KCSquare (Space p a) := by
  refine kcSquare_iff.mpr fun A h ↦
    ⟨closed_of_finite_rows hp ((compact_iff hp A).mp h).isClosed (finite_rows h.isCountablyCompact),
      ⟨fun x y hxy ↦ ?_⟩⟩
  have hc := continuousOn_iff_continuous_domRestrict.mp (continuousOn_val hp h.isCountablyCompact)
  have hn : val x.val ≠ val y.val := fun he ↦ hxy (Subtype.ext (congrArg (put p a) he))
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hn
  exact ⟨_, _, hu.preimage hc, hv.preimage hc, hx, hy, hd.preimage _⟩

theorem punctiform (hp : (p : Filter ℕ) ≤ cofinite) [TotallyDisconnectedSpace K] :
    PunctiformSpace (Space p a) := by
  refine ⟨fun A hA h x hx y hy ↦ equiv.injective ?_⟩
  exact (h.image _ (continuousOn_val hp hA.isCountablyCompact)).subsingleton
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- Three separation properties of compact sets passing to the marked sum. -/
theorem separation (hp : (p : Filter ℕ) ≤ cofinite) :
    (T2Space K → KCSquare (Space p a)) ∧
    (StronglyKCSpace (ℕ × K) → StronglyKCSpace (Space p a)) ∧
    (TotallyDisconnectedSpace K → PunctiformSpace (Space p a)) :=
  ⟨fun _ ↦ kcSquare hp, fun _ ↦ stronglyKC hp, fun _ ↦ punctiform hp⟩

end

end TopologyByExample.SectionSum
