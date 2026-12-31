/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFan
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.SparseTwin009

/-!
# Amalgamating convergent sequences in a compact fan

For a sequentially compact base, convergence of a sequence to the
apex forces the heights to tend to zero. This supplies the diagonal
cuts at the only point where first countability can fail.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open _root_.OnePoint
open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]

private noncomputable def low (U : Set I) : Set (Fan X) := fold '' (univ ×ˢ U)

private theorem low_subset {V : Set (Fan X)} (hv : V ∈ 𝓝 ∞) :
    ∃ U ∈ 𝓝 (0 : I), low U ⊆ V := by
  have h := (isCompact_univ (X := OnePoint X)).eventually_forall_of_forall_eventually
    (x₀ := (0 : I)) (P := fun t x ↦ fold (x, t) ∈ V) (by
      intro x _
      exact (continuous_fold.comp continuous_swap).continuousAt.eventually
        (show ∀ᶠ z in 𝓝 (fold (x, 0)), z ∈ V by rwa [fold_zero]))
  refine ⟨_, h, ?_⟩
  rintro _ ⟨⟨x, t⟩, ⟨hx, ht⟩, rfl⟩
  exact ht x hx

private theorem finite_high [SeqCompactSpace X] {S : Set (Fan X)}
    (hs : Alpha.Converges ∞ S) {U : Set I} (hu : U ∈ 𝓝 (0 : I)) :
    (S \ low U).Finite := by
  by_contra hi
  have ht : Alpha.Converges ∞ (S \ low U) :=
    fun V hv ↦ (hs V hv).subset fun _ h ↦ ⟨h.1.1, h.2⟩
  obtain ⟨f, -, hf, hlim⟩ := Alpha.tendsto_of_infinite ht hi
  have rep (n : ℕ) : ∃ p : X × I, fold (↑p.1, p.2) = f n := by
    obtain ⟨⟨x, t⟩, he⟩ := fold_surjective (f n)
    cases x with
    | infty =>
      exact ((hf n).2 ⟨(∞, 0), ⟨trivial, mem_of_mem_nhds hu⟩,
        (fold_zero _).trans ((fold_apex _).symm.trans he)⟩).elim
    | coe x => exact ⟨(x, t), he⟩
  choose p hp using rep
  obtain ⟨⟨x, t⟩, φ, hφ, htend⟩ := SeqCompactSpace.tendsto_subseq p
  have hg : Continuous (fun p : X × I ↦ ((↑p.1 : OnePoint X), p.2)) :=
    (OnePoint.continuous_coe.comp continuous_fst).prodMk continuous_snd
  have hc := (continuous_fold (X := X)).comp hg
  have he : fold (↑x, t) = (∞ : Fan X) := by
    refine tendsto_nhds_unique (hc.continuousAt.tendsto.comp htend) ?_
    simpa only [Function.comp_def, hp] using hlim.comp hφ.tendsto_atTop
  rcases cases_time t with rfl | ⟨s, rfl⟩
  · obtain ⟨n, hn⟩ := (htend.snd_nhds.eventually (eventually_mem_set.mpr hu)).exists
    exact (hf (φ n)).2 ⟨(↑(p (φ n)).1, (p (φ n)).2), ⟨trivial, hn⟩, hp _⟩
  · rw [fold_full] at he
    exact OnePoint.coe_ne_infty _ he

/-- A first countable, countably compact base gives an α₁ fan even
when the apex has uncountable character. -/
theorem alpha [FirstCountableTopology X] [CountablyCompactSpace X] :
    Alpha.Space .one (Fan X) := by
  constructor
  intro x S hs _
  change OnePoint (X × Height) at x
  cases x with
  | coe p =>
    apply Alpha.diagonal _ S hs
    intro T _
    rw [nhdsWithin, ← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
    infer_instance
  | infty =>
    obtain ⟨U, hu⟩ := (𝓝 (0 : I)).exists_antitone_basis
    let A := ⋃ n, S n ∩ low (U n)
    have ha : A ⊆ ⋃ n, S n := iUnion_mono fun _ ↦ inter_subset_left
    have hf (n) : (S n \ A).Finite :=
      (finite_high (hs n).2.2 (hu.mem n)).subset fun _ hz ↦
        ⟨hz.1, fun h ↦ hz.2 (mem_iUnion.mpr ⟨n, hz.1, h⟩)⟩
    refine ⟨A, ha, (countable_iUnion fun n ↦ (hs n).1).mono ha,
      ((hs 0).2.1.sdiff (hf 0)).mono
        (fun _ hz ↦ by by_contra k; exact hz.2 ⟨hz.1, k⟩), ?_, hf⟩
    intro V hv
    obtain ⟨W, hw, hsW⟩ := low_subset hv
    obtain ⟨N, hN⟩ := hu.mem_iff.mp hw
    refine ((finite_Iio N).biUnion (t := fun n ↦ S n \ V) fun n _ ↦
      (hs n).2.2 V hv).subset ?_
    rintro _ ⟨hz, hzV⟩
    obtain ⟨n, hzn, hzu⟩ := mem_iUnion.mp hz
    refine mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h : N ≤ n ↦ hzV (hsW ?_)), hzn, hzV⟩
    exact image_mono (prod_mono Subset.rfl ((hu.antitone h).trans hN)) hzu

end TopologyByExample.OstaszewskiFan
