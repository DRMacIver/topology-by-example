/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Dichotomy
public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Incompatible
public import TopologyByExample.OpenProblems.Resolved.RemoteBoolean.Core
public import Mathlib.Data.Finset.Range

/-!
# Local compact bounds and escaping sequences

If a closed subspace of a countable space fails to be compact, enumerate
a cover without a finite subcover and escape its successive initial
segments. This gives the sequences needed for the network alternative.

If each member of a capturing family has compact closure near the identity,
countably many compact sets capture sequences throughout the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

variable {X : Type} [TopologicalSpace X]

open QagtPartQ3

/-- A closed noncompact subspace admits a sequence without a convergent subsequence. -/
theorem escape [Countable X] {S : Set X} (hc : IsClosed S) (hn : ¬ IsCompact S) :
    ∃ d : ℕ → X, (∀ n, d n ∈ S) ∧
      ∀ x (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d ∘ p) atTop (𝓝 x) := by
  classical
  have hne : S.Nonempty := ne_empty_iff_nonempty.mp (by
    rintro rfl
    exact hn isCompact_empty)
  rw [isCompact_iff_finite_subcover] at hn
  push Not at hn
  obtain ⟨ι, U, ho, hu, hf⟩ := hn
  obtain ⟨g, hg⟩ := (to_countable S).exists_eq_range hne
  choose k hk using fun n ↦ mem_iUnion.mp (hu (show g n ∈ S from hg.symm ▸ mem_range_self n))
  choose d hd he using fun n ↦ not_subset.mp (hf ((Finset.range (n + 1)).image k))
  refine ⟨d, hd, fun x p hp ht ↦ ?_⟩
  have hx : x ∈ range g := hg ▸ hc.mem_of_tendsto ht (.of_forall (fun n ↦ hd (p n)))
  obtain ⟨m, rfl⟩ := hx
  obtain ⟨n, hn, h⟩ := ((hp.tendsto_atTop.eventually (eventually_ge_atTop m)).and
    (ht.eventually ((ho _).eventually_mem (hk m)))).exists
  exact he (p n) (mem_biUnion (Finset.mem_image_of_mem k
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))) h)

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [Countable G]

/-- Compact closure in some neighborhood of the identity. -/
def BoundedNear (A : Set G) : Prop :=
  ∃ U ∈ 𝓝 (1 : G), IsCompact (closure (A ∩ U))

/-- Failure of a compact bound gives the escaping rows, even after
shrinking to an arbitrary neighborhood. -/
theorem network_escapes (hn : Network (1 : G) BoundedNear) :
    ∃ H : ℕ → Set G, (∀ i, 1 ∈ H i) ∧ (∀ V ∈ 𝓝 (1 : G), ∃ i, H i ⊆ V) ∧
      ∀ i, ∀ V ∈ 𝓝 (1 : G), ∃ d : ℕ → G, (∀ n, d n ∈ H i ∩ V) ∧
        ∀ x (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d ∘ p) atTop (𝓝 x) := by
  obtain ⟨A, ha, hn⟩ := hn
  refine ⟨fun i ↦ insert 1 (closure (A i)), fun i ↦ mem_insert _ _, fun V hv ↦ ?_,
    fun i V hv ↦ ?_⟩
  · obtain ⟨U, hu, hc', hs⟩ := exists_mem_nhds_isClosed_subset hv
    obtain ⟨i, hi⟩ := hn U hu
    exact ⟨i, insert_subset (mem_of_mem_nhds hv) ((closure_minimal hi hc').trans hs)⟩
  obtain ⟨U, hu, hc, hs⟩ := exists_mem_nhds_isClosed_subset hv
  obtain ⟨d, hd, ht⟩ := escape (S := closure (A i ∩ U)) isClosed_closure
    (fun h ↦ ha i ⟨U, hu, h⟩)
  exact ⟨d, fun k ↦ ⟨Or.inr (closure_mono inter_subset_left (hd k)),
    hs (closure_minimal inter_subset_right hc (hd k))⟩, ht⟩

/-- Compact bounds on the capturing family give a countable compact
cover determining the sequential coreflection. -/
theorem core_of_capture [T2Space G] (ha : Captures (1 : G) BoundedNear) :
    @IsKOmegaSpace G (seqCoreflectionTop G) := by
  classical
  obtain ⟨A, ha, hs⟩ := ha
  choose V hv hc using ha
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ × G × Finset G)
  let K (i : ℕ) (x : G) (F : Finset G) :=
    (fun z ↦ x * z) '' closure (A i ∩ V i) ∪ ↑F
  let L := fun n ↦ K (f n).1 (f n).2.1 (f n).2.2
  apply RemoteBoolean.komega_core L
  · exact fun n ↦ ((hc _).image (continuous_const.mul continuous_id)).union
      (Finset.finite_toSet _).isCompact
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := hf (0, 1, {x})
    exact mem_iUnion.mpr ⟨n, by simp [L, K, hn]⟩
  intro s x ht
  have ht' : Tendsto (fun n ↦ x⁻¹ * s n) atTop (𝓝 (1 : G)) := by
    simpa using (tendsto_const_nhds (x := x⁻¹)).mul ht
  obtain ⟨i, hi⟩ := hs _ ht'
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hi.and (ht'.eventually (eventually_mem_set.mpr (hv i))))
  obtain ⟨n, hn⟩ := hf (i, x, (Finset.range m).image s)
  refine ⟨n, fun k ↦ ?_⟩
  rw [show L n = K i x ((Finset.range m).image s) from by simp [L, hn]]
  rcases lt_or_ge k m with h | h
  · exact Or.inr (Finset.mem_image_of_mem _ (Finset.mem_range.mpr h))
  exact Or.inl ⟨_, subset_closure (hm k h), mul_inv_cancel_left _ _⟩

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
