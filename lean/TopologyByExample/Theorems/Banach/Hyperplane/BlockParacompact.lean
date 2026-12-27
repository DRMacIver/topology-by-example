/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.BlockBasis
public import TopologyByExample.Theorems.BiconnectedBridgeParacompact

/-!
# Paracompactness of the refined product

Group basic open refinements by the length and content of the
initial part of the code, the index in a countable parameter
basis, and the threshold for missing labels. The countable
subunion lemma leaves only countably many choices within each
group. Different initial parts of the same length are separated
by clopen cylinders, yielding a σ-locally finite refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach.Hyperplane.Domain

variable {I K : Type*} {A : Assignment I} [TopologicalSpace K] {w : Bounds K}

/-- Countably many finite restrictions suffice for any fixed
cylinder and parameter set. -/
theorem select_basic (U : Set (Set (Domain A w))) {n : ℕ} (s : Fin n → Entry I)
    (V : Set K) (k : ℕ) :
    ∃ f : ℕ → Finset I, ∀ x : Domain A w, ∀ F, x ∈ basic s V k F →
      (∃ O ∈ U, basic s V k F ⊆ O) →
        ∃ j, x ∈ basic s V k (f j) ∧ ∃ O ∈ U, basic s V k (f j) ⊆ O := by
  let 𝒜 := {F : Finset I | ∃ O ∈ U, basic s V k F ⊆ O}
  obtain ⟨𝒞, hc, hct, hcov⟩ := Assignment.countable_subfamily
    (fun x : Domain A w ↦ w.admissible x.code x.param
      (show 0 < 1 / ((k : ℝ) + 1) by positivity)) 𝒜
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hct
  refine ⟨f, fun x F hx ho ↦ ?_⟩
  obtain ⟨D, hd, he⟩ := hcov x F ho (fun i hi ↦ (hx.2 i hi).not_ge)
  obtain ⟨j, rfl⟩ := hf hd
  exact ⟨j, ⟨hx.1, fun i hi ↦ lt_of_not_ge (he i hi)⟩, hc hd⟩

/-- Any one basic set per initial code of fixed length gives a
locally finite family. -/
theorem locallyFinite_basic (U : Set (Set (Domain A w))) (n : ℕ)
    (V : Set K) (k : ℕ) (f : (Fin n → Entry I) → Finset I) :
    LocallyFinite fun W : {W : Set (Domain A w) | ∃ s, W = basic s V k (f s) ∧
      ∃ O ∈ U, W ⊆ O} ↦ (W : Set (Domain A w)) := by
  intro x
  let C := {y : Domain A w | initial n y.code = initial n x.code}
  have ho : IsOpen C := (isOpen_initial _).preimage continuous_base.fst
  refine ⟨C, ho.mem_nhds rfl, Set.Subsingleton.finite ?_⟩
  let D : Set (Domain A w) := basic (initial n x.code) V k (f (initial n x.code))
  have he (W : Set (Domain A w)) (h : ∃ s, W = basic s V k (f s) ∧ ∃ O ∈ U, W ⊆ O)
      (hw : (W ∩ C).Nonempty) : W = D := by
    obtain ⟨s, rfl, -⟩ := h
    obtain ⟨y, hy, hcy⟩ := hw
    have hs : s = initial n x.code := hy.1.1.symm.trans hcy
    rw [hs]
  intro W hW W' hW'
  exact Subtype.ext ((he _ W.property hW).trans (he _ W'.property hW').symm)

/-- The refined product is paracompact for regular second countable
parameters. No compactness hypothesis on the space of codes is needed. -/
theorem paracompactSpace [SecondCountableTopology K] [RegularSpace K] :
    ParacompactSpace (Domain A w) := by
  classical
  obtain ⟨V, hv⟩ := exists_seq_basis K
  apply paracompactSpace_of_sigma_locallyFinite
  intro U ho hcov
  choose f hf using fun (n i k : ℕ) (s : Fin n → Entry I) ↦ select_basic U s (V i) k
  obtain ⟨p, hp⟩ : ∃ p : ℕ → ℕ × ℕ × ℕ × ℕ, Function.Surjective p :=
    countable_iff_exists_surjective.mp inferInstance
  let family (n i k j : ℕ) := {W : Set (Domain A w) |
    ∃ s, W = basic s (V i) k (f n i k s j) ∧ ∃ O ∈ U, W ⊆ O}
  refine ⟨fun l ↦ family (p l).1 (p l).2.1 (p l).2.2.1 (p l).2.2.2, ?_,
    iUnion_eq_univ_iff.mpr fun x ↦ ?_, fun l ↦ locallyFinite_basic U _ _ _ _, ?_⟩
  · rintro l _ ⟨s, rfl, -⟩
    exact isOpen_basic _ (hv.isOpen (mem_range_self _)) _ _
  · obtain ⟨O, hu, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x)
    obtain ⟨n, i, k, F, hF, hf'⟩ := exists_basic (ho O hu) hx hv
    obtain ⟨j, hj, hj'⟩ := hf n i k _ x F hF ⟨O, hu, hf'⟩
    obtain ⟨l, hl⟩ := hp (n, i, k, j)
    refine ⟨l, mem_sUnion.mpr ⟨_, ?_, hj⟩⟩
    simp only [hl]
    exact ⟨_, rfl, hj'⟩
  · rintro _ _ ⟨_, _, h⟩
    exact h

end TopologyByExample.Banach.Hyperplane.Domain
