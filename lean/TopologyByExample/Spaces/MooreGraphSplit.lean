/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphBipartite
public import TopologyByExample.Spaces.MooreGraphIsolation
public import TopologyByExample.Spaces.MooreGraphDecreasing

/-!
# Splitting the vertices into left and right copies

Each old edge runs from the left copy of its source to the right
copy of its target. This preserves the global cutoff test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Cardinal Space

variable {V : Type} (A : Data V)

/-- The bipartite matrix obtained by using separate source and target labels. -/
def matrix : Matrix V V where
  rel x y i j := (i, j) ∈ A.pairs x y
  finite x y := A.finite x y

/-- Split each vertex into a left and a right copy. -/
def split : Data (V ⊕ V) := A.matrix.graph

/-- Both copies together have the same cutoff obstruction as the original graph. -/
theorem split_separated_iff : A.split.Separated univ ↔ A.Separated univ := by
  rw [split, Matrix.separated_iff]
  constructor
  · rintro ⟨f, g, h⟩
    refine ⟨fun x ↦ max (f x) (g x), fun e _ _ ↦ ?_⟩
    exact (h e.left (mem_univ _) e.right (mem_univ _) _ _ e.ok).imp
      (fun hl ↦ hl.trans_le (le_max_left _ _)) (fun hr ↦ hr.trans_le (le_max_right _ _))
  rintro ⟨f, hf⟩
  exact ⟨f, f, fun x _ y _ i j h ↦ hf ⟨x, y, i, j, h⟩ (mem_univ _) (mem_univ _)⟩

theorem split_metrizable_iff :
    TopologicalSpace.MetrizableSpace A.split.Space ↔ TopologicalSpace.MetrizableSpace A.Space := by
  rw [metrizable_iff, split_separated_iff, metrizable_iff]

/-- Pull back isolation thresholds along the fold map. -/
theorem split_isolates {κ : Cardinal.{0}}
    (h : ∀ S : Set V, #S ≤ κ → ∃ f, A.Isolates S f)
    (T : Set (V ⊕ V)) (ht : #T ≤ κ) : ∃ g, A.split.Isolates T g := by
  let p : V ⊕ V → V := Sum.elim id id
  obtain ⟨f, hf⟩ := h (p '' T) ((mk_image_le).trans ht)
  refine ⟨f ∘ p, ?_⟩
  rintro ⟨x | x, y | y, i, j, h⟩ he
  · exact False.elim h
  · exact hf ⟨x, y, i, j, h⟩ (he.imp (mem_image_of_mem p) (mem_image_of_mem p))
  · exact False.elim h
  exact False.elim h

variable {A} {κ : Cardinal.{0}}

/-- High crossings persist between opposite copies. -/
theorem Crossings.not_split_across (h : A.Crossings κ) (hk : ℵ₀ ≤ κ)
    {P Q : Set (V ⊕ V)} (hp : κ < #(Sum.inl ⁻¹' P)) (hq : κ < #(Sum.inr ⁻¹' Q)) :
    ¬A.split.Across P Q := by
  rintro ⟨f, g, hh⟩
  obtain ⟨e, hx, hy, hl, hr⟩ := h.witness hk hp hq (f ∘ Sum.inl) (g ∘ Sum.inr)
  let d : A.split.Edge := ⟨.inl e.left, .inr e.right, e.l, e.r, e.ok⟩
  exact disjoint_left.mp (hh _ hx _ hy) ((edge_mem_star (e := d)).mpr (.inl ⟨rfl, hl⟩))
    (edge_mem_star.mpr (.inr ⟨rfl, hr⟩))

theorem Crossings.not_split_normal (h : A.Crossings κ) (hk : ℵ₀ ≤ κ) (hv : κ < #V) :
    ¬NormalSpace A.split.Space := by
  intro hn
  let P : Set (V ⊕ V) := range Sum.inl
  let Q : Set (V ⊕ V) := range Sum.inr
  have hd : Disjoint P Q := by
    rintro _ hp hq a ha
    obtain ⟨x, rfl⟩ := hp ha
    obtain ⟨y, h⟩ := hq ha
    cases h
  apply h.not_split_across hk (P := P) (Q := Q) _ _ ((A.split.normal_iff.mp hn) _ _ hd)
  · simpa [P] using hv
  simpa [Q] using hv

/-- The countable paracompactness obstruction works between the two sides. -/
theorem Crossings.not_split_countablyParacompact (h : A.Crossings κ) (hk : ℵ₀ ≤ κ)
    (hv : κ < #V) : ¬CountablyParacompactSpace A.split.Space := by
  refine not_countablyParacompact_of_large_closures Sum.inl Sum.inr Sum.inl_injective
    hk hv fun U hu hs ↦ ?_
  by_contra! ht
  exact h.not_split_across hk hs ht (across_of_separatedNhds
    ⟨U, (closure U)ᶜ, hu, isClosed_closure.isOpen_compl, Subset.rfl, Subset.rfl,
      disjoint_compl_right.mono_left subset_closure⟩)

end TopologyByExample.MooreGraphs.Data
