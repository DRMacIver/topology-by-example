/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0843.Basic

/-!
# Transfer of σ-compactness under t-equivalence

An ultrafilter on points with witnesses in a compact family of tuples has a
limit. Pass first to a limit tuple, then use the finite control lemma to
obtain a limit point for which that tuple is a witness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]

/-- An ultrafilter containing every neighborhood of a finite set converges. -/
theorem has_limit (p : Ultrafilter A) (D : Finset A)
    (h : ∀ U, IsOpen U → (↑D : Set A) ⊆ U → U ∈ p) :
    ∃ a : A, (p : Filter A) ≤ 𝓝 a := by
  by_contra! hn
  have aux (d : D) : ∃ U : Set A, d.val ∈ U ∧ IsOpen U ∧ U ∉ p := by
    by_contra! h'
    exact hn d.val ((nhds_basis_opens _).ge_iff.mpr fun U hU ↦ h' U hU.1 hU.2)
  choose U hu ho hm using aux
  have ev : ∀ᶠ x in (p : Filter A), ∀ d, x ∉ U d :=
    eventually_all.mpr fun d ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hm d)
  have ev' : ∀ᶠ x in (p : Filter A), x ∈ ⋃ d, U d :=
    h _ (isOpen_iUnion ho) fun d hd ↦ mem_iUnion.mpr ⟨⟨d, hd⟩, hu _⟩
  obtain ⟨x, hx, hx'⟩ := (ev.and ev').exists
  obtain ⟨d, hd⟩ := mem_iUnion.mp hx'
  exact hx d hd

/-- Points with a witness in a restricted family of tuples. -/
def supported (e : CpSpace B ≃ₜ CpSpace A) (δ : ℝ) {n : ℕ} (K : Set (Fin n → B)) : Set A :=
  {a | ∃ z ∈ K, Witness e δ a (range z)}

theorem compact_supported [T35Space A] [Nonempty B] (e : CpSpace B ≃ₜ CpSpace A)
    {δ : ℝ} (hδ : 0 < δ) {n : ℕ} {K : Set (Fin n → B)} (hK : IsCompact K) :
    IsCompact (supported e δ K) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro p hp
  choose! w hK' hw using fun a (ha : a ∈ supported e δ K) ↦
    show ∃ z ∈ K, Witness e δ a (range z) from ha
  have ev : ∀ᶠ a in (p : Filter A), a ∈ supported e δ K := hp
  have hmap : K ∈ Ultrafilter.map w p := Ultrafilter.mem_map.mpr (ev.mono hK')
  obtain ⟨z, hz, hz'⟩ := isCompact_iff_ultrafilter_le_nhds'.mp hK _ hmap
  rw [Ultrafilter.coe_map] at hz'
  have hwz : Tendsto w (p : Filter A) (𝓝 z) := hz'
  have ht (g : CpSpace B) (hg : g ∈ small (range z) δ) :
      ∀ᶠ b in (p : Filter A), b ∉ bad e g := by
    have aux : ∀ᶠ b in (p : Filter A), ∀ j, |g.val (w b j)| < δ :=
      eventually_all.mpr fun j ↦ (tendsto_pi_nhds.mp hwz j).eventually
        ((isOpen_lt g.property.abs continuous_const).mem_nhds (hg _ (mem_range_self j)))
    filter_upwards [ev, aux] with b hb hb'
    apply hw b hb g
    rintro _ ⟨j, rfl⟩
    exact hb' j
  obtain ⟨D, hD⟩ := finite_control e hδ (Finset.univ.image z)
  obtain ⟨a, ha⟩ := has_limit p D (by
    intro U hu hd
    obtain ⟨g, hg, hg'⟩ := hD U hu hd
    have hs : g ∈ small (range z) δ := by simpa using hg
    exact (ht g hs).mono fun b hb ↦ by_contra fun hn ↦ hb (hg' b hn))
  refine ⟨a, ⟨z, hz, fun g hg hbad ↦ ?_⟩, ha⟩
  have he : ∀ᶠ b in (p : Filter A), b ∈ bad e g := ha ((isOpen_bad e g).mem_nhds hbad)
  obtain ⟨b, hb, hb'⟩ := (he.and (ht g hg)).exists
  exact hb' hb

/-- A homeomorphism of pointwise function spaces transfers σ-compactness
between the underlying spaces. -/
theorem sigma_of_homeo [T35Space A] [Nonempty B] [SigmaCompactSpace B]
    (e : CpSpace B ≃ₜ CpSpace A) : SigmaCompactSpace A := by
  classical
  let S (i : ℕ × ℕ × ℕ) := supported e (1 / ((i.1 : ℝ) + 1))
    (compactCovering (Fin i.2.1 → B) i.2.2)
  have he : ⋃ i, S i = Set.univ := by
    refine eq_univ_of_forall fun a ↦ ?_
    obtain ⟨m, F, hw⟩ := has_witness e a
    let z (j : Fin F.card) := (F.equivFin.symm j).val
    obtain ⟨k, hk⟩ := exists_mem_compactCovering z
    refine mem_iUnion.mpr ⟨(m, F.card, k), z, hk, hw.mono ?_⟩
    intro x hx
    exact ⟨F.equivFin ⟨x, hx⟩, by simp [z]⟩
  refine ⟨he ▸ isSigmaCompact_iUnion S fun i ↦ ?_⟩
  exact (compact_supported e (by positivity) (isCompact_compactCovering _ _)).isSigmaCompact

/-- On a finite T₁ space every real function is continuous. -/
theorem sigma_of_finite (X : Type) [TopologicalSpace X] [T1Space X] [Finite X] :
    SigmaCompactSpace (CpSpace X) := by
  let f (g : X → ℝ) : CpSpace X := ⟨g, continuous_of_discreteTopology⟩
  have hf : Continuous f := continuous_id.subtype_mk _
  have hs : Surjective f := fun g ↦ ⟨g.val, rfl⟩
  exact ⟨by rw [← hs.range_eq, ← image_univ]; exact isSigmaCompact_univ.image hf⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843
