/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.ClopenHomeoGroup
public import TopologyByExample.Theorems.CompactOpenHomeoProducts

/-!
# The deleted rational Bernstein–Niemytzki corkscrew

A horizontal cut at an irrational height exhibits a clopen product with the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5970

open Set Topology HomeoGroups S2MillerRefinements S2MillerRefinements.RatNiemytzki
open DoubleJones.Data.DeletedSpace

private abbrev Above (a : ℝ) := {q : ℚ // a < (q : ℝ)}

private def band (a : ℝ) := {p : RatNiemytzki | a < p.val.toPlane.2}

private noncomputable def point (a : ℝ) (ha : 0 < a) (z : ℚ × Above a) : RatNiemytzki :=
  ratPt z.1 z.2.val (by exact_mod_cast (ha.trans z.2.property))

private theorem embedding (a : ℝ) (ha : 0 < a) : IsEmbedding (point a ha) := by
  apply IsEmbedding.subtypeVal.of_comp_iff.mp
  let f : ℚ × Above a → {q : ℝ × ℝ // 0 < q.2} :=
    fun z ↦ ⟨((z.1 : ℝ), (z.2.val : ℝ)), ha.trans z.2.property⟩
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.of_comp_iff.mp
    (Rat.isEmbedding_coe_real.prodMap (Rat.isEmbedding_coe_real.comp IsEmbedding.subtypeVal))
  have he : Subtype.val ∘ point a ha = Niemytzki.ofUpper ∘ f := by
    funext z
    apply Niemytzki.toPlane_injective
    simp [point, toPlane_ratPt, Niemytzki.toPlane_ofUpper, f]
  rw [he]
  exact Niemytzki.isOpenEmbedding_ofUpper.isEmbedding.comp hf

private theorem range_point (a : ℝ) (ha : 0 < a) : range (point a ha) = band a := by
  ext p
  constructor
  · rintro ⟨z, rfl⟩
    change a < (point a ha z).val.toPlane.2
    simpa [point, toPlane_ratPt] using z.2.property
  · intro hp
    have h : a < p.val.toPlane.2 := hp
    obtain ⟨x, y, hx, hy⟩ := p.property.resolve_left (ne_of_gt (ha.trans h))
    refine ⟨(x, ⟨y, hy ▸ h⟩), Subtype.ext (Niemytzki.toPlane_injective ?_)⟩
    simp only [point, toPlane_ratPt]
    exact Prod.ext hx.symm hy.symm

private theorem clopen (a : ℝ) (ha : 0 < a) (hn : a ∉ range ((↑) : ℚ → ℝ)) :
    IsClopen (chart ratNiemytzkiGluing 0 '' band a) := by
  let d := ratNiemytzkiGluing
  let f (p : RatNiemytzki) := p.val.toPlane.2
  have hf : Continuous f := (Niemytzki.continuous_toPlane.comp continuous_subtypeVal).snd
  have he : band a = f ⁻¹' Ici a := by
    ext p
    refine ⟨fun h ↦ (show a < f p from h).le, fun h ↦ lt_of_le_of_ne h ?_⟩
    intro heq
    have hp : 0 < p.val.toPlane.2 := ha.trans_eq heq
    obtain ⟨_, y, _, hy⟩ := p.property.resolve_left hp.ne'
    exact hn ⟨y, (heq.trans hy).symm⟩
  have hc : IsClosed (band a) := he ▸ isClosed_Ici.preimage hf
  have ho : IsOpen (band a) := isOpen_Ioi.preimage hf
  have hd (S : Set ℝ) : Disjoint (band a) (axisPt '' S) := by
    rw [disjoint_left]
    rintro _ hp ⟨x, _, rfl⟩
    change a < (axisPt x).val.toPlane.2 at hp
    rw [toPlane_axisPt] at hp
    exact ha.not_gt hp
  refine ⟨(closedEmbedding_chart d 0).isClosedMap _ hc, ?_⟩
  rw [(isOpenEmbedding_val d).isOpen_iff_image_isOpen, image_image]
  exact d.isOpen_chart_image ho (hd _) (hd _) 0

/-- The compact-open topology does not make the homeomorphisms a topological group. -/
theorem not_compactOpenHomeoGroup :
    ¬ CompactOpenHomeoGroup S2MillerRefinements.DeletedRatNiemytzkiCorkscrew := by
  intro h
  obtain ⟨a, ha, hn⟩ : ∃ a ∈ Ioo (0 : ℝ) 1, a ∉ range ((↑) : ℚ → ℝ) := by
    apply not_subset.mp
    intro h'
    have h'' := (countable_range ((↑) : ℚ → ℝ)).mono h'
    norm_num at h''
  have : Nonempty (Above a) := ⟨⟨1, by simpa using ha.2⟩⟩
  let d := ratNiemytzkiGluing
  have hd : CompactOpenHomeoGroup d.DeletedSpace := h
  have hi := (closedEmbedding_chart d 0).isEmbedding.comp (embedding a ha.1)
  have he := hi.toHomeomorph
  rw [Set.range_comp, range_point] at he
  exact rat_prod_not_compactOpenHomeoGroup ((Homeomorph.compactOpenHomeoGroup_iff he).mpr
    (compactOpenHomeoGroup_of_isClopen (clopen a ha.1 hn)))

end TopologyByExample.OpenProblems.Solutions.TbeOp5970
