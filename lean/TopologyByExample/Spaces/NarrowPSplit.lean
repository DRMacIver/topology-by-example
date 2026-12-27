/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Splitting two marked neighbourhoods by a common group test

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NarrowP

variable {X G : Type} [TopologicalSpace X] [Group G] [TopologicalSpace G]

/-- Labels of two new first-player moves in the strong Choquet game. -/
def Split (e : X → G) (s B : Set X) (p : Bool → X × Set X) (U : Set G) : Prop :=
  (∀ i, (p i).2 ∈ 𝓝 (p i).1 ∧ (p i).1 ∈ s ∧ (p i).2 ⊆ B) ∧
  IsOpen U ∧ 1 ∈ U ∧ ∀ i j, i ≠ j → ∀ a ∈ (p i).2, ∀ b ∈ (p j).2, (e a)⁻¹ * e b ∉ U

theorem split_of_map [IsTopologicalGroup G] [T2Space G] {e : X → G}
    (hc : Continuous e) {s B : Set X}
    (hn : ∀ x ∈ s, ∀ V ∈ 𝓝 x, ¬V ∩ s ⊆ e ⁻¹' {e x})
    (hb : ∃ x ∈ s, B ∈ 𝓝 x) : ∃ p U, Split e s B p U := by
  obtain ⟨x, hx, h⟩ := hb
  obtain ⟨y, hy, hne⟩ := Set.not_subset.mp (hn x hx _
    (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr h)))
  have he : (e x)⁻¹ * e y ≠ 1 :=
    fun h' ↦ hne (inv_mul_eq_one.mp h').symm
  obtain ⟨W, T, hw, ht, hm, ht1, hd⟩ := t2_separation he
  have hg : Continuous (fun q : X × X ↦ (e q.1)⁻¹ * e q.2) :=
    (hc.comp continuous_fst).inv.mul (hc.comp continuous_snd)
  obtain ⟨L, hl, R, hr, hsub⟩ := mem_nhds_prod_iff.mp
    ((hg.tendsto (x, y)) (hw.mem_nhds hm))
  let p : Bool → X × Set X
    | false => (x, L ∩ B)
    | true => (y, R ∩ B)
  refine ⟨p, T ∩ (fun z : G ↦ z⁻¹) ⁻¹' T, ?_, ht.inter (ht.preimage continuous_inv),
    ⟨ht1, by simpa only [mem_preimage, inv_one]⟩, ?_⟩
  · rintro (_ | _)
    · exact ⟨inter_mem hl h, hx, inter_subset_right⟩
    exact ⟨inter_mem hr (mem_interior_iff_mem_nhds.mp hy.1), hy.2, inter_subset_right⟩
  · rintro (_ | _) (_ | _) hne' a ha b hb' hh
    · exact hne' rfl
    · exact Set.disjoint_left.mp hd (hsub (show (a, b) ∈ L ×ˢ R from ⟨ha.1, hb'.1⟩)) hh.1
    · apply Set.disjoint_left.mp hd (hsub (show (b, a) ∈ L ×ˢ R from ⟨hb'.1, ha.1⟩))
      change (e b)⁻¹ * e a ∈ T
      simpa only [mem_preimage, mul_inv_rev, inv_inv] using hh.2
    exact hne' rfl

end TopologyByExample.NarrowP
