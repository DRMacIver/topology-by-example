/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Data.Finset.Powerset

/-!
# Perturbing a finite family into general position

Place each new vector outside the finitely many proper subspaces spanned by smaller
families. The same argument works on the affine hyperplane of homogeneous coordinates,
since every relatively open patch of that hyperplane spans the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Module Topology

namespace TopologyByExample.EuclideanRecognition

variable {m d : ℕ}

private theorem position {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] (j : (Fin d → ℝ) → E) (hj : Continuous j)
    (hfull : ∀ P : Submodule ℝ E, (interior (j ⁻¹' (P : Set E))).Nonempty → P = ⊤)
    (v : Fin m → Fin d → ℝ) {ε : ℝ} (hε : 0 < ε) (s : Finset (Fin m)) :
    ∃ w : Fin m → Fin d → ℝ, (∀ i, dist (w i) (v i) < ε) ∧
      ∀ t : Finset (Fin m), t ⊆ s → t.card ≤ finrank ℝ E →
        LinearIndepOn ℝ (j ∘ w) (t : Set (Fin m)) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨v, fun i ↦ by simpa using hε, fun t ht _ ↦ ?_⟩
    rw [Finset.subset_empty.mp ht, Finset.coe_empty]
    exact linearIndepOn_empty ..
  | @insert i s hi ih =>
    obtain ⟨w, hw, hli⟩ := ih
    let J := {t : Finset (Fin m) // t.card < finrank ℝ E}
    let P (t : J) := Submodule.span ℝ ((j ∘ w) '' (t.val : Set (Fin m)))
    let U (t : J) := (j ⁻¹' (P t : Set E))ᶜ
    have ho (t : J) : IsOpen (U t) := ((P t).isClosed_of_finiteDimensional.preimage hj).isOpen_compl
    have hd (t : J) : Dense (U t) := by
      apply interior_eq_empty_iff_dense_compl.mp
      apply not_nonempty_iff_eq_empty.mp
      intro h
      have hr : finrank ℝ (P t) ≤ t.val.card := by
        refine (finrank_span_le_ncard _ (t.val.finite_toSet.image _)).trans ?_
        simpa only [ncard_coe_finset] using
          (ncard_image_le (f := j ∘ w) t.val.finite_toSet)
      rw [hfull _ h, finrank_top] at hr
      exact t.property.not_ge hr
    obtain ⟨y, hy, hy'⟩ := (dense_iInter_of_isOpen ho hd).inter_open_nonempty _
      Metric.isOpen_ball ⟨v i, Metric.mem_ball_self hε⟩
    let u := update w i y
    have he {t : Finset (Fin m)} (ht : t ⊆ s) :
        EqOn (j ∘ w) (j ∘ u) (t : Set (Fin m)) := by
      intro a ha
      have hne : a ≠ i := fun h ↦ hi (h ▸ ht ha)
      simp only [u, comp_apply, update_of_ne hne]
    refine ⟨u, ?_, fun t ht hc ↦ ?_⟩
    · intro a
      by_cases ha : a = i
      · subst a
        rwa [show u i = y from update_self _ _ _]
      · rw [show u a = w a from update_of_ne ha _ _]
        exact hw a
    by_cases hit : i ∈ t
    · have hs := Finset.subset_insert_iff.mp ht
      have hc' : (t.erase i).card < finrank ℝ E :=
        (Finset.card_erase_add_one hit).le.trans hc
      have ht' := (hli _ hs hc'.le).congr (he hs)
      have hn : j y ∉ P ⟨t.erase i, hc'⟩ := mem_iInter.mp hy' ⟨t.erase i, hc'⟩
      rw [← Finset.insert_erase hit, Finset.coe_insert]
      apply ht'.insert
      rw [← (he hs).image_eq, comp_apply, show u i = y from update_self _ _ _]
      exact hn
    · have hs := (Finset.subset_insert_iff_of_notMem hit).mp ht
      exact (hli _ hs hc).congr (he hs)

/-- Perturb a finite family in real dimension `d` so that any at most `d` of its members
are linearly independent. -/
theorem generalPosition (v : Fin m → Fin d → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ w : Fin m → Fin d → ℝ, (∀ i, dist (w i) (v i) < ε) ∧
      ∀ s : Finset (Fin m), s.card ≤ d → LinearIndependent ℝ (fun i : ↥s ↦ w i.val) := by
  obtain ⟨w, hw, h⟩ := position id continuous_id (fun P ↦ P.eq_top_of_nonempty_interior')
    v hε Finset.univ
  exact ⟨w, hw, fun s hs ↦ h s (Finset.subset_univ _) (by simpa using hs)⟩

private theorem span_patch (P : Submodule ℝ ((Fin d → ℝ) × ℝ))
    (h : (interior ((fun x ↦ (x, (1 : ℝ))) ⁻¹' (P : Set ((Fin d → ℝ) × ℝ)))).Nonempty) : P = ⊤ := by
  obtain ⟨p, hp⟩ := h
  have hp' := interior_subset hp
  change (p, (1 : ℝ)) ∈ P at hp'
  let V := P.comap (LinearMap.inl ℝ (Fin d → ℝ) ℝ)
  have hv : V = ⊤ := by
    apply V.eq_top_of_nonempty_interior'
    refine ⟨0, mem_interior_iff_mem_nhds.mpr ?_⟩
    have hc : ContinuousAt (fun x ↦ x + p) 0 := continuousAt_id.add continuousAt_const
    have hm := hc.preimage_mem_nhds (show (fun x ↦ (x, (1 : ℝ))) ⁻¹' ↑P ∈ 𝓝 (0 + p) by
      rw [zero_add]
      exact mem_interior_iff_mem_nhds.mp hp)
    refine Filter.mem_of_superset hm fun x hx ↦ ?_
    have ht : (x + p, (1 : ℝ)) ∈ P := hx
    change (x, (0 : ℝ)) ∈ P
    simpa using P.sub_mem ht hp'
  apply Submodule.eq_top_iff'.mpr
  rintro ⟨x, t⟩
  have hz : x - t • p ∈ V := hv.symm ▸ Submodule.mem_top
  change (x - t • p, (0 : ℝ)) ∈ P at hz
  simpa using P.add_mem hz (P.smul_mem t hp')

/-- Perturb a finite family in real dimension `d` so that any at most `d + 1` of its members
are affinely independent, expressed as linear independence in homogeneous coordinates. -/
theorem generalPositionAffine (v : Fin m → Fin d → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ w : Fin m → Fin d → ℝ, (∀ i, dist (w i) (v i) < ε) ∧
      ∀ s : Finset (Fin m), s.card ≤ d + 1 →
        LinearIndependent ℝ (fun i : ↥s ↦ (w i.val, (1 : ℝ))) := by
  obtain ⟨w, hw, h⟩ := position (fun x ↦ (x, (1 : ℝ)))
    (continuous_id.prodMk continuous_const) span_patch v hε Finset.univ
  exact ⟨w, hw, fun s hs ↦ h s (Finset.subset_univ _) (by simpa using hs)⟩

end TopologyByExample.EuclideanRecognition
