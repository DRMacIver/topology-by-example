/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Topology.ContinuousMap.Compact
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.EntangledProduct

/-!
# A perfectly normal compactum requiring fibres of size four

Under CH, take the product of the two nonmetrizable split intervals constructed for
TBE-OP-0580. Their joint projection to the plane has finite fibres. In the other
direction, every continuous map to a metric space is constant on a rectangle with
two distinct points on each side. This gives the negative consistency direction
of TBE-OP-0783.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileFourFibre

open SplitUniversal

section Rectangle

variable {X Y M : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace M]
    [CompactSpace X] [CompactSpace Y] [MetrizableSpace M]

private theorem equal_sections (hX : ¬MetrizableSpace X) {g : X × Y → M} (hg : Continuous g) :
    ∃ a b : X, a ≠ b ∧ ∀ y, g (a, y) = g (b, y) := by
  let := metrizableSpaceMetric M
  let c : C(X, C(Y, M)) := ContinuousMap.curry ⟨g, hg⟩
  have h : ¬Function.Injective c := fun hi ↦
    hX (c.continuous.isClosedEmbedding hi).isEmbedding.metrizableSpace
  unfold Function.Injective at h
  push Not at h
  obtain ⟨a, b, he, hn⟩ := h
  exact ⟨a, b, hn, fun y ↦ congrArg (fun f : C(Y, M) ↦ f y) he⟩

/-- Every continuous map from a product of two nonmetrizable compacta to a metrizable
space is constant on a four-point rectangle. -/
public theorem constant_rectangle (hX : ¬MetrizableSpace X) (hY : ¬MetrizableSpace Y)
    {g : X × Y → M} (hg : Continuous g) :
    ∃ a b : X, ∃ c d : Y, a ≠ b ∧ c ≠ d ∧ {a, b} ×ˢ {c, d} ⊆ g ⁻¹' {g (a, c)} := by
  obtain ⟨a, b, hn, he⟩ := equal_sections hX hg
  obtain ⟨c, d, hm, hf⟩ := equal_sections hY (hg.comp continuous_swap)
  change ∀ x, g (x, c) = g (x, d) at hf
  refine ⟨a, b, c, d, hn, hm, ?_⟩
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  change g (x, y) = g (a, c)
  simp only [mem_insert_iff, mem_singleton_iff] at hx hy
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> simp [← he, ← hf]

end Rectangle

private theorem finite_fibre {e : OmegaOne → ℝ} (hu : ∀ i, e i ∈ Ioo (0 : ℝ) 1)
    (hi : Function.Injective e) (r : ℝ) : ((pos : Split e → ℝ) ⁻¹' {r}).Finite := by
  by_cases h : ∃ i, e i = r
  · obtain ⟨i, rfl⟩ := h
    exact (finite_range (half hu hi i)).subset fun x hx ↦
      ⟨side x i, (eq_half hu hi (show e i = pos x from Eq.symm hx)).symm⟩
  · refine Subsingleton.finite fun x hx y hy ↦ ?_
    change pos x = r at hx
    change pos y = r at hy
    refine ext_split (hx.trans hy.symm) fun i ↦ ?_
    rcases lt_or_gt_of_ne (show e i ≠ r from fun he ↦ h ⟨i, he⟩) with ht | ht
    · exact (side_of_gt (ht.trans_eq hx.symm)).trans (side_of_gt (ht.trans_eq hy.symm)).symm
    · exact (side_of_lt (hx.trans_lt ht)).trans (side_of_lt (hy.trans_lt ht)).symm

/-- Under CH, finite metrizable fibres do not suffice for a map of degree at most two. -/
public theorem op783 (ch : continuum.{0} = aleph 1) :
    ¬Opit2Ch01To17.GruenhageMoorePerfectCompactumMetricFibresImpliesTwoToOne := by
  obtain ⟨u, hu, hi, hp⟩ := EntangledProduct.exists_split_pair ch
  intro H
  let K := Split (u false) × Split (u true)
  let f : K → ℝ × ℝ := fun z ↦ (pos z.1, pos z.2)
  have hf : Continuous f :=
    (continuous_pos.comp continuous_fst).prodMk (continuous_pos.comp continuous_snd)
  have hM (y : ℝ × ℝ) : MetrizableSpace (f ⁻¹' {y}) := by
    have hF : (f ⁻¹' {y}).Finite :=
      ((finite_fibre (hu false) (hi false) y.1).prod
        (finite_fibre (hu true) (hi true) y.2)).subset fun z hz ↦
          Prod.mk.inj (show (pos z.1, pos z.2) = (y.1, y.2) from hz)
    have := hF.to_subtype
    infer_instance
  obtain ⟨M, _, g, _, hg, hcard⟩ := H K inferInstance inferInstance hp
    ⟨ℝ × ℝ, inferInstance, f, inferInstance, hf, hM⟩
  obtain ⟨a, b, c, d, ha, hc, hs⟩ := constant_rectangle (not_metrizable (hu false) (hi false))
    (not_metrizable (hu true) (hi true)) hg
  have h := (ncard_le_ncard hs (hcard _).1).trans (hcard _).2
  rw [ncard_prod, ncard_pair ha, ncard_pair hc] at h
  exact absurd h (by decide)

assert_standard_axioms op783

end TopologyByExample.OpenProblems.Resolved.ProfileFourFibre
