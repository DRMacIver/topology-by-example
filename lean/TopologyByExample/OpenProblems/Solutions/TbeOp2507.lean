/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bula.Sections
public import TopologyByExample.OpenProblems.Solutions.Bula.CompactSection

/-!
# A proper upper semicontinuous compact-valued selection

Project the graph of the given lower semicontinuous map onto the base. This is an
open map with compact crowded fibers. Of two disjoint closed sections, retain one
as a point to omit in each fiber. Its complement contains an upper semicontinuous
compact-valued section, as in Gutev and Valov, *Open maps having the Bula property*,
Fund. Math. 205 (2009), Corollary 4.4.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2507

/-- The proper upper semicontinuous selection asked for in Problem 3.4. -/
theorem proved : Opit2Ch57To70.NorthBayGutevLscPerfectCompactValuedProperUscSelection := by
  classical
  intro X Y _ _ _ _ hc φ hφ hp
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  let Z := {p : Y × X // p.2 ∈ φ p.1}
  let f (z : Z) := z.val.1
  let q (z : Z) := z.val.2
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hq : Continuous q := continuous_snd.comp continuous_subtypeVal
  have hs : Function.Surjective f := fun y ↦ by
    obtain ⟨x,hx⟩ := (hφ.1 y).2
    exact ⟨⟨(y,x),hx⟩,rfl⟩
  have ho : IsOpenMap f := by
    intro U hU
    obtain ⟨O,hO,rfl⟩ := isOpen_induced_iff.mp hU
    apply isOpen_iff_mem_nhds.mpr
    rintro _ ⟨z,hz,rfl⟩
    obtain ⟨V,W,hV,hW,hy,hx,hprod⟩ := isOpen_prod_iff.mp hO _ _ hz
    filter_upwards [hV.mem_nhds hy, (hφ.2 W hW).mem_nhds (show (φ (f z) ∩ W).Nonempty from
      ⟨q z,z.property,hx⟩)] with t ht h
    obtain ⟨u,hu,hw⟩ := h
    exact ⟨⟨(t,u),hu⟩,hprod ⟨ht,hw⟩,rfl⟩
  have hcrow : Bula.CrowdedFibers f := by
    intro z U hU hz
    obtain ⟨O,hO,rfl⟩ := isOpen_induced_iff.mp hU
    obtain ⟨V,W,_,hW,hy,hx,hprod⟩ := isOpen_prod_iff.mp hO _ _ hz
    obtain ⟨u,⟨hu,hw⟩,hne⟩ := hp (f z) (q z) z.property W hW hx
    exact ⟨⟨(f z,u),hu⟩,hprod ⟨hy,hw⟩,rfl,fun h ↦ hne (congrArg q h)⟩
  have hk (y : Y) : IsCompact (f ⁻¹' {y}) := by
    let e (a : φ y) : Z := ⟨(y,a.val),a.property⟩
    have he : Continuous e := (continuous_const.prodMk continuous_subtypeVal).subtype_mk _
    have heq : range e = f ⁻¹' {y} := by
      ext z
      constructor
      · rintro ⟨a,rfl⟩
        rfl
      · rcases z with ⟨⟨t,x⟩,hx⟩
        rintro (rfl : t = y)
        exact ⟨⟨x,hx⟩,rfl⟩
    have : CompactSpace (φ y) := isCompact_iff_compactSpace.mp (hφ.1 y).1
    exact heq ▸ isCompact_range he
  obtain ⟨F,H,_,hH,hd,hF,himg⟩ := Bula.sections hc hf ho hs hcrow
  have hs' : f '' Hᶜ = univ := eq_univ_of_subset (image_mono hd.subset_compl_right) hF
  obtain ⟨K,hK,hu⟩ := Bula.compact_section hf ho hk hH.isOpen_compl hs'
  refine ⟨fun y ↦ q '' K y,⟨fun y ↦ ⟨(hK y).1.image hq,(hK y).2.1.image q⟩,
    fun U hU ↦ ?_⟩,?_⟩
  · simpa only [image_subset_iff] using hu (q ⁻¹' U) (hU.preimage hq)
  · intro y
    constructor
    · rintro _ ⟨z,hz,rfl⟩
      have he : f z = y := ((hK y).2.2 hz).2
      exact he ▸ z.property
    · obtain ⟨z,hz,hy⟩ := eq_univ_iff_forall.mp himg y
      refine ⟨q z,?_,?_⟩
      · exact hy ▸ z.property
      · rintro ⟨w,hw,he⟩
        have hwy : f w = y := ((hK y).2.2 hw).2
        have eqw : w = z := Subtype.ext (Prod.ext (hwy.trans hy.symm) he)
        exact ((hK y).2.2 hw).1 (eqw ▸ hz)

end TopologyByExample.OpenProblems.Solutions.TbeOp2507
