/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.FrechetPointExtensions
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.UniqueSequentialLimits
import all TopologyByExample.Operators.FrechetPointExtensions

/-!
# Selections at infinity

For a KC space the point at infinity has countable character exactly
when the space is hemicompact. A countable base at infinity suffices
to extend strong and strict selection. We also treat compact and
anticompact spaces without separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.SequenceCompactification

open CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- For a KC space the point at infinity has a countable neighbourhood
base exactly when the space has a countable cofinal family of compacta. -/
theorem countablyGenerated_iff [KCSpace X] :
    (𝓝 (∞ : OnePoint X)).IsCountablyGenerated ↔ Hemicompact X := by
  constructor
  · intro h
    obtain ⟨K, hk, hb⟩ := (hasBasis_nhds_infty (X := X)).exists_antitone_subbasis
    refine ⟨K, fun n ↦ (hk n).2, fun A ha ↦ ?_⟩
    have hu := (isOpen_compl_image_coe.mpr ⟨KCSpace.isClosed_of_isCompact A ha, ha⟩).mem_nhds
      (show (∞ : OnePoint X) ∈ ((↑) '' A : Set (OnePoint X))ᶜ from infty_notMem_image_coe)
    obtain ⟨n, _, hn⟩ := hb.toHasBasis.mem_iff.mp hu
    refine ⟨n, fun x hx ↦ by_contra fun he ↦ ?_⟩
    exact hn (Or.inl ⟨x, he, rfl⟩) (mem_image_of_mem _ hx)
  intro h
  obtain ⟨K, hk, hc⟩ := h.out
  have hb : (𝓝 (∞ : OnePoint X)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ ((↑) '' (K n)ᶜ : Set (OnePoint X)) ∪ {∞}) := by
    apply hasBasis_nhds_infty.to_hasBasis
    · intro A ha
      obtain ⟨n, hn⟩ := hc _ ha.2
      exact ⟨n, trivial, union_subset_union_left _ (image_mono (compl_subset_compl.mpr hn))⟩
    exact fun n _ ↦ ⟨K n, ⟨KCSpace.isClosed_of_isCompact _ (hk n), hk n⟩, Subset.rfl⟩
  exact hb.isCountablyGenerated

/-- The KC hypothesis turns first countability of the compactification
into first countability and hemicompactness of the original space. -/
theorem first_iff [KCSpace X] : FirstCountableTopology (OnePoint X) ↔
    FirstCountableTopology X ∧ Hemicompact X := by
  refine ⟨fun _ ↦ ⟨isOpenEmbedding_coe.isEmbedding.isInducing.firstCountableTopology,
    countablyGenerated_iff.mp inferInstance⟩, ?_⟩
  rintro ⟨h, hc⟩
  constructor
  intro y
  induction y using OnePoint.rec with
  | infty => exact countablyGenerated_iff.mpr hc
  | coe x => rw [nhds_coe_eq]; infer_instance

private theorem strict_infty [KCSpace X] [Hemicompact X]
    (A : ℕ → Set (OnePoint X)) (hx : ∀ n, ∞ ∈ closure (A n)) :
    ∃ a : ℕ → OnePoint X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 ∞) := by
  have := countablyGenerated_iff.mpr (inferInstance : Hemicompact X)
  obtain ⟨V, hV⟩ := (𝓝 (∞ : OnePoint X)).exists_antitone_basis
  choose a ha hm using fun n ↦ mem_closure_iff_nhds.mp (hx n) _ (hV.mem n)
  refine ⟨a, hm, hV.toHasBasis.tendsto_right_iff.mpr fun n _ ↦ ?_⟩
  exact (eventually_ge_atTop n).mono fun i hi ↦ hV.antitone hi (ha i)

/-- A hemicompact KC space retains strong selection after compactification. -/
theorem strong_hemi [KCSpace X] [Hemicompact X] (h : StronglyFrechetUrysohn X) :
    StronglyFrechetUrysohn (OnePoint X) := by
  intro A y hd hy
  induction y using OnePoint.rec with
  | infty => exact strict_infty A hy
  | coe x => exact h.at_open_image continuous_coe isOpenMap_coe A x hd hy

/-- The point at infinity of a hemicompact KC space is first countable,
so the compactification retains the Fréchet–Urysohn property. -/
theorem frechet_hemi [KCSpace X] [Hemicompact X] [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (OnePoint X) := by
  constructor
  intro A y hy
  induction y using OnePoint.rec with
  | infty => exact strict_infty (fun _ ↦ A) (fun _ ↦ hy)
  | coe x =>
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp
      (show x ∈ closure (((↑) : X → OnePoint X) ⁻¹' A) from
        isOpenMap_coe.preimage_closure_subset_closure_preimage hy)
    exact ⟨fun n ↦ u n, hu, (continuous_coe.tendsto x).comp ht⟩

/-- A hemicompact KC space retains strict selection after compactification. -/
theorem strict_hemi [KCSpace X] [Hemicompact X] (h : StrictlyFrechetUrysohn X) :
    StrictlyFrechetUrysohn (OnePoint X) := by
  intro A y hy
  induction y using OnePoint.rec with
  | infty => exact strict_infty A hy
  | coe x => exact h.at_open_image continuous_coe isOpenMap_coe A x hy

/-- The compactification reflects strong selection. -/
theorem strong_reflect (h : StronglyFrechetUrysohn (OnePoint X)) :
    StronglyFrechetUrysohn X := h.inducing isOpenEmbedding_coe.isEmbedding.isInducing

/-- The compactification reflects strict selection. -/
theorem strict_reflect (h : StrictlyFrechetUrysohn (OnePoint X)) :
    StrictlyFrechetUrysohn X := h.inducing isOpenEmbedding_coe.isEmbedding.isInducing

private theorem outside (h : CompactSpace X ∨ AnticompactSpace X) (y : OnePoint X)
    (hy : y ∉ range ((↑) : X → OnePoint X)) : IsOpen {y} ∨ cofinite ≤ 𝓝 y := by
  rw [OnePoint.notMem_range_coe_iff.mp hy]
  rcases h with h | h
  · left
    rw [OnePoint.isOpen_iff_of_mem (mem_singleton _), coe_preimage_infty, compl_empty]
    exact ⟨isClosed_univ, isCompact_univ⟩
  right
  intro N hn
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
  have hf := h.finite_of_isCompact _ ((isOpen_iff_of_mem hx).mp ho).2
  rw [mem_cofinite]
  refine (hf.image ((↑) : X → OnePoint X)).subset fun z hz ↦ ?_
  induction z using OnePoint.rec with
  | infty => exact False.elim (hz (hu hx))
  | coe x => exact ⟨x, fun he ↦ hz (hu he), rfl⟩

/-- The compactification of a compact or anticompact space has exactly
the same α-properties as the original space. -/
theorem alpha_iff {k : Alpha.Kind} (h : CompactSpace X ∨ AnticompactSpace X) :
    Alpha.Space k (OnePoint X) ↔ Alpha.Space k X :=
  Alpha.finite_extension isOpenEmbedding_coe.isEmbedding
    (by rw [compl_range_coe]; exact finite_singleton _) (outside h)

/-- All five α-properties pass to the original open subspace. -/
theorem alpha_reflect {k : Alpha.Kind} (h : Alpha.Space k (OnePoint X)) : Alpha.Space k X :=
  Alpha.of_embedding isOpenEmbedding_coe.isEmbedding

/-- The compactification of a compact or anticompact Fréchet–Urysohn space
is Fréchet–Urysohn. -/
theorem frechet [FrechetUrysohnSpace X] (h : CompactSpace X ∨ AnticompactSpace X) :
    FrechetUrysohnSpace (OnePoint X) :=
  frechet_open isOpenEmbedding_coe (outside h)

/-- The compactification of a compact or anticompact space retains strong selection. -/
theorem strong (h : CompactSpace X ∨ AnticompactSpace X) (hs : StronglyFrechetUrysohn X) :
    StronglyFrechetUrysohn (OnePoint X) := by
  have := hs.frechet
  have := frechet h
  have := (alpha_iff h).mpr hs.alphaFour
  exact StronglyFrechetUrysohn.of_alphaFour

/-- The compactification of a compact or anticompact space retains strict selection. -/
theorem strict (h : CompactSpace X ∨ AnticompactSpace X) (hs : StrictlyFrechetUrysohn X) :
    StrictlyFrechetUrysohn (OnePoint X) := by
  have := hs.frechet
  have := frechet h
  have := (alpha_iff h).mpr hs.alphaTwo
  exact StrictlyFrechetUrysohn.of_alphaTwo

end TopologyByExample.SequenceCompactification
