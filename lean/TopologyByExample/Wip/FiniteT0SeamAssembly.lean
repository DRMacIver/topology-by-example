/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SeamInjection
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Gluing two labelled double cylinders along their top circles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset.SmallOrders

open PerfectWedge AsphericalUnion Pi1Cert.Examples HomologyCert.Joined154

variable {d : Code} {m n : ℕ}

private theorem common_chart {l : List ℕ}
    (h : d.packedEmbedding circle4Code l (m &&& n) = true) :
    ∃ e : circle4Code.Space ≃ₜ ↥((↑(d.maskSet m) : Set d.Space) ∩ ↑(d.maskSet n)),
      ∀ x, (e x).val.val = l.getD x.val 0 := by
  obtain ⟨e, he⟩ := Code.chart h
  have eq : (↑(d.maskSet (m &&& n)) : Set d.Space) = ↑(d.maskSet m) ∩ ↑(d.maskSet n) := by
    ext x
    simp [Code.mem_maskSet]
  exact ⟨e.trans (Homeomorph.setCongr eq), he⟩

/-- The charts may parameterise the shared circle differently. -/
theorem assemble {u v l r : List ℕ}
    (hu : d.upperMask m = true) (hv : d.upperMask n = true)
    (hcov : m ||| n = 2 ^ d.n - 1)
    (ha : d.packedEmbedding code u m = true) (hb : d.packedEmbedding code v n = true)
    (hl : d.packedEmbedding circle4Code l (m &&& n) = true)
    (hr : d.packedEmbedding circle4Code r (m &&& n) = true)
    (cl : ∀ x : circle4Code.Space, l.getD x.val 0 = u.getD (150 + x.val) 0)
    (cr : ∀ x : circle4Code.Space, r.getD x.val 0 = v.getD (150 + x.val) 0) :
    (values false).Agrees d.Space := by
  let U := (↑(d.maskSet m) : Set d.Space)
  let V := (↑(d.maskSet n) : Set d.Space)
  have ou : IsOpen U := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    (Code.isUpperSet_of_upperMask hu)
  have ov : IsOpen V := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    (Code.isUpperSet_of_upperMask hv)
  have cov : U ∪ V = univ := by
    ext x
    have hx : x ∈ d.maskSet (m ||| n) := by rw [hcov, Code.maskSet_full]; exact Finset.mem_univ _
    simpa [U, V, Code.mem_maskSet] using hx
  obtain ⟨a, ea⟩ := Code.chart ha
  obtain ⟨b, eb⟩ := Code.chart hb
  obtain ⟨i, ei⟩ := common_chart hl
  obtain ⟨j, ej⟩ := common_chart hr
  have := circle4_pathConnectedSpace
  have := DoubleCylinder.connected sphereCircle bundleCircle
  let home := homeomorphOfOrderIso joinedIso
  have := home.surjective.pathConnectedSpace home.continuous
  have cu : PathConnectedSpace U := a.surjective.pathConnectedSpace a.continuous
  have cv : PathConnectedSpace V := b.surjective.pathConnectedSpace b.continuous
  let z := i (Classical.arbitrary _)
  have : PathConnectedSpace d.Space := by
    apply pathConnectedSpace_iff_univ.mpr
    rw [← cov]
    exact (isPathConnected_iff_pathConnectedSpace.mpr cu).union
      (isPathConnected_iff_pathConnectedSpace.mpr cv) ⟨z.val, z.property⟩
  apply seam ou ov cov (joined_homotopy.of_homeomorph a.symm)
    (joined_homotopy.of_homeomorph b.symm) i z
  · apply seam_injection _ i a.symm
    intro x
    apply a.injective
    rw [a.apply_symm_apply]
    exact Subtype.ext (Code.Space.ext (((ei x).trans (cl x)).trans
      (ea (label (DoubleCylinder.mid x))).symm))
  · apply seam_injection _ j b.symm
    intro x
    apply b.injective
    rw [b.apply_symm_apply]
    exact Subtype.ext (Code.Space.ext (((ej x).trans (cr x)).trans
      (eb (label (DoubleCylinder.mid x))).symm))

assert_standard_axioms assemble

end TopologyByExample.FinitePoset.SmallOrders
