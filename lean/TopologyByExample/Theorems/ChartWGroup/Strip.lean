/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartWGroup.Reflection

/-!
# Controlling a continuous function near the diagonal on long strips

If the value on the diagonal is constant, then any prescribed
neighbourhood contains all values sufficiently far out. In a regular
W-space this also holds below each cut in one closed cofinal set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

open Order

variable {L : Type*} [ConditionallyCompleteLinearOrder L] [TopologicalSpace L]
  [OrderTopology L] [NoMaxOrder L]
  (bound : ∀ S : Set L, S.Countable → BddAbove S)

open TopologicalSpace

variable [Nonempty L] {T Y : Type*} [TopologicalSpace T] [SeparableSpace T]
  [TopologicalSpace Y] [RegularSpace Y] [WSpace Y]

private def triple {D : Set L} {E : Set T} (z : D × D × E) : L × L × T :=
  (z.1, z.2.1, z.2.2)

private def lo {D : Set L} {E : Set T} (z : D × D × E) : L :=
  min z.1.val z.2.1.val

private def hi {D : Set L} {E : Set T} (z : D × D × E) : L :=
  max z.1.val z.2.1.val

omit [TopologicalSpace L] [OrderTopology L] [NoMaxOrder L] [Nonempty L]
  [TopologicalSpace T] [SeparableSpace T] in
private theorem small_triples {D : Set L} {E : Set T}
    (small : ∀ b, (D ∩ Iio b).Countable) (count : E.Countable) (b : L) :
    {z : D × D × E | hi z < b}.Countable := by
  have hd : {x : D | x.val < b}.Countable := by
    refine ((small b).preimage (Subtype.val_injective (p := fun x ↦ x ∈ D))).mono ?_
    exact fun x hx ↦ ⟨x.property, hx⟩
  have := count.to_subtype
  refine (hd.prod (hd.prod (countable_univ (α := E)))).mono ?_
  exact fun _ hz ↦ ⟨(max_lt_iff.mp hz).1, (max_lt_iff.mp hz).2, mem_univ _⟩

include bound

/-- A single closed cofinal set of cuts reflects uniform convergence
near the upper diagonal, even with a separable parameter. -/
theorem reflect_diagonal {D : Set L} (dense : Dense D)
    (small : ∀ b, (D ∩ Iio b).Countable) {f : L × L × T → Y} (hf : Continuous f)
    (y : Y) (he : ∀ x t, f (x, x, t) = y) :
    ∃ C : Set L, IsClosed C ∧ IsCofinal C ∧ ∀ c ∈ C, ∀ U ∈ 𝓝 y,
      ∃ b < c, ∀ x ∈ Ioo b c, ∀ z ∈ Ioo b c, ∀ t, f (x, z, t) ∈ U := by
  obtain ⟨E, hc, hd⟩ := exists_countable_dense T
  have := hc.to_subtype
  have ht (U : Set Y) (hu : U ∈ 𝓝 y) :
      ∃ b, ∀ z : D × D × E, b ≤ lo z → (f ∘ triple) z ∈ U := by
    have hs (t : E) : ∃ a, ∀ x z, a ≤ x → a ≤ z → f (x, z, t.val) ∈ U := by
      let g (p : L × L) := f (p.1, p.2, t.val)
      have hg : Continuous g :=
        hf.comp (continuous_fst.prodMk (continuous_snd.prodMk continuous_const))
      have hdiag : diagonal L ⊆ g ⁻¹' interior U := by
        rintro ⟨x,z⟩ (h : x = z)
        subst z
        change f (x, x, t.val) ∈ interior U
        rw [he]
        exact mem_interior_iff_mem_nhds.mpr hu
      obtain ⟨a, ha⟩ :=
        ChartGood.final_square bound (isOpen_interior.preimage hg) hdiag
      exact ⟨a, fun x z hx hz ↦ interior_subset (ha
        (show (x,z) ∈ Ici a ×ˢ Ici a from ⟨hx, hz⟩))⟩
    choose b hb using hs
    obtain ⟨a, ha⟩ := bound _ (countable_range b)
    refine ⟨a, fun z hz ↦ ?_⟩
    have hl := (ha (mem_range_self z.2.2)).trans hz
    exact hb z.2.2 _ _ (le_min_iff.mp hl).1 (le_min_iff.mp hl).2
  obtain ⟨C, hC, hcof, hS⟩ := reflect_limit bound lo hi
    (small_triples small hc) (f ∘ triple) y ht
  refine ⟨C, hC, hcof, fun c hs U hu ↦ ?_⟩
  obtain ⟨V, hv, hv', hs'⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨b, hb, hk⟩ := hS c hs V hv
  let A := Ioo b c ×ˢ Ioo b c ×ˢ (univ : Set T)
  have ho : IsOpen A := isOpen_Ioo.prod (isOpen_Ioo.prod isOpen_univ)
  have hsub : A ⊆ f ⁻¹' V := by
    refine ((dense.prod (dense.prod hd)).open_subset_closure_inter ho).trans
      (closure_minimal ?_ (hv'.preimage hf))
    rintro ⟨x,z,t⟩ ⟨⟨hx,hz,-⟩,⟨hx',hz',ht'⟩⟩
    exact hk (⟨x,hx'⟩, ⟨z,hz'⟩, ⟨t,ht'⟩)
      (le_min hx.1.le hz.1.le) (max_lt hx.2 hz.2)
  exact ⟨b, hb, fun x hx z hz t ↦ hs' (hsub
    (show (x, z, t) ∈ A from ⟨hx, hz, mem_univ _⟩))⟩

end TopologyByExample.ChartWGroup
