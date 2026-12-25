/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

/-!
# Sober strongly locally homogeneous spaces are Hausdorff

Let `X` be sober and strongly locally homogeneous. Zorn's lemma gives points of a basic open set
that are maximal for the specialisation order, and homogeneity then makes the space `T₁`. If two
points could not be separated, homogeneity would make a neighbourhood of one of them irreducible,
so this neighbourhood would be a single isolated point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SoberHomogeneous

variable {X : Type} [TopologicalSpace X]

private theorem eq_of_specializes [SoberSpace X] [StronglyLocallyHomogeneousSpace X] {x y : X}
    (hxy : x ⤳ y) : x = y := by
  obtain ⟨U, hU, hyU, -, hh⟩ := StronglyLocallyHomogeneousSpace.out y univ isOpen_univ trivial
  have hxU : x ∈ U := hxy.mem_open hU hyU
  obtain ⟨m, hm⟩ := exists_maximal_of_chains_bounded (α := U) (r := fun a b ↦ b.val ⤳ a.val)
    (by
      intro c hc
      obtain rfl | ⟨c₀, hc₀⟩ := c.eq_empty_or_nonempty
      · exact ⟨⟨x, hxU⟩, fun a ha ↦ ha.elim⟩
      have hi : IsIrreducible (Subtype.val '' c) := by
        refine ⟨⟨_, mem_image_of_mem _ hc₀⟩, ?_⟩
        rintro O O' hO hO' ⟨_, ⟨a, ha, rfl⟩, haO⟩ ⟨_, ⟨b, hb, rfl⟩, hbO⟩
        obtain h | h := hc.total ha hb
        · exact ⟨b, mem_image_of_mem _ hb, h.mem_open hO haO, hbO⟩
        · exact ⟨a, mem_image_of_mem _ ha, haO, h.mem_open hO' hbO⟩
      have hg : IsGenericPoint hi.genericPoint (closure (Subtype.val '' c)) :=
        hi.isGenericPoint_genericPoint_closure
      have hs : ∀ a ∈ c, hi.genericPoint ⤳ a.val := fun a ha ↦
        hg.specializes (subset_closure (mem_image_of_mem _ ha))
      exact ⟨⟨hi.genericPoint, (hs c₀ hc₀).mem_open hU c₀.property⟩, hs⟩)
    (fun h h' ↦ h'.trans h)
  obtain ⟨h, hhm, -⟩ := hh y hyU m.val m.property
  have hs : h x ⤳ m.val := hhm ▸ hxy.map h.continuous
  have ht := hm ⟨h x, hs.mem_open hU m.property⟩ hs
  exact h.injective ((hs.antisymm ht).eq.trans hhm.symm)

/-- A sober strongly locally homogeneous space is Hausdorff. -/
theorem t2Space [SoberSpace X] [StronglyLocallyHomogeneousSpace X] : T2Space X := by
  have : T1Space X := t1Space_iff_specializes_imp_eq.mpr fun _ _ h ↦ eq_of_specializes h
  rw [t2Space_iff]
  intro x y hxy
  by_contra hsep
  have hns : ∀ O O' : Set X, IsOpen O → IsOpen O' → x ∈ O → y ∈ O' → (O ∩ O').Nonempty := by
    intro O O' hO hO' hx hy
    by_contra h
    exact hsep ⟨O, O', hO, hO', hx, hy, disjoint_iff_inter_eq_empty.mpr
      (not_nonempty_iff_eq_empty.mp h)⟩
  obtain ⟨U, hU, hxU, hUy, hh⟩ := StronglyLocallyHomogeneousSpace.out x {y}ᶜ
    isOpen_compl_singleton hxy
  obtain ⟨V, hV, hyV, hVx, hk⟩ := StronglyLocallyHomogeneousSpace.out y {x}ᶜ
    isOpen_compl_singleton hxy.symm
  have hyU : y ∉ U := fun h ↦ hUy h rfl
  have hxV : x ∉ V := fun h ↦ hVx h rfl
  have h₁ : ∀ b ∈ U, ∀ O O' : Set X, IsOpen O → IsOpen O' → b ∈ O → y ∈ O' →
      (O ∩ O').Nonempty := by
    intro b hb O O' hO hO' hbO hy
    obtain ⟨h, hxb, hfix⟩ := hh x hxU b hb
    obtain ⟨z, hz, hz'⟩ := hns (h ⁻¹' O) (h ⁻¹' O') (hO.preimage h.continuous)
      (hO'.preimage h.continuous) (by simpa only [mem_preimage, hxb] using hbO)
      (by simpa only [mem_preimage, hfix y hyU] using hy)
    exact ⟨h z, hz, hz'⟩
  have h₂ : ∀ b ∈ V, ∀ O O' : Set X, IsOpen O → IsOpen O' → x ∈ O → b ∈ O' →
      (O ∩ O').Nonempty := by
    intro b hb O O' hO hO' hx hbO
    obtain ⟨h, hyb, hfix⟩ := hk y hyV b hb
    obtain ⟨z, hz, hz'⟩ := hns (h ⁻¹' O) (h ⁻¹' O') (hO.preimage h.continuous)
      (hO'.preimage h.continuous) (by simpa only [mem_preimage, hfix x hxV] using hx)
      (by simpa only [mem_preimage, hyb] using hbO)
    exact ⟨h z, hz, hz'⟩
  have hi : IsIrreducible U := by
    refine ⟨⟨x, hxU⟩, ?_⟩
    rintro O O' hO hO' ⟨a, haU, haO⟩ ⟨c, hcU, hcO⟩
    obtain ⟨h, hxa, hfix⟩ := hh x hxU a haU
    have hbU : h.symm c ∈ U := by
      by_contra hb
      have := hfix _ hb
      rw [h.apply_symm_apply] at this
      exact hb (this ▸ hcU)
    obtain ⟨b, hb, hbV⟩ := h₁ _ hbU (h ⁻¹' O') V (hO'.preimage h.continuous) hV
      (by simpa only [mem_preimage, h.apply_symm_apply] using hcO) hyV
    obtain ⟨z, hz, hz'⟩ := h₂ b hbV (h ⁻¹' (O ∩ U)) (h ⁻¹' O')
      ((hO.inter hU).preimage h.continuous) (hO'.preimage h.continuous)
      (by simpa only [mem_preimage, hxa] using ⟨haO, haU⟩) hb
    exact ⟨h z, hz.2, hz.1, hz'⟩
  have hg : IsGenericPoint hi.genericPoint (closure U) := hi.isGenericPoint_genericPoint_closure
  have hs : ∀ a ∈ U, a = hi.genericPoint := fun a ha ↦
    (eq_of_specializes (hg.specializes (subset_closure ha))).symm
  obtain ⟨z, hz, hz'⟩ := hns U V hU hV hxU hyV
  exact hxV ((hs z hz).trans (hs x hxU).symm ▸ hz')

/-- Every sober strongly locally homogeneous space is locally Hausdorff. -/
theorem op11368 : ¬ FrontierMined.RankedTriple0526 := by
  rintro ⟨X, _, hl, _, _⟩
  have := t2Space (X := X)
  exact hl ⟨fun x ↦ ⟨univ, univ_mem, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Resolved.SoberHomogeneous
