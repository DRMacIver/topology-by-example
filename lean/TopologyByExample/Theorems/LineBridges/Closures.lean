/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Feeble
public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Tactic.NormNum

/-!
# Only two old locations can contribute to closure at a bridge

A common point of three closures would force one of the
two endpoints to belong to two old closures. Taking three
short intervals inside an old chart rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

/-- The two old locations associated with a point, repeated for an old point. -/
def locations : D.Space → Y × Y :=
  Sum.elim (fun y ↦ (y, y)) (fun b ↦ (D.mark b, D.mark (step b)))

theorem closure_support {x : D.Space} {K : Set Y} (hk : IsClosed K)
    (hx : x ∈ closure (D.base '' K)) :
    (D.locations x).1 ∈ K ∨ (D.locations x).2 ∈ K := by
  by_contra! he
  have h : insert x (D.base '' Kᶜ) ∈ 𝓝 x := by
    rcases x with y | b
    · exact mem_of_superset (D.open_base.isOpenMap.image_mem_nhds
        (hk.isOpen_compl.mem_nhds he.1)) (subset_insert _ _)
    exact D.both _ (hk.isOpen_compl.mem_nhds he.1) (hk.isOpen_compl.mem_nhds he.2)
  obtain ⟨z, hz, y, hy, rfl⟩ := mem_closure_iff_nhds.mp hx _ h
  rcases hz with h | ⟨w, hw, hw'⟩
  · subst x
    exact he.1 hy
  exact hw (D.base_injective hw' ▸ hy)

private def test (f : ℝ → Y) (a : ℝ) := (D.base ∘ f) '' Ioo a (a + 1)

private theorem test_open {f : ℝ → Y} (hf : IsOpenEmbedding f) (a : ℝ) :
    IsOpen (D.test f a) :=
  (D.open_base.comp hf).isOpenMap _ isOpen_Ioo

private theorem test_nonempty (f : ℝ → Y) (a : ℝ) : (D.test f a).Nonempty :=
  (nonempty_Ioo.mpr (lt_add_one a)).image _

private theorem disjoint_tests {f : ℝ → Y} (hf : IsOpenEmbedding f) {a b : ℝ} (h : a + 1 < b)
    {z : Y} (ha : z ∈ f '' Icc a (a + 1)) (hb : z ∈ f '' Icc b (b + 1)) : False := by
  obtain ⟨t, ht, rfl⟩ := ha
  obtain ⟨u, hu, he⟩ := hb
  exact h.not_ge (hu.1.trans ((hf.injective he).symm ▸ ht.2))

variable [T2Space Y]

private theorem test_hit {f : ℝ → Y} (hf : IsOpenEmbedding f) {a : ℝ} {x : D.Space}
    (hx : x ∈ closure (D.test f a)) :
    (D.locations x).1 ∈ f '' Icc a (a + 1) ∨ (D.locations x).2 ∈ f '' Icc a (a + 1) := by
  apply D.closure_support (isCompact_Icc.image hf.continuous).isClosed
  refine closure_mono ?_ hx
  rw [test, Set.image_comp]
  exact image_mono (image_mono Ioo_subset_Icc_self)

/-- Three open intervals with pairwise disjoint old closures cannot have a common
point in their closures after adding bridges. -/
theorem not_superconnected [Nonempty I] : ¬ SuperconnectedSpace D.Space := by
  intro h
  obtain ⟨i⟩ : Nonempty I := inferInstance
  let f := D.chart (i, 0)
  have hf : IsOpenEmbedding f := D.opened _
  let U (k : Fin 3) := D.test f (2 * (k.val : ℝ))
  obtain ⟨x, hx⟩ := SuperconnectedSpace.elim U
    (fun _ ↦ D.test_open hf _) (fun _ ↦ D.test_nonempty f _)
  have h₀ := D.test_hit hf (a := 0) (x := x) (by simpa [U] using hx 0)
  have h₁ := D.test_hit hf (a := 2) (x := x) (by simpa [U] using hx 1)
  have h₂ := D.test_hit hf (a := 4) (x := x) (by
    simpa [U, show (2 : ℝ) * 2 = 4 by norm_num] using hx 2)
  have h01 := @disjoint_tests _ _ _ hf 0 2 (by norm_num)
  have h02 := @disjoint_tests _ _ _ hf 0 4 (by norm_num)
  have h12 := @disjoint_tests _ _ _ hf 2 4 (by norm_num)
  rcases h₀ with ha | ha <;> rcases h₁ with hb | hb
  · exact h01 ha hb
  · exact h₂.elim (h02 ha) (h12 hb)
  · exact h₂.elim (h12 hb) (h02 ha)
  exact h01 ha hb

/-- A chart meeting at most one mark of each bridge witnesses failure of
the two-set closure intersection condition. -/
theorem not_anti {f : ℝ → Y} (hf : IsOpenEmbedding f)
    (hh : ∀ b, D.mark b ∈ range f → D.mark (step b) ∉ range f) :
    ¬ AntiUrysohnSpace D.Space := by
  intro h
  obtain ⟨x, hx, hy⟩ := h.meet _ _ (D.test_open hf 0) (D.test_nonempty f _)
    (D.test_open hf 2) (D.test_nonempty f _)
  have hd := @disjoint_tests _ _ _ hf 0 2 (by norm_num)
  have hboth (hl : (D.locations x).1 ∈ range f) (hr : (D.locations x).2 ∈ range f) :
      (D.locations x).1 = (D.locations x).2 := by
    rcases x with s | b
    · rfl
    exact (hh b hl hr).elim
  rcases D.test_hit hf hx with hl | hl <;> rcases D.test_hit hf hy with hr | hr
  · exact hd hl hr
  · rw [hboth (image_subset_range _ _ hl) (image_subset_range _ _ hr)] at hl
    exact hd hl hr
  · rw [hboth (image_subset_range _ _ hr) (image_subset_range _ _ hl)] at hr
    exact hd hl hr
  exact hd hl hr

end Rows

end TopologyByExample.LineBridges
